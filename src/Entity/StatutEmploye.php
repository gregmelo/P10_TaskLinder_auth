<?php

namespace App\Entity;

use App\Repository\StatutEmployeRepository;
use Doctrine\ORM\Mapping as ORM;

/**
 * Entité représentant le statut contractuel d'un employé.
 *
 * Définit le type de contrat de l'employé (CDI, CDD, Stagiaire, Alternant, etc.).
 *
 * @author TaskLinder
 */
#[ORM\Entity(repositoryClass: StatutEmployeRepository::class)]
class StatutEmploye
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 255)]
    private ?string $libelle = null;

    /**
     * Récupère l'identifiant unique du statut.
     *
     * @return int|null L'identifiant ou null si non persisté
     */
    public function getId(): ?int
    {
        return $this->id;
    }

    /**
     * Récupère le libellé du statut.
     *
     * @return string|null Le libellé (CDI, CDD, etc.)
     */
    public function getLibelle(): ?string
    {
        return $this->libelle;
    }

    /**
     * Définit le libellé du statut.
     *
     * @param string $libelle Le nouveau libellé
     *
     * @return static L'instance courante pour le chaînage
     */
    public function setLibelle(string $libelle): static
    {
        $this->libelle = $libelle;

        return $this;
    }
}
