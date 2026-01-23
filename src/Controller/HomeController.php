<?php

namespace App\Controller;

use App\Repository\ProjetRepository;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

/**
 * Contrôleur de la page d'accueil.
 *
 * Affiche la liste des projets accessibles à l'utilisateur connecté.
 *
 * @author TaskLinder
 */
final class HomeController extends AbstractController
{
    /**
     * Affiche la page d'accueil avec les projets accessibles.
     *
     * Les projets affichés dépendent du rôle de l'utilisateur :
     * - ROLE_ADMIN : tous les projets non archivés
     * - ROLE_USER : uniquement les projets dont l'utilisateur est membre
     *
     * @param ProjetRepository $projetRepository Le repository des projets
     *
     * @return Response La réponse HTTP avec la vue de la page d'accueil
     */
    #[Route('/', name: 'app_home')]
    public function index(ProjetRepository $projetRepository): Response
    {
        // On récupère l'utilisateur connecté
        $user = $this->getUser();

        // On récupère les projets accessibles selon le rôle
        $projets = $projetRepository->findAccessibleByUser($user);

        return $this->render('home/index.html.twig', [
            'projets' => $projets,
            'page_title' => 'Projets',
        ]);
    }
}
