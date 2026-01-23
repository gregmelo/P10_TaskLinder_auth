<?php

namespace App\Form;

use App\Entity\Employe;
use App\Entity\StatutEmploye;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;
use Symfony\Component\Form\Extension\Core\Type\TextType;
use Symfony\Component\Form\Extension\Core\Type\EmailType;
use Symfony\Component\Form\Extension\Core\Type\DateType;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\Extension\Core\Type\ChoiceType;

/**
 * Formulaire d'édition d'un employé.
 *
 * Permet de modifier les informations d'un employé existant :
 * nom, prénom, email, date d'entrée, statut contractuel et rôle.
 *
 * @author TaskLinder
 */
class EmployeType extends AbstractType
{
    /**
     * Construit le formulaire d'édition d'employé.
     *
     * @param FormBuilderInterface $builder Le constructeur de formulaire
     * @param array<string, mixed> $options Les options du formulaire
     *
     * @return void
     */
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('nom', TextType::class, [
                'label' => 'Nom',
            ])
            ->add('prenom', TextType::class, [
                'label' => 'Prénom',
            ])
            ->add('email', EmailType::class, [
                'label' => 'Email',
            ])
            ->add('dateEntree', DateType::class, [
                'label' => 'Date d\'entrée',
                'widget' => 'single_text',
            ])
            ->add('statut', EntityType::class, [
                'class' => StatutEmploye::class, // Spécifie l'entité que ce champ doit lister
                'choice_label' => 'libelle', // Spécifie quelle propriété de StatutEmploye afficher dans la liste déroulante
                'label' => 'Statut',
            ])
            ->add('roles', ChoiceType::class, [
                'label' => 'Rôle',
                'choices' => [
                    'Collaborateur' => 'ROLE_USER',
                    'Chef de projet' => 'ROLE_ADMIN',
                ],
                'expanded' => false,  // false = liste déroulante, true = boutons radio
                'multiple' => true,   // les rôles sont stockés dans un tableau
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
            'data_class' => Employe::class,
        ]);
    }
}
