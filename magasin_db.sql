-- phpMyAdmin SQL Dump
-- version 3.4.5
-- http://www.phpmyadmin.net
--
-- Client: localhost
-- Généré le : Mer 28 Avril 2021 à 17:08
-- Version du serveur: 5.5.16
-- Version de PHP: 5.3.8

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Base de données: `magasin_db`
--

-- --------------------------------------------------------

--
-- Structure de la table `tb_action`
--

CREATE TABLE IF NOT EXISTS `tb_action` (
  `id_action` bigint(20) NOT NULL AUTO_INCREMENT,
  `nom_prod` varchar(150) NOT NULL,
  `qte_prod` int(11) NOT NULL,
  `date_exp` varchar(50) NOT NULL,
  `date_action` datetime NOT NULL,
  `mag_num` int(11) NOT NULL,
  `nature_action` varchar(50) NOT NULL,
  PRIMARY KEY (`id_action`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=10 ;

--
-- Contenu de la table `tb_action`
--



-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `v_stock1`
--
CREATE TABLE IF NOT EXISTS `v_stock1` (
`nom_prod` varchar(150)
,`qte_prod` bigint(20)
,`mag_num` int(11)
,`nature_action` varchar(50)
,`date_exp` varchar(50)
);
-- --------------------------------------------------------

--
-- Structure de la vue `v_stock1`
--
DROP TABLE IF EXISTS `v_stock1`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_stock1` AS select `tb_action`.`nom_prod` AS `nom_prod`,`tb_action`.`qte_prod` AS `qte_prod`,`tb_action`.`mag_num` AS `mag_num`,`tb_action`.`nature_action` AS `nature_action`,`tb_action`.`date_exp` AS `date_exp` from `tb_action` where (`tb_action`.`nature_action` = 'DEPOT') union select `tb_action`.`nom_prod` AS `nom_prod`,-(`tb_action`.`qte_prod`) AS `qte_prod`,`tb_action`.`mag_num` AS `mag_num`,`tb_action`.`nature_action` AS `nature_action`,`tb_action`.`date_exp` AS `date_exp` from `tb_action` where (`tb_action`.`nature_action` = 'RETRAIT');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
