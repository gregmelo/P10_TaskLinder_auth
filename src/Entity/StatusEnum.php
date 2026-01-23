<?php
// src/Entity/StatusEnum.php

namespace App\Entity;

/**
 * Énumération des statuts possibles pour une tâche.
 *
 * Utilise les Enums natifs de PHP 8.1+ pour définir les trois états
 * d'une tâche dans le système kanban.
 *
 * @author TaskLinder
 */
enum StatusEnum: string
{
    /** Tâche à faire */
    case Todo = 'To Do';

    /** Tâche en cours */
    case Doing = 'Doing';

    /** Tâche terminée */
    case Done = 'Done';

    /**
     * Récupère toutes les valeurs brutes de l'énumération.
     *
     * Utile pour les formulaires Symfony et la validation.
     *
     * @return array<string> Liste des valeurs ('To Do', 'Doing', 'Done')
     */
    public static function getValues(): array
    {
        return array_column(self::cases(), 'value');
    }
}