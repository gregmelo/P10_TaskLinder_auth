<?php

namespace App\Entity;

use App\Repository\TacheRepository;
use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;
use Symfony\Component\Validator\Constraints as Assert;
use App\Entity\StatusEnum;

/**
 * Entité représentant une tâche.
 *
 * Une tâche appartient à un projet et peut être assignée à un employé.
 * Elle possède un statut (To Do, Doing, Done) et une deadline optionnelle.
 *
 * @author TaskLinder
 */
#[ORM\Entity(repositoryClass: TacheRepository::class)]
class Tache
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 255)]
    #[Assert\NotBlank(message: "Le titre de la tâche ne peut pas être vide.")]
    private ?string $titre = null;

    #[ORM\Column(type: Types::TEXT, nullable: true)]
    private ?string $description = null;

    #[ORM\Column(type: Types::DATE_MUTABLE, nullable: true)]
    private ?\DateTime $deadline = null;

    #[ORM\Column(type: 'string', length: 50, enumType: StatusEnum::class)]
    private StatusEnum $statut = StatusEnum::Todo;

    #[ORM\ManyToOne(inversedBy: 'taches')]
    #[ORM\JoinColumn(nullable: false)]
    private ?Projet $projet = null;

    #[ORM\ManyToOne(inversedBy: 'tachesAssigne')]
    private ?Employe $employeAssigne = null;

    /**
     * Récupère l'identifiant unique de la tâche.
     *
     * @return int|null L'identifiant ou null si non persisté
     */
    public function getId(): ?int
    {
        return $this->id;
    }

    /**
     * Récupère le titre de la tâche.
     *
     * @return string|null Le titre de la tâche
     */
    public function getTitre(): ?string
    {
        return $this->titre;
    }

    /**
     * Définit le titre de la tâche.
     *
     * @param string $titre Le nouveau titre
     *
     * @return static L'instance courante pour le chaînage
     */
    public function setTitre(string $titre): static
    {
        $this->titre = $titre;

        return $this;
    }

    /**
     * Récupère la description de la tâche.
     *
     * @return string|null La description ou null si non définie
     */
    public function getDescription(): ?string
    {
        return $this->description;
    }

    /**
     * Définit la description de la tâche.
     *
     * @param string|null $description La description (peut être null)
     *
     * @return static L'instance courante pour le chaînage
     */
    public function setDescription(?string $description): static
    {
        $this->description = $description;

        return $this;
    }

    /**
     * Récupère la date limite de la tâche.
     *
     * @return \DateTime|null La deadline ou null si non définie
     */
    public function getDeadline(): ?\DateTime
    {
        return $this->deadline;
    }

    /**
     * Définit la date limite de la tâche.
     *
     * @param \DateTime|null $deadline La date limite (peut être null)
     *
     * @return static L'instance courante pour le chaînage
     */
    public function setDeadline(?\DateTime $deadline): static
    {
        $this->deadline = $deadline;

        return $this;
    }

    /**
     * Récupère le statut de la tâche.
     *
     * @return StatusEnum Le statut (To Do, Doing ou Done)
     */
    public function getStatut(): StatusEnum
    {
        return $this->statut;
    }

    /**
     * Définit le statut de la tâche.
     *
     * @param StatusEnum $statut Le nouveau statut
     *
     * @return static L'instance courante pour le chaînage
     */
    public function setStatut(StatusEnum $statut): static
    {
        $this->statut = $statut;

        return $this;
    }

    /**
     * Récupère le projet auquel appartient la tâche.
     *
     * @return Projet|null Le projet parent
     */
    public function getProjet(): ?Projet
    {
        return $this->projet;
    }

    /**
     * Définit le projet auquel appartient la tâche.
     *
     * @param Projet|null $projet Le projet parent
     *
     * @return static L'instance courante pour le chaînage
     */
    public function setProjet(?Projet $projet): static
    {
        $this->projet = $projet;

        return $this;
    }

    /**
     * Récupère l'employé assigné à la tâche.
     *
     * @return Employe|null L'employé assigné ou null si non assigné
     */
    public function getEmployeAssigne(): ?Employe
    {
        return $this->employeAssigne;
    }

    /**
     * Définit l'employé assigné à la tâche.
     *
     * @param Employe|null $employeAssigne L'employé à assigner (peut être null)
     *
     * @return static L'instance courante pour le chaînage
     */
    public function setEmployeAssigne(?Employe $employeAssigne): static
    {
        $this->employeAssigne = $employeAssigne;

        return $this;
    }
}
