<?php

namespace App\Repository;

use App\Entity\Employe;
use App\Entity\Projet;
use Doctrine\Bundle\DoctrineBundle\Repository\ServiceEntityRepository;
use Doctrine\Persistence\ManagerRegistry;

/**
 * @extends ServiceEntityRepository<Projet>
 *
 * Repository pour la gestion des projets en base de données.
 * Inclut des méthodes personnalisées pour le filtrage par utilisateur.
 *
 * @author TaskLinder
 */
class ProjetRepository extends ServiceEntityRepository
{
    /**
     * Constructeur du repository.
     *
     * @param ManagerRegistry $registry Le registre Doctrine
     */
    public function __construct(ManagerRegistry $registry)
    {
        parent::__construct($registry, Projet::class);
    }

    /**
     * Récupère les projets accessibles par un utilisateur
     * 
     * - Si l'utilisateur est ROLE_ADMIN : tous les projets non archivés
     * - Sinon : uniquement les projets dont il est membre
     * 
     * @param Employe $user L'utilisateur connecté
     * @return Projet[] Liste des projets accessibles
     */
    public function findAccessibleByUser(Employe $user): array
    {
        // Si l'utilisateur est admin, retourner tous les projets non archivés
        if (in_array('ROLE_ADMIN', $user->getRoles())) {
            return $this->createQueryBuilder('p')
                ->where('p.estArchive = :archived')
                ->setParameter('archived', false)
                ->orderBy('p.titre', 'ASC')
                ->getQuery()
                ->getResult();
        }

        // Sinon, retourner uniquement les projets dont l'utilisateur est membre
        return $this->createQueryBuilder('p')
            ->innerJoin('p.membres', 'm')           // Jointure avec la table des membres
            ->where('m.id = :userId')               // Filtre sur l'ID de l'utilisateur
            ->andWhere('p.estArchive = :archived')  // Projets non archivés uniquement
            ->setParameter('userId', $user->getId())
            ->setParameter('archived', false)
            ->orderBy('p.titre', 'ASC')
            ->getQuery()
            ->getResult();
    }
}