<?php

namespace App\Form;

use App\Entity\Employe;
use App\Entity\Projet;
use Symfony\Component\Form\Extension\Core\Type\TextType;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;

/**
 * Formulaire de création et d'édition d'un projet.
 *
 * Permet de définir le titre du projet et d'inviter des membres
 * parmi les employés existants.
 *
 * @author TaskLinder
 */
class ProjetType extends AbstractType
{
    /**
     * Construit le formulaire de projet.
     *
     * @param FormBuilderInterface $builder Le constructeur de formulaire
     * @param array<string, mixed> $options Les options du formulaire
     *
     * @return void
     */
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('titre', TextType::class, [
                'label' => 'Titre du projet',
            ])
            ->add('membres', EntityType::class, [
                'class' => Employe::class,
                'choice_label' => fn (Employe $employe) => $employe->getPrenom() . ' ' . $employe->getNom(), // Affichage Nom Prénom
                'label' => 'Inviter des membres',
                'multiple' => true, // Permet de sélectionner plusieurs employés
                'required' => false, // La sélection des membres est facultative
                ])
                ;
    }

    /**
     * Configure les options par défaut du formulaire.
     *
     * @param OptionsResolver $resolver Le résolveur d'options
     *
     * @return void
     */
    public function configureOptions(OptionsResolver $resolver): void
    {
        $resolver->setDefaults([
            'data_class' => Projet::class,
        ]);
    }
}
