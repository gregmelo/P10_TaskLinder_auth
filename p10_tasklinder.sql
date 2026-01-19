-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : ven. 16 jan. 2026 à 17:39
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `p10_tasklinder`
--

-- --------------------------------------------------------

--
-- Structure de la table `doctrine_migration_versions`
--

CREATE TABLE `doctrine_migration_versions` (
  `version` varchar(191) NOT NULL,
  `executed_at` datetime DEFAULT NULL,
  `execution_time` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `doctrine_migration_versions`
--

INSERT INTO `doctrine_migration_versions` (`version`, `executed_at`, `execution_time`) VALUES
('DoctrineMigrations\\Version20251208132837', '2026-01-16 13:43:20', 0);

-- --------------------------------------------------------

--
-- Structure de la table `employe`
--

CREATE TABLE `employe` (
  `id` int(11) NOT NULL,
  `prenom` varchar(255) NOT NULL,
  `nom` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `date_entree` date NOT NULL,
  `statut_id` int(11) NOT NULL,
  `roles` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`roles`)),
  `password` varchar(255) NOT NULL,
  `totp_secret` varchar(255) DEFAULT NULL,
  `is_totp_enabled` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `employe`
--

INSERT INTO `employe` (`id`, `prenom`, `nom`, `email`, `date_entree`, `statut_id`, `roles`, `password`, `totp_secret`, `is_totp_enabled`) VALUES
(20, 'Rollin', 'Gottlieb', 'schmeler.freeda@morissette.info', '2021-11-18', 13, '[\"ROLE_ADMIN\"]', '$2y$13$yfD/eLoyouM/Ht5FIKgFrOQDW0KGU2bIbqEJsPN29d0PaZrWqbBoK', NULL, 0),
(21, 'Juston', 'Rogahn', 'akeem61@nitzsche.com', '2025-04-26', 13, '[\"ROLE_ADMIN\"]', '$2y$13$Qaf6VOKUc5yVdnN82VxX9.yX0QTwhA6n8Qvp.VCUFNgdjP6J9fwpa', NULL, 0),
(22, 'Flavio', 'Rogahn', 'lillie59@gorczany.com', '2022-10-09', 11, '[\"ROLE_USER\"]', '$2y$13$G95szaaLFponKqKgVtrxvu1MPuUG.tw3Wsmgh7Di9EwR61hvI6rcC', NULL, 0),
(23, 'Shaylee', 'Wisoky', 'lamar18@wiza.info', '2024-07-08', 11, '[\"ROLE_USER\"]', '$2y$13$n7KG4MEy8IqMkawPof/NCuE5AbPLbbbtBUSf.QvRMrTI7WPCD7x1u', NULL, 0),
(24, 'Arvel', 'McCullough', 'ohara.brad@glover.net', '2026-01-10', 11, '[\"ROLE_USER\"]', '$2y$13$XXZ3d7yUUz/9rOt1kSUYZ.Bk91NQO5CdXmZCJdAUPP74ZRLwXQ5gG', NULL, 0),
(25, 'Solon', 'Runolfsdottir', 'brown.vincent@halvorson.org', '2025-05-26', 10, '[\"ROLE_USER\"]', '$2y$13$IIzrhifDsgusomzG9FcQXeCBpzYIp51lqAO/LwfB2BxEM3V6k24GK', NULL, 0),
(26, 'D\'angelo', 'Padberg', 'brando06@ryan.com', '2023-07-18', 11, '[\"ROLE_USER\"]', '$2y$13$AhZk4JfiiiGk6d.9o.RsZeFyKtDrNjiVylryKoEVKmvaahCJDaOgS', NULL, 0),
(27, 'Rudolph', 'Steuber', 'zetta.conroy@lockman.org', '2021-08-23', 12, '[\"ROLE_USER\"]', '$2y$13$Bh84stDkgVRLOwfDs0uWFu1BMH26Ij/uGJxvO5Px3eY78ACKMCsDm', NULL, 0),
(28, 'Kattie', 'Fay', 'nmorissette@gmail.com', '2023-04-07', 12, '[\"ROLE_USER\"]', '$2y$13$jAB1OQVjLnlsORJcdq5YV.DlfxLl463Dt4wdt9vYSiS0ODBbE8ypO', NULL, 0),
(29, 'Einar', 'Huels', 'uanderson@yahoo.com', '2022-06-14', 13, '[\"ROLE_USER\"]', '$2y$13$ICHEngut.ulWd0zKQOWQP.7oFBHXXO2ZqKQNwNCN17KhiQMEkHdqq', NULL, 0),
(30, 'Einar', 'Schuppe', 'lawson.upton@pfeffer.com', '2025-11-11', 11, '[\"ROLE_USER\"]', '$2y$13$SbjGOlLOI7A91Z8tUDaDReoaS1pySLPtk.DeE5qzFd19vcywYJ9QW', NULL, 0),
(31, 'Davon', 'Lynch', 'considine.jerrold@gmail.com', '2022-01-17', 12, '[\"ROLE_USER\"]', '$2y$13$sZpfJoNFhm/6zFXOubENpeIljVy5o4EVj2TmV4iiVTJwbqP6fQgsK', NULL, 0),
(32, 'Emanuel', 'Dibbert', 'koby07@gmail.com', '2021-11-29', 10, '[\"ROLE_USER\"]', '$2y$13$dGkIcOzutnffciKxLqIHD.8fpLQ3TTkgXH4BT4k2/V8Byx9N.OAqm', NULL, 0),
(33, 'Cheyenne', 'Hand', 'chackett@hotmail.com', '2023-04-16', 10, '[\"ROLE_USER\"]', '$2y$13$IIr53PHJSX9z.E.eEmTgv.QpLqTgojJRimZm3aUz3l9oW0biktd8W', NULL, 0),
(34, 'Lorenza', 'Altenwerth', 'laurie02@lang.com', '2023-10-20', 11, '[\"ROLE_ADMIN\"]', '$2y$13$WnffeCsS.FU6R/QEbNuR/.9mnsaK2/FZN4rpR9GYHdc3ThGOvoC3S', NULL, 0),

-- --------------------------------------------------------

--
-- Structure de la table `messenger_messages`
--

CREATE TABLE `messenger_messages` (
  `id` bigint(20) NOT NULL,
  `body` longtext NOT NULL,
  `headers` longtext NOT NULL,
  `queue_name` varchar(190) NOT NULL,
  `created_at` datetime NOT NULL,
  `available_at` datetime NOT NULL,
  `delivered_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `projet`
--

CREATE TABLE `projet` (
  `id` int(11) NOT NULL,
  `titre` varchar(255) NOT NULL,
  `est_archive` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `projet`
--

INSERT INTO `projet` (`id`, `titre`, `est_archive`) VALUES
(11, 'Schinner PLC', 0),
(12, 'Davis-Cartwright', 0),
(13, 'Flatley-Hirthe', 0),
(14, 'Kassulke-Gorczany', 0),
(15, 'Kunze-Roob', 0);

-- --------------------------------------------------------

--
-- Structure de la table `projet_employe`
--

CREATE TABLE `projet_employe` (
  `projet_id` int(11) NOT NULL,
  `employe_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `projet_employe`
--

INSERT INTO `projet_employe` (`projet_id`, `employe_id`) VALUES
(11, 23),
(11, 26),
(11, 28),
(11, 31),
(12, 22),
(12, 24),
(12, 26),
(12, 33),
(12, 34),
(13, 27),
(13, 28),
(13, 33),
(14, 22),
(14, 23),
(14, 25),
(14, 28),
(14, 29),
(14, 31),
(14, 32),
(15, 21),
(15, 22),
(15, 26),
(15, 28),
(15, 29),
(15, 30),
(15, 32);

-- --------------------------------------------------------

--
-- Structure de la table `statut_employe`
--

CREATE TABLE `statut_employe` (
  `id` int(11) NOT NULL,
  `libelle` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `statut_employe`
--

INSERT INTO `statut_employe` (`id`, `libelle`) VALUES
(10, 'CDI'),
(11, 'CDD'),
(12, 'Stagiaire'),
(13, 'Alternant');

-- --------------------------------------------------------

--
-- Structure de la table `tache`
--

CREATE TABLE `tache` (
  `id` int(11) NOT NULL,
  `titre` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `deadline` date DEFAULT NULL,
  `statut` varchar(50) NOT NULL,
  `projet_id` int(11) NOT NULL,
  `employe_assigne_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `tache`
--

INSERT INTO `tache` (`id`, `titre`, `description`, `deadline`, `statut`, `projet_id`, `employe_assigne_id`) VALUES
(104, 'Quos amet aut iure dicta.', 'Deserunt ut qui et aut est natus. Aut qui ipsa atque totam.', NULL, 'Doing', 14, NULL),
(105, 'Minus occaecati est doloribus.', 'Vel expedita delectus quod dolor dicta hic ut. Iure consequuntur eius et modi. Nisi earum dolorem cum est quia illum id.', NULL, 'Done', 14, 25),
(106, 'Minima voluptatem odit aut ipsum.', NULL, '2026-02-25', 'Doing', 13, 30),
(107, 'Ex eum quaerat culpa ut.', NULL, '2026-03-14', 'Doing', 11, 23),
(108, 'Beatae sit est rerum officiis.', 'Aut voluptas quaerat commodi iure. Eius et praesentium cum beatae. Quis et rerum placeat repellat.', '2026-04-07', 'Done', 14, NULL),
(109, 'Qui iure nemo a voluptas.', 'Vel ducimus deleniti et harum dolor. Et incidunt mollitia nulla aut ex possimus.', '2026-01-17', 'Doing', 11, 28),
(110, 'Qui architecto magnam quis quas.', 'Cum quis qui qui non. Dignissimos est et molestiae.', NULL, 'Done', 13, 33),
(111, 'Sunt quia sunt.', NULL, '2026-02-14', 'To Do', 11, 24),
(112, 'Vel atque placeat quisquam.', 'Culpa at magni vel deserunt. Labore et deserunt quis a et explicabo eligendi. Consequuntur quisquam ut impedit.', '2026-03-03', 'Doing', 13, 30),
(113, 'Ipsa tempore qui autem.', NULL, NULL, 'Doing', 12, 29),
(114, 'Explicabo perferendis quod amet.', 'Qui et vero neque. Facilis consequatur fugiat dolorum ducimus aperiam. Tempore voluptatem sint ea rerum dolor fugiat sit.', NULL, 'Done', 11, 30),
(115, 'Hic et sint nam et.', NULL, NULL, 'Doing', 14, 21),
(116, 'Voluptatum nihil eaque.', 'Reiciendis assumenda non facilis eius quod. Et aut consequatur iure assumenda voluptas alias. Ut dolores quas voluptates laboriosam vel quia quam.', NULL, 'To Do', 12, 34),
(117, 'Voluptatum et qui.', 'Doloribus fugit neque rem omnis. Molestias vitae perferendis esse eos odit fuga. Culpa qui dignissimos commodi nemo quaerat.', NULL, 'Doing', 13, 21),
(118, 'Magni optio in.', 'Voluptatem facere sequi dolor. Eaque sunt iste et consequatur adipisci. Quaerat sequi totam nostrum nostrum itaque.', '2026-03-04', 'Done', 13, 31),
(119, 'Vel fugit aut soluta dicta itaque.', 'Corrupti nesciunt rerum impedit reprehenderit. Labore culpa beatae error repellat maxime. Necessitatibus non aut impedit eligendi.', NULL, 'Doing', 12, 22),
(120, 'Non veritatis corporis.', 'Voluptatem dolores qui natus dolorum dicta. Minima sint porro fuga adipisci.', '2026-02-01', 'To Do', 15, NULL),
(121, 'Est provident sit quas.', NULL, NULL, 'Done', 12, 21),
(122, 'Ut voluptatem modi delectus vero a.', 'Magnam natus officiis esse praesentium ea. Atque incidunt neque iure impedit.', '2026-02-03', 'To Do', 14, NULL),
(123, 'Molestiae omnis repellendus.', 'Atque sunt enim vero rerum est distinctio. Et optio vitae et omnis veritatis eligendi unde.', NULL, 'To Do', 13, NULL),
(124, 'Similique quis officiis et.', 'Incidunt non vitae doloremque neque corporis ipsam adipisci facere. Voluptas libero consectetur tempore debitis.', NULL, 'Done', 13, 34),
(125, 'Voluptatum quasi ducimus.', NULL, '2026-01-16', 'To Do', 11, NULL),
(126, 'Vero quod error facilis.', 'Nemo dolore reiciendis sint quia et autem. Quo accusamus quo optio totam officiis rerum occaecati.', '2026-03-19', 'Done', 14, 25),
(127, 'Dolorem sed enim dolore.', 'Et qui officiis dolorem nobis rem. Occaecati laborum a magni sit sint. Quis qui officiis est voluptas.', NULL, 'Done', 13, 30),
(128, 'Et repellat rem ut fuga quo.', 'Dicta omnis sed itaque et quia voluptas. Ut ipsum dolores et quod sunt.', NULL, 'Done', 14, 23),
(129, 'Iusto ut ratione repellendus.', NULL, '2026-03-02', 'Doing', 12, 20),
(130, 'Accusamus ullam molestiae suscipit.', NULL, '2026-01-29', 'Doing', 13, 24),
(131, 'Fuga modi voluptatem maxime.', 'Soluta atque consequatur autem aliquam cum. Magni animi et eum dolorum aut.', '2026-03-23', 'To Do', 12, 20),
(132, 'A odio ipsam cumque quidem.', 'Est voluptate commodi consequatur dicta quia repudiandae. Nemo quis et aliquid culpa recusandae adipisci laborum. Rem ab in quia fuga ut nemo.', NULL, 'To Do', 14, 27),
(133, 'Amet necessitatibus dolores dolor est nostrum.', NULL, NULL, 'To Do', 12, NULL),
(134, 'Recusandae natus non provident.', NULL, '2026-03-11', 'Done', 11, NULL),
(135, 'Nam nemo a laborum.', 'Reprehenderit natus aperiam voluptate dignissimos autem nam. Facere cum fugiat odio velit eos. Velit rerum et inventore ut veniam enim deleniti.', '2026-02-06', 'Doing', 11, NULL),
(136, 'Nostrum enim similique consequatur eligendi.', 'Est aut reiciendis quia. Distinctio maiores qui aspernatur excepturi ut necessitatibus. Voluptas odit aut est quaerat.', '2026-03-19', 'To Do', 13, 30),
(137, 'Non sint hic id dolorum repudiandae.', 'Totam dolores ab incidunt. A sint delectus placeat. Totam sapiente exercitationem voluptatem molestiae aperiam beatae eveniet qui.', '2026-04-05', 'To Do', 14, 34),
(138, 'Ducimus dolore et ea.', 'Iure eaque est placeat qui cum. Dolores cumque accusantium expedita ut qui quo quod consequatur.', '2026-03-29', 'Done', 14, 22),
(139, 'Ducimus sit eum.', 'Itaque nemo enim veniam omnis dolorum similique. Quaerat quia ea libero tempora iste aut. Libero animi iusto nihil consequuntur exercitationem eos voluptatem.', '2026-01-22', 'Done', 13, 25),
(140, 'Accusantium quibusdam necessitatibus sint maxime.', NULL, NULL, 'Done', 15, NULL),
(141, 'Dolor atque quo quis dolorem.', 'Vitae aut ipsa voluptatem soluta at ad vel excepturi. Aspernatur quam cupiditate voluptatem ipsa ut dolor.', NULL, 'Doing', 11, 26),
(142, 'Nobis expedita nulla adipisci.', 'Unde iusto sint et voluptates voluptatem. Similique voluptatum et voluptates eos laborum. Quia suscipit amet quia quos sequi aut nisi corrupti.', '2026-04-08', 'To Do', 11, 30),
(143, 'Ut repellat aut.', 'Error magnam ipsum vel quod. Voluptatem voluptatem ipsam dolores atque eligendi.', '2026-02-27', 'Doing', 12, 22),
(144, 'Qui inventore qui aut enim.', 'Sint aliquam sit aliquid. Rem quia dolor facere atque magnam est qui. Ut odio natus nostrum eveniet maiores et.', '2026-02-22', 'Done', 13, 34),
(145, 'Enim voluptatum nulla iure.', 'Dolores pariatur praesentium voluptatem amet reiciendis beatae. Enim quia dolor ea eos quia quidem iure. Ea sint et perferendis tempora.', '2026-01-30', 'Doing', 12, 34),
(146, 'Ea non et labore ut.', 'Aliquid exercitationem corporis aut commodi suscipit. Mollitia minima cum repudiandae nulla accusantium delectus. Fugiat ullam aut vitae magni quod et.', NULL, 'Doing', 15, 34),
(147, 'Minus reiciendis et in vel id.', 'Ducimus magni doloremque quibusdam illum magnam explicabo. Recusandae non enim omnis nulla quia qui. Molestiae dolorum et quasi incidunt veritatis.', NULL, 'To Do', 11, 32),
(148, 'Omnis sit asperiores repudiandae.', NULL, NULL, 'Done', 13, 33),
(149, 'Vero laborum culpa explicabo.', NULL, '2026-01-27', 'Doing', 15, 23),
(150, 'Hic deserunt et et.', 'Qui eaque quis aut est earum. Et dicta laboriosam velit quo voluptates non quos hic.', NULL, 'To Do', 11, 27),
(151, 'Reprehenderit in et rem quis ipsa.', NULL, '2026-03-19', 'Doing', 13, 31),
(152, 'Qui ipsa quibusdam vel.', 'Sit rerum dicta aut aperiam iste itaque et. Architecto facilis fugiat deleniti voluptas sit id non est.', '2026-04-13', 'Done', 11, 27),
(153, 'Commodi repellat ipsum.', 'Aut quo ducimus soluta est. Ex quia et aperiam possimus.', NULL, 'To Do', 11, 30),
(154, 'Nam rem et distinctio magnam.', 'Molestias corporis eius est amet dicta. Corrupti esse asperiores doloribus.', NULL, 'To Do', 13, 29),
(155, 'Hic nisi quae voluptatem.', 'Sapiente quas dicta ut et animi consequatur. Dolores quidem tempora cum magni molestias. Et fuga ducimus iure quaerat magni reiciendis.', '2026-03-27', 'Done', 12, 21),
(156, 'Iusto molestiae assumenda inventore autem non.', 'Error dolores asperiores ut et veniam dolorem minus. Natus fuga temporibus ut minima.', '2026-02-13', 'To Do', 15, 22),
(157, 'Impedit quos sit esse dolores provident.', 'Impedit eum necessitatibus ut consequatur qui quia at consequatur. Dolor impedit repudiandae deserunt et ratione. Dolor deserunt nesciunt sint aut alias vel ut.', '2026-03-27', 'To Do', 12, NULL),
(158, 'Repellat ut dolores suscipit.', 'Est et ullam autem nemo praesentium. Aut repellendus sint dicta eligendi. Vel et unde sint autem rerum a quia.', '2026-04-02', 'To Do', 13, 24),
(159, 'Ullam ut ut nisi.', 'Atque consequuntur autem corporis numquam porro. Voluptatibus iure corrupti nam odio tempora quae. Et doloribus iste possimus deserunt vel id.', NULL, 'Done', 12, NULL),
(160, 'Ut voluptatem ut atque non.', NULL, '2026-02-03', 'To Do', 15, NULL),
(161, 'Consequatur dolor ea neque nostrum rem.', 'Ea illo eaque voluptatum aliquam accusamus repellat. Veritatis quidem fugiat distinctio ipsum culpa minima est libero. Et minima dolor voluptates repellat laborum.', '2026-03-02', 'Done', 12, 32),
(162, 'Et dolorem asperiores eaque voluptatem.', 'Aut ut doloremque at ut molestiae eligendi. Magnam et quasi maiores numquam nisi.', '2026-02-21', 'Doing', 13, 28),
(163, 'Voluptates laboriosam earum.', NULL, NULL, 'To Do', 15, 27),
(164, 'Voluptates delectus consequatur quo.', 'Officia qui culpa perspiciatis suscipit. Omnis magnam blanditiis voluptatem dicta harum non est. Sed voluptate laborum qui soluta ut.', '2026-02-25', 'Done', 13, 31),
(165, 'Officia sequi optio aut.', NULL, NULL, 'Doing', 15, 26),
(166, 'Vitae id similique rerum.', 'Consectetur quis et pariatur id facilis. Qui est unde minima necessitatibus. Ipsa est repellat ut.', '2026-04-01', 'To Do', 12, NULL),
(167, 'Et culpa omnis corrupti magni libero.', NULL, '2026-04-16', 'To Do', 15, 28),
(168, 'Porro ratione at nisi.', 'Accusantium numquam facere ex magni est ea voluptatibus. Fugit non necessitatibus maxime rerum. Omnis minima et et dignissimos.', '2026-03-11', 'To Do', 12, 27),
(169, 'Voluptatibus repudiandae blanditiis est.', 'Sunt non corrupti cupiditate impedit voluptatibus id deserunt. Et reiciendis quis ut voluptas dolorum omnis quae. Debitis maxime nam minus repellendus.', NULL, 'To Do', 12, NULL),
(170, 'Officia unde sed corporis explicabo ut.', 'Hic accusantium doloremque nemo fugiat. Tempore aut id modi et dolores. Ex id ad reiciendis et.', NULL, 'Done', 14, 23),
(171, 'Fugiat voluptatibus sit.', 'Et qui aut corporis adipisci itaque magnam. Modi debitis consectetur molestias. Qui id blanditiis iure voluptas nobis.', '2026-04-12', 'Done', 13, 23),
(172, 'Sunt sint molestiae quis aut eligendi.', 'Sunt aspernatur et aperiam. Ea magni laboriosam laudantium velit rerum quidem.', NULL, 'Done', 11, 34),
(173, 'Ut ex officia.', 'Quidem et modi quae iusto architecto. Nobis voluptatem doloremque sequi fugit facere sapiente. Est hic rem soluta iste quo quo sint.', '2026-03-17', 'Done', 14, 20),
(174, 'Quisquam enim voluptatum.', 'Doloremque accusantium magni nemo dolorem voluptatem quasi reprehenderit iure. Ut tenetur et temporibus voluptatem aliquid molestiae sunt. Aut facere id ut quasi laborum porro possimus incidunt.', '2026-03-13', 'To Do', 14, 22),
(175, 'Deserunt voluptatem labore ad ipsum.', 'Provident ullam fuga sint dolorem sit quibusdam. Aperiam earum dolore voluptatem totam. Optio explicabo nulla nostrum aperiam sed consequuntur.', '2026-03-26', 'Doing', 14, 26),
(176, 'Asperiores repellendus fugiat eos labore qui.', NULL, '2026-04-06', 'To Do', 12, 34),
(177, 'Amet aliquid quia qui.', 'Odit aut velit non impedit nulla nemo porro. Est dolor reprehenderit molestiae porro repellat eaque iste.', '2026-03-28', 'Done', 15, 29),
(178, 'Sunt maiores ut dolorem.', NULL, NULL, 'Done', 11, NULL),
(179, 'Ad consequatur consequuntur incidunt et ut.', 'Minus sapiente porro sed qui ut. Accusantium consequatur libero eum illum reiciendis.', '2026-03-19', 'Doing', 13, 26),
(180, 'Quos distinctio ut dicta commodi.', 'Impedit optio laudantium ipsa molestiae nihil. Modi error officiis quo ut veniam commodi aliquid quasi. Suscipit non qui cumque inventore optio fugit molestiae.', NULL, 'Doing', 12, 34),
(181, 'Aut autem provident eum placeat.', NULL, '2026-01-18', 'Done', 15, NULL),
(182, 'Exercitationem corporis perferendis saepe et.', NULL, '2026-04-10', 'Doing', 14, 30),
(183, 'Asperiores tempora voluptatem delectus mollitia.', 'Recusandae laborum perspiciatis velit libero nihil rerum. Molestiae aut corrupti accusamus dolor est quas. Dolorum error dolore laudantium distinctio aut.', NULL, 'Done', 15, 22),
(184, 'Sed voluptas consequatur aut ut corporis.', 'Adipisci mollitia neque facere reiciendis quis suscipit sit iure. Doloremque quos non culpa perspiciatis et. Aliquam odio quia consequuntur.', NULL, 'Done', 11, 23),
(185, 'Neque animi laboriosam id.', 'Minima possimus doloremque qui qui magni doloremque. Tempora sed aut perferendis aut et laudantium placeat.', '2026-04-08', 'Doing', 14, 28),
(186, 'Et repellat exercitationem enim.', 'Debitis assumenda qui esse quia. Earum eum nulla tempora aliquid. Corrupti non ut veniam adipisci et.', NULL, 'Doing', 15, 29),
(187, 'Quia ullam dolor fugit sint.', NULL, NULL, 'Doing', 15, 22),
(188, 'Omnis molestias veritatis.', 'Eum repudiandae sapiente et. Rem quae sit cumque suscipit maxime. Pariatur autem consequatur doloremque modi ut non at.', NULL, 'Doing', 13, 22),
(189, 'Animi consequatur unde doloremque aut.', 'Aut et excepturi delectus eligendi porro corporis inventore. Rerum corrupti dolor rem totam non id.', NULL, 'To Do', 14, 22),
(190, 'Dignissimos maiores voluptas corrupti.', 'Provident perspiciatis qui repellendus earum molestiae. Porro cupiditate quia ea illum.', NULL, 'Done', 14, 27),
(191, 'Rem sunt voluptas voluptas corporis.', 'Incidunt dolores maxime exercitationem amet eos voluptatem. Sit voluptatum sequi illo quas occaecati iste.', NULL, 'To Do', 14, 26),
(192, 'Adipisci aliquid rerum sed.', 'Ut voluptatem vitae vel. Quae alias voluptate maiores qui ex libero architecto. Voluptatem facilis quibusdam veniam tenetur et in asperiores.', '2026-03-02', 'Done', 15, NULL),
(193, 'Consequuntur enim eum delectus eligendi ut.', NULL, NULL, 'To Do', 15, 29),
(194, 'Perspiciatis omnis ipsam non.', 'Nisi amet eum voluptatem nulla tempore atque cupiditate. Et consequatur amet rerum enim veniam consequuntur beatae.', NULL, 'Doing', 14, 28),
(195, 'Illum dolorem cupiditate cumque beatae.', 'Sapiente laborum voluptates dolorem quo. Aut provident aut voluptatem fuga.', NULL, 'Doing', 13, NULL),
(196, 'Ad vel vel nulla unde.', 'Inventore pariatur quas rerum corrupti porro. Qui beatae officiis voluptate et et.', '2026-01-29', 'Doing', 15, 20),
(197, 'Sit officiis tempora.', 'Maxime iure at distinctio saepe. Quam explicabo magni beatae iure aliquam a quia voluptatibus.', '2026-03-17', 'To Do', 11, 24),
(198, 'Dolorum tenetur ullam quam nesciunt.', 'Voluptatibus commodi eligendi doloremque eaque. Illo hic voluptatibus molestiae voluptatem temporibus vel.', '2026-02-06', 'To Do', 11, 30),
(199, 'Tempore ad sapiente est.', 'Debitis inventore odit numquam quia beatae est et. Maiores velit vel in quam voluptatem.', '2026-04-14', 'Doing', 15, 20),
(200, 'Reiciendis voluptatem quas assumenda commodi.', 'Sint laborum illum quidem illo eos voluptatem. Quam dolor voluptatem saepe in delectus voluptatem. Dolores unde laborum illo laboriosam est repellendus voluptatem.', '2026-02-28', 'Doing', 15, 31),
(201, 'Architecto est molestiae optio.', 'Mollitia voluptas a iure officia magni quis et. Culpa neque minus inventore quo quia placeat delectus ea.', '2026-02-02', 'Done', 12, 21),
(202, 'Alias quam perspiciatis eum ut.', 'Veritatis repellat non labore. Dolores quisquam est est in nesciunt.', NULL, 'To Do', 15, 32),
(203, 'Ipsum minus dolor non.', 'Sit consequuntur voluptatibus enim quisquam minima eos corporis. Quam aperiam aspernatur ab sit sunt.', '2026-03-08', 'Done', 13, NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `doctrine_migration_versions`
--
ALTER TABLE `doctrine_migration_versions`
  ADD PRIMARY KEY (`version`);

--
-- Index pour la table `employe`
--
ALTER TABLE `employe`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_F804D3B9F6203804` (`statut_id`);

--
-- Index pour la table `messenger_messages`
--
ALTER TABLE `messenger_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_75EA56E0FB7336F0` (`queue_name`),
  ADD KEY `IDX_75EA56E0E3BD61CE` (`available_at`),
  ADD KEY `IDX_75EA56E016BA31DB` (`delivered_at`);

--
-- Index pour la table `projet`
--
ALTER TABLE `projet`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `projet_employe`
--
ALTER TABLE `projet_employe`
  ADD PRIMARY KEY (`projet_id`,`employe_id`),
  ADD KEY `IDX_7A2E8EC8C18272` (`projet_id`),
  ADD KEY `IDX_7A2E8EC81B65292` (`employe_id`);

--
-- Index pour la table `statut_employe`
--
ALTER TABLE `statut_employe`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `tache`
--
ALTER TABLE `tache`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_93872075C18272` (`projet_id`),
  ADD KEY `IDX_93872075CB25077` (`employe_assigne_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `employe`
--
ALTER TABLE `employe`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT pour la table `messenger_messages`
--
ALTER TABLE `messenger_messages`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `projet`
--
ALTER TABLE `projet`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT pour la table `statut_employe`
--
ALTER TABLE `statut_employe`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT pour la table `tache`
--
ALTER TABLE `tache`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=204;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `employe`
--
ALTER TABLE `employe`
  ADD CONSTRAINT `FK_F804D3B9F6203804` FOREIGN KEY (`statut_id`) REFERENCES `statut_employe` (`id`);

--
-- Contraintes pour la table `projet_employe`
--
ALTER TABLE `projet_employe`
  ADD CONSTRAINT `FK_7A2E8EC81B65292` FOREIGN KEY (`employe_id`) REFERENCES `employe` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_7A2E8EC8C18272` FOREIGN KEY (`projet_id`) REFERENCES `projet` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `tache`
--
ALTER TABLE `tache`
  ADD CONSTRAINT `FK_93872075C18272` FOREIGN KEY (`projet_id`) REFERENCES `projet` (`id`),
  ADD CONSTRAINT `FK_93872075CB25077` FOREIGN KEY (`employe_assigne_id`) REFERENCES `employe` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
