<?php

namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;
use Symfony\Component\Security\Http\Authentication\AuthenticationUtils;

/**
 * Contrôleur de sécurité.
 *
 * Gère l'authentification des utilisateurs (connexion, déconnexion, page d'accueil).
 *
 * @author TaskLinder
 */
class SecurityController extends AbstractController
{
    /**
     * Affiche la page de bienvenue.
     *
     * Redirige vers la page d'accueil si l'utilisateur est déjà connecté.
     *
     * @return Response La réponse HTTP avec la vue de bienvenue ou une redirection
     */
    #[Route('/bienvenue', name: 'app_welcome')]
    public function welcome(): Response
    {
        // Si l'utilisateur est déjà connecté, rediriger vers la home
        if ($this->getUser()) {
            return $this->redirectToRoute('app_home');
        }

        return $this->render('auth/bienvenue.html.twig');
    }

    /**
     * Affiche le formulaire de connexion.
     *
     * Récupère les erreurs d'authentification éventuelles et le dernier
     * nom d'utilisateur saisi pour pré-remplir le formulaire.
     *
     * @param AuthenticationUtils $authenticationUtils Utilitaire Symfony pour l'authentification
     *
     * @return Response La réponse HTTP avec le formulaire de connexion
     */
    #[Route(path: '/login', name: 'app_login')]
    public function login(AuthenticationUtils $authenticationUtils): Response
    {
        // get the login error if there is one
        $error = $authenticationUtils->getLastAuthenticationError();

        // last username entered by the user
        $lastUsername = $authenticationUtils->getLastUsername();

        return $this->render('auth/login.html.twig', [
            'last_username' => $lastUsername,
            'error' => $error,
        ]);
    }

    /**
     * Gère la déconnexion de l'utilisateur.
     *
     * Cette méthode peut rester vide car elle sera interceptée
     * par la clé logout du firewall Symfony.
     *
     * @return void
     *
     * @throws \LogicException Cette exception ne devrait jamais être levée
     */
    #[Route(path: '/logout', name: 'app_logout')]
    public function logout(): void
    {
        throw new \LogicException('This method can be blank - it will be intercepted by the logout key on your firewall.');
    }
}
