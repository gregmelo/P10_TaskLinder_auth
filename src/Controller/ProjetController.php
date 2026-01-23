<?php

namespace App\Controller;

use App\Entity\Projet;
use App\Form\ProjetType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;
use App\Entity\StatusEnum;
use App\Repository\TacheRepository;

/**
 * Contrôleur de gestion des projets.
 *
 * Permet de créer, afficher, modifier et archiver les projets.
 * L'accès est contrôlé par le ProjetVoter selon les rôles utilisateur.
 *
 * @author TaskLinder
 */
final class ProjetController extends AbstractController
{
    /**
     * Crée un nouveau projet.
     *
     * Affiche le formulaire de création et persiste le projet en base
     * de données lors de la soumission valide.
     *
     * @param Request                $request       La requête HTTP
     * @param EntityManagerInterface $entityManager Le gestionnaire d'entités Doctrine
     *
     * @return Response La réponse HTTP avec le formulaire ou une redirection vers la fiche projet
     */
    #[Route('/projet/new', name: 'app_projet_add')]
    public function add(Request $request, EntityManagerInterface $entityManager): Response
    {
        $projet = new Projet();
        $form = $this->createForm(ProjetType::class, $projet);

        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            // L'état est_archive est False par défaut, pas besoin de le modifier
            $entityManager->persist($projet);
            $entityManager->flush();

            // Redirection vers la fiche du projet créé (route 'app_projet_fiche' que nous allons créer)
            $this->addFlash('success', 'Le projet a été créé avec succès.');
            return $this->redirectToRoute('app_projet_fiche', ['id' => $projet->getId()]);
        }

        return $this->render('projet/add.html.twig', [
            'projetForm' => $form->createView(),
            'page_title' => 'Nouveau projet',
        ]);
    }

    /**
     * Affiche la fiche détaillée d'un projet.
     *
     * Vérifie les droits d'accès via le Voter et le statut d'archivage.
     * Organise les tâches par statut (To Do, Doing, Done) pour l'affichage kanban.
     *
     * @param Projet          $projet          Le projet à afficher (récupéré via ParamConverter)
     * @param TacheRepository $tacheRepository Le repository des tâches
     *
     * @return Response La réponse HTTP avec la vue du projet ou une page d'erreur si archivé
     */
    #[Route('/projet/{id}', name: 'app_projet_fiche')]
    public function show(Projet $projet, TacheRepository $tacheRepository): Response
    {
        // Vérification de l'accès via le Voter
        $this->denyAccessUnlessGranted('PROJET_VIEW', $projet);

        // Vérification du statut archivé
        if ($projet->isEstArchive()) { 
            return $this->render('projet/archived.html.twig', [
                'page_title' => 'Projet Archivé',
            ], new Response(null, Response::HTTP_FORBIDDEN));
        }

        // $taches = $projet->getTaches(); // Cette méthode existe grâce à l'ORM
        $taches = $tacheRepository->findByProjetSortedByDeadline($projet->getId());

        $tachesParStatut = [
            StatusEnum::Todo->value => [],
            StatusEnum::Doing->value => [],
            StatusEnum::Done->value => [],
        ];

        foreach ($taches as $tache) {
            // Le statut est un objet Enum, ont utilise value pour récupérer la valeur sous forme de string
            $tachesParStatut[$tache->getStatut()->value][] = $tache;
        }

        return $this->render('projet/show.html.twig', [
            'projet' => $projet,
            'tachesParStatut' => $tachesParStatut,
            'page_title' => $projet->getTitre(),
        ]);
    }
    /**
     * Édite un projet existant.
     *
     * Seuls les utilisateurs avec ROLE_ADMIN peuvent modifier un projet.
     * Les projets archivés ne peuvent pas être modifiés.
     *
     * @param Projet                 $projet        Le projet à modifier (récupéré via ParamConverter)
     * @param Request                $request       La requête HTTP
     * @param EntityManagerInterface $entityManager Le gestionnaire d'entités Doctrine
     *
     * @return Response La réponse HTTP avec le formulaire ou une redirection
     */    #[Route('/projet/{id}/edit', name: 'app_projet_edit')]
    public function edit(Projet $projet, Request $request, EntityManagerInterface $entityManager): Response
    {
        // Vérification de l'accès via le Voter (seuls les ADMIN peuvent éditer)
        $this->denyAccessUnlessGranted('PROJET_EDIT', $projet);

        // Vérification du statut archivé
        if ($projet->isEstArchive()) {
            return $this->render('projet/archived.html.twig', [
                'page_title' => 'Projet Archivé',
            ], new Response(null, Response::HTTP_FORBIDDEN));
        }

        // Projet $projet récupère l'entité existante
        $form = $this->createForm(ProjetType::class, $projet);

        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            $this->addFlash('success', 'Le projet a été modifié avec succès.');
            return $this->redirectToRoute('app_projet_fiche', ['id' => $projet->getId()]);
        }

        return $this->render('projet/edit.html.twig', [
            'projetForm' => $form->createView(),
            'projet' => $projet,
            'page_title' => 'Éditer ' . $projet->getTitre(),
        ]);
    }
    /**
     * Archive un projet.
     *
     * Les projets archivés n'apparaissent plus dans la liste des projets.
     * Seuls les utilisateurs avec ROLE_ADMIN peuvent archiver un projet.
     *
     * @param Projet                 $projet        Le projet à archiver (récupéré via ParamConverter)
     * @param EntityManagerInterface $entityManager Le gestionnaire d'entités Doctrine
     *
     * @return Response Une redirection vers la page d'accueil avec un message de confirmation
     */    #[Route('/projet/{id}/archive', name: 'app_projet_archive')]
    public function archive(Projet $projet, EntityManagerInterface $entityManager): Response
    {
        // Vérification de l'accès via le Voter (seuls les ADMIN peuvent archiver)
        $this->denyAccessUnlessGranted('PROJET_EDIT', $projet);

        // Archivage (n'apparaît plus dans la liste)
        $projet->setEstArchive(true); 
        $entityManager->flush();

        $this->addFlash('success', 'Le projet "' . $projet->getTitre() . '" a été archivé.');
        return $this->redirectToRoute('app_home');
    }
}
