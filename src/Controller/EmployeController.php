<?php

namespace App\Controller;

use App\Entity\Employe;
use App\Form\EmployeType;
use App\Repository\EmployeRepository;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

/**
 * Contrôleur de gestion des employés.
 *
 * Permet de lister, modifier et supprimer les employés de l'application.
 *
 * @author TaskLinder
 */
final class EmployeController extends AbstractController
{
    /**
     * Affiche la liste de tous les employés.
     *
     * @param EmployeRepository $employeRepository Le repository des employés
     *
     * @return Response La réponse HTTP avec la vue de la liste des employés
     */
    #[Route('/employe', name: 'app_employe')]
    public function index(EmployeRepository $employeRepository): Response
    {
        $employes = $employeRepository->findBy([], ['nom' => 'ASC']);

        return $this->render('employe/show.html.twig', [
            'employes' => $employes,
            'page_title' => 'Équipe',
        ]);
    }

    /**
     * Édite les informations d'un employé.
     *
     * @param Employe                $employe       L'employé à modifier (récupéré via ParamConverter)
     * @param Request                $request       La requête HTTP
     * @param EntityManagerInterface $entityManager Le gestionnaire d'entités Doctrine
     *
     * @return Response La réponse HTTP avec le formulaire d'édition ou une redirection
     */
    #[Route('/employe/{id}', name: 'app_employe_edit')]
    public function edit(Employe $employe, Request $request, EntityManagerInterface $entityManager): Response
    {
        $form = $this->createForm(EmployeType::class, $employe);
        $form->handleRequest($request);

        if($form->isSubmitted() && $form->isValid()){
            $entityManager->flush();

            $this->addFlash('success', 'Les informations de ' . $employe->getPrenom() . ' ont été mises à jours.');
            return $this->redirectToRoute('app_employe');
        }

        return $this->render('employe/edit.html.twig', [
            'employeForm' => $form->createView(),
            'employe' => $employe,
            'page_title' => $employe->getPrenom() . ' ' .$employe->getNom(),
        ]);
    }

    /**
     * Supprime un employé de la base de données.
     *
     * @param Employe                $employe       L'employé à supprimer (récupéré via ParamConverter)
     * @param EntityManagerInterface $entityManager Le gestionnaire d'entités Doctrine
     *
     * @return Response Une redirection vers la liste des employés avec un message de confirmation
     */
    #[Route('/employe/{id}/delete', name: 'app_employe_delete', methods: ['POST'])]
    public function delete(Employe $employe, EntityManagerInterface $entityManager): Response
    {
        $nomComplet = $employe->getPrenom() . ' ' . $employe->getNom();
        
        $entityManager->remove($employe);
        $entityManager->flush();
        
        $this->addFlash('success', "L'employé {$nomComplet} a été supprimé.");
        return $this->redirectToRoute('app_employe');
    }
}
