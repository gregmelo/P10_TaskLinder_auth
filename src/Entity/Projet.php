<?php

namespace App\Entity;

use App\Repository\ProjetRepository;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;
use Doctrine\ORM\Mapping as ORM;

/**
 * Entité représentant un projet.
 *
 * Un projet contient des tâches et peut avoir plusieurs membres (employés).
 * Les projets peuvent être archivés pour ne plus apparaître dans la liste active.
 *
 * @author TaskLinder
 */
#[ORM\Entity(repositoryClass: ProjetRepository::class)]
class Projet
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 255)]
    private ?string $titre = null;

    #[ORM\Column]
    private ?bool $estArchive = null;

    /**
     * @var Collection<int, Tache>
     */
    #[ORM\OneToMany(targetEntity: Tache::class, mappedBy: 'projet', orphanRemoval: true)]
    private Collection $taches;

    /**
     * @var Collection<int, Employe>
     */
    #[ORM\ManyToMany(targetEntity: Employe::class, inversedBy: 'projets')]
    private Collection $membres;

    public function __construct()
    {
        $this->estArchive = false;

        $this->taches = new ArrayCollection();
        $this->membres = new ArrayCollection();
    }

    /**
     * Récupère l'identifiant unique du projet.
     *
     * @return int|null L'identifiant ou null si non persisté
     */
    public function getId(): ?int
    {
        return $this->id;
    }

    /**
     * Récupère le titre du projet.
     *
     * @return string|null Le titre du projet
     */
    public function getTitre(): ?string
    {
        return $this->titre;
    }

    /**
     * Définit le titre du projet.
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
     * Vérifie si le projet est archivé.
     *
     * @return bool|null True si le projet est archivé
     */
    public function isEstArchive(): ?bool
    {
        return $this->estArchive;
    }

    /**
     * Définit le statut d'archivage du projet.
     *
     * @param bool $estArchive True pour archiver le projet
     *
     * @return static L'instance courante pour le chaînage
     */
    public function setEstArchive(bool $estArchive): static
    {
        $this->estArchive = $estArchive;

        return $this;
    }

    /**
     * @return Collection<int, Tache>
     */
    public function getTaches(): Collection
    {
        return $this->taches;
    }

    /**
     * Ajoute une tâche au projet.
     *
     * @param Tache $tach La tâche à ajouter
     *
     * @return static L'instance courante pour le chaînage
     */
    public function addTach(Tache $tach): static
    {
        if (!$this->taches->contains($tach)) {
            $this->taches->add($tach);
            $tach->setProjet($this);
        }

        return $this;
    }

    /**
     * Retire une tâche du projet.
     *
     * @param Tache $tach La tâche à retirer
     *
     * @return static L'instance courante pour le chaînage
     */
    public function removeTach(Tache $tach): static
    {
        if ($this->taches->removeElement($tach)) {
            // set the owning side to null (unless already changed)
            if ($tach->getProjet() === $this) {
                $tach->setProjet(null);
            }
        }

        return $this;
    }

    /**
     * @return Collection<int, Employe>
     */
    public function getMembres(): Collection
    {
        return $this->membres;
    }

    /**
     * Ajoute un membre au projet.
     *
     * @param Employe $membre L'employé à ajouter comme membre
     *
     * @return static L'instance courante pour le chaînage
     */
    public function addMembre(Employe $membre): static
    {
        if (!$this->membres->contains($membre)) {
            $this->membres->add($membre);
        }

        return $this;
    }

    /**
     * Retire un membre du projet.
     *
     * @param Employe $membre L'employé à retirer
     *
     * @return static L'instance courante pour le chaînage
     */
    public function removeMembre(Employe $membre): static
    {
        $this->membres->removeElement($membre);

        return $this;
    }
}
