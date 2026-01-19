<?php

namespace App\Controller;

use App\Entity\Employe;
use Doctrine\ORM\EntityManagerInterface;
use Scheb\TwoFactorBundle\Security\TwoFactor\Provider\Totp\TotpAuthenticatorInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;
use Symfony\Component\Security\Http\Attribute\IsGranted;

#[Route('/profil')]
#[IsGranted('ROLE_USER')]
class TwoFactorController extends AbstractController
{
    public function __construct(
        private TotpAuthenticatorInterface $totpAuthenticator,
        private EntityManagerInterface $entityManager
    ) {}

    #[Route('/2fa', name: 'app_2fa_setup')]
    public function setup(Request $request): Response
    {
        /** @var Employe $user */
        $user = $this->getUser();

        // Si le 2FA est déjà activé, on affiche le statut
        if ($user->isTotpAuthenticationEnabled()) {
            return $this->render('two_factor/enabled.html.twig', [
                'page_title' => 'Double authentification',
            ]);
        }

        // Générer un nouveau secret si pas encore fait
        if (!$user->getTotpSecret()) {
            $secret = $this->totpAuthenticator->generateSecret();
            $user->setTotpSecret($secret);
            $this->entityManager->flush();
        }

        // Générer l'URL pour le QR code
        $qrCodeContent = $this->totpAuthenticator->getQRContent($user);

        return $this->render('two_factor/setup.html.twig', [
            'page_title' => 'Activer la double authentification',
            'qrCodeContent' => $qrCodeContent,
            'secret' => $user->getTotpSecret(),
        ]);
    }

    #[Route('/2fa/enable', name: 'app_2fa_enable', methods: ['POST'])]
    public function enable(Request $request): Response
    {
        /** @var Employe $user */
        $user = $this->getUser();
        $code = $request->request->get('code');

        // Vérifier le code entré par l'utilisateur
        if ($this->totpAuthenticator->checkCode($user, $code)) {
            $user->setIsTotpEnabled(true);
            $this->entityManager->flush();

            $this->addFlash('success', 'La double authentification a été activée avec succès !');
            return $this->redirectToRoute('app_2fa_setup');
        }

        $this->addFlash('danger', 'Code invalide. Veuillez réessayer.');
        return $this->redirectToRoute('app_2fa_setup');
    }

    #[Route('/2fa/disable', name: 'app_2fa_disable', methods: ['POST'])]
    public function disable(Request $request): Response
    {
        /** @var Employe $user */
        $user = $this->getUser();

        // Désactiver le 2FA
        $user->setIsTotpEnabled(false);
        $user->setTotpSecret(null);
        $this->entityManager->flush();

        $this->addFlash('success', 'La double authentification a été désactivée.');
        return $this->redirectToRoute('app_2fa_setup');
    }
}
