-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Tempo de geração: 31/08/2025 às 18:25
-- Versão do servidor: 10.11.10-MariaDB-log
-- Versão do PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `u852175255_caixamisterios`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `admins`
--

INSERT INTO `admins` (`id`, `nome`, `email`, `senha`) VALUES
(10252, 'lucas gabriel batista da silva', 'leopardovida@gmail.com', '$2y$10$tJHlNNewKcwflJsplt9OTOzxRCS7AinnL7stZpylFNqzI7Q29uT66');

-- --------------------------------------------------------

--
-- Estrutura para tabela `apostas`
--

CREATE TABLE `apostas` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `valor` decimal(10,2) DEFAULT NULL,
  `premio` decimal(10,2) DEFAULT NULL,
  `data` datetime DEFAULT current_timestamp(),
  `simbolos` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `comissoes`
--

CREATE TABLE `comissoes` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `indicado_id` int(11) NOT NULL,
  `transacao_id` int(11) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `criado_em` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `configuracoes`
--

CREATE TABLE `configuracoes` (
  `id` int(11) NOT NULL,
  `min_deposito` decimal(10,2) DEFAULT NULL,
  `max_deposito` decimal(10,2) DEFAULT NULL,
  `min_saque` decimal(10,2) DEFAULT NULL,
  `max_saque` decimal(10,2) DEFAULT NULL,
  `bonus_inicial` decimal(5,2) DEFAULT NULL,
  `moeda` varchar(10) DEFAULT NULL,
  `afiliado_lv1` decimal(5,2) DEFAULT NULL,
  `afiliado_lv2` decimal(5,2) DEFAULT NULL,
  `tipo_comissao` varchar(20) DEFAULT NULL,
  `valor_comissao` decimal(10,2) DEFAULT NULL,
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `distribuicao_json` text DEFAULT NULL,
  `bonus_deposito` float DEFAULT 0,
  `rollover_multiplicador` float DEFAULT 2,
  `min_saque_comissao` decimal(10,2) NOT NULL DEFAULT 10.00,
  `max_saque_comissao` decimal(10,2) NOT NULL DEFAULT 1000.00,
  `valor_comissao_n2` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `configuracoes`
--

INSERT INTO `configuracoes` (`id`, `min_deposito`, `max_deposito`, `min_saque`, `max_saque`, `bonus_inicial`, `moeda`, `afiliado_lv1`, `afiliado_lv2`, `tipo_comissao`, `valor_comissao`, `atualizado_em`, `distribuicao_json`, `bonus_deposito`, `rollover_multiplicador`, `min_saque_comissao`, `max_saque_comissao`, `valor_comissao_n2`) VALUES
(1, 1.00, 1000.00, 100.00, 1000.00, 0.00, '', 0.00, 0.00, 'revshare', 60.00, '2025-08-31 01:19:19', NULL, 100, 2, 100.00, 10000.00, 10.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `gateways`
--

CREATE TABLE `gateways` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `client_id` varchar(255) NOT NULL,
  `client_secret` varchar(255) DEFAULT NULL,
  `api_key` varchar(255) DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `callback_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `gateways`
--

INSERT INTO `gateways` (`id`, `nome`, `client_id`, `client_secret`, `api_key`, `ativo`, `callback_url`) VALUES
(1, 'pixup', 'Lucasdasbets__9542550785551941', '2553011b21d19d61d7c118855ed620118a2c5a84c7aab1b0370dbef0973ded3f', NULL, 1, 'https://caixamisteriosahub.online/webhook-pix.php');

-- --------------------------------------------------------

--
-- Estrutura para tabela `historico_jogos`
--

CREATE TABLE `historico_jogos` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `raspadinha_id` int(11) DEFAULT NULL,
  `valor_apostado` decimal(10,2) DEFAULT NULL,
  `valor_premiado` decimal(10,2) DEFAULT NULL,
  `data_jogo` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `historico_jogos`
--

INSERT INTO `historico_jogos` (`id`, `usuario_id`, `raspadinha_id`, `valor_apostado`, `valor_premiado`, `data_jogo`) VALUES
(3708, 10252, 1, 1.00, 0.00, '2025-08-29 21:00:15'),
(3709, 10252, 1, 1.00, 0.00, '2025-08-29 21:00:22'),
(3710, 10252, 1, 1.00, 0.00, '2025-08-29 21:00:30'),
(3711, 10252, 1, 1.00, 20.00, '2025-08-29 21:00:39'),
(3712, 10252, 1, 1.00, 0.00, '2025-08-29 21:01:05'),
(3713, 10252, 1, 1.00, 10.00, '2025-08-29 21:01:12'),
(3714, 10252, 4, 50.00, 150.00, '2025-08-29 21:26:18'),
(3715, 10252, 4, 50.00, 0.00, '2025-08-29 21:26:30'),
(3716, 10252, 4, 50.00, 0.00, '2025-08-29 21:26:39'),
(3717, 10252, 4, 50.00, 0.00, '2025-08-29 21:26:48'),
(3718, 10252, 4, 50.00, 50.00, '2025-08-29 21:26:57'),
(3719, 10252, 4, 50.00, 50.00, '2025-08-29 21:27:06'),
(3720, 10252, 4, 50.00, 0.00, '2025-08-29 21:27:15'),
(3721, 10252, 4, 50.00, 50.00, '2025-08-29 21:28:07'),
(3722, 10252, 4, 50.00, 200.00, '2025-08-29 21:28:15'),
(3723, 10252, 4, 50.00, 25.00, '2025-08-29 21:28:22'),
(3724, 10252, 4, 50.00, 25.00, '2025-08-29 21:28:30'),
(3725, 10254, 1, 1.00, 10.00, '2025-08-29 21:34:08'),
(3726, 10254, 1, 1.00, 0.00, '2025-08-29 21:34:16'),
(3727, 10254, 1, 1.00, 10.00, '2025-08-29 21:34:24'),
(3728, 10254, 1, 1.00, 0.00, '2025-08-29 21:34:46'),
(3729, 10254, 1, 1.00, 0.00, '2025-08-29 21:34:52'),
(3730, 10254, 1, 1.00, 20.00, '2025-08-29 21:35:00'),
(3731, 10254, 3, 15.00, 0.00, '2025-08-29 21:35:24'),
(3732, 10254, 3, 15.00, 4.00, '2025-08-29 21:35:31'),
(3733, 10254, 3, 15.00, 0.00, '2025-08-29 21:35:38'),
(3734, 10255, 3, 15.00, 0.00, '2025-08-29 21:39:31'),
(3735, 10255, 3, 15.00, 4.00, '2025-08-29 21:39:42'),
(3736, 10255, 2, 5.00, 5.00, '2025-08-29 21:40:00'),
(3737, 10255, 2, 5.00, 2.00, '2025-08-29 21:40:08'),
(3738, 10255, 2, 5.00, 0.00, '2025-08-29 21:40:16'),
(3739, 10255, 2, 5.00, 4.00, '2025-08-29 21:40:44'),
(3740, 10255, 2, 5.00, 0.00, '2025-08-29 21:40:52'),
(3741, 10255, 2, 5.00, 0.00, '2025-08-29 21:41:01'),
(3742, 10255, 2, 5.00, 0.00, '2025-08-29 21:41:10'),
(3743, 10255, 2, 5.00, 0.00, '2025-08-29 21:41:17'),
(3744, 10255, 2, 5.00, 4.00, '2025-08-29 21:41:25'),
(3745, 10255, 2, 5.00, 3.00, '2025-08-29 21:41:34'),
(3746, 10255, 2, 5.00, 0.00, '2025-08-29 21:41:42'),
(3747, 10255, 2, 5.00, 0.00, '2025-08-29 21:43:05'),
(3748, 10255, 2, 5.00, 0.00, '2025-08-29 21:43:25'),
(3749, 10255, 2, 5.00, 5.00, '2025-08-29 21:43:33'),
(3750, 10255, 2, 5.00, 2.00, '2025-08-29 21:43:42'),
(3751, 10255, 2, 5.00, 0.00, '2025-08-29 21:43:50'),
(3752, 10255, 2, 5.00, 0.00, '2025-08-29 21:43:58'),
(3753, 10255, 2, 5.00, 4.00, '2025-08-29 21:44:07'),
(3754, 10255, 2, 5.00, 0.00, '2025-08-29 21:44:16'),
(3755, 10255, 2, 5.00, 3.00, '2025-08-29 21:44:24'),
(3756, 10255, 2, 5.00, 0.00, '2025-08-29 21:44:33'),
(3757, 10255, 1, 1.00, 10.00, '2025-08-29 21:44:45'),
(3758, 10255, 1, 1.00, 10.00, '2025-08-29 21:44:53'),
(3759, 10255, 1, 1.00, 10.00, '2025-08-29 21:45:00'),
(3760, 10255, 1, 1.00, 10.00, '2025-08-29 21:45:08'),
(3761, 10255, 1, 1.00, 10.00, '2025-08-29 21:45:17'),
(3762, 10255, 1, 1.00, 10.00, '2025-08-29 21:45:26'),
(3763, 10255, 1, 1.00, 20.00, '2025-08-29 21:45:34'),
(3764, 10255, 1, 1.00, 20.00, '2025-08-29 21:45:42'),
(3765, 10255, 1, 1.00, 20.00, '2025-08-29 21:45:50'),
(3766, 10255, 1, 1.00, 20.00, '2025-08-29 21:45:58'),
(3767, 10255, 4, 50.00, 20.00, '2025-08-29 21:46:13'),
(3768, 10255, 4, 50.00, 0.00, '2025-08-29 21:46:21'),
(3769, 10255, 5, 1.00, 20.00, '2025-08-29 21:46:32'),
(3770, 10255, 5, 1.00, 25.00, '2025-08-29 21:46:39'),
(3771, 10255, 5, 1.00, 25.00, '2025-08-29 21:46:47'),
(3772, 10255, 5, 1.00, 20.00, '2025-08-29 21:46:55'),
(3773, 10255, 5, 1.00, 20.00, '2025-08-29 21:47:47'),
(3774, 10255, 5, 1.00, 20.00, '2025-08-29 21:47:54'),
(3775, 10255, 4, 50.00, 20.00, '2025-08-29 21:48:19'),
(3776, 10255, 4, 50.00, 20.00, '2025-08-29 21:48:27'),
(3777, 10255, 3, 15.00, 20.00, '2025-08-29 21:48:47'),
(3778, 10255, 3, 15.00, 4.00, '2025-08-29 21:48:55'),
(3779, 10255, 2, 5.00, 2.00, '2025-08-29 21:49:05'),
(3780, 10255, 2, 5.00, 3.00, '2025-08-29 21:49:13'),
(3781, 10255, 2, 5.00, 7.00, '2025-08-29 21:49:21'),
(3782, 10255, 4, 50.00, 25.00, '2025-08-29 21:50:07'),
(3783, 10255, 4, 50.00, 25.00, '2025-08-29 21:50:15'),
(3784, 10255, 4, 50.00, 25.00, '2025-08-29 21:50:22'),
(3785, 10252, 4, 50.00, 20.00, '2025-08-29 21:55:13'),
(3786, 10252, 4, 50.00, 200.00, '2025-08-29 21:55:24'),
(3787, 10252, 4, 50.00, 25.00, '2025-08-29 21:55:32'),
(3788, 10252, 4, 50.00, 20.00, '2025-08-29 21:55:48'),
(3789, 10252, 4, 50.00, 50.00, '2025-08-29 21:55:56'),
(3790, 10252, 4, 50.00, 50.00, '2025-08-29 21:56:16'),
(3791, 10252, 1, 1.00, 10.00, '2025-08-29 22:37:25'),
(3792, 10252, 1, 1.00, 20.00, '2025-08-29 22:37:34'),
(3793, 10252, 1, 1.00, 20.00, '2025-08-29 22:37:44'),
(3794, 10256, 5, 1.00, 20.00, '2025-08-29 23:00:32'),
(3795, 10256, 5, 1.00, 0.00, '2025-08-29 23:00:49'),
(3796, 10255, 4, 50.00, 20.00, '2025-08-29 23:30:42'),
(3797, 10255, 4, 50.00, 100.00, '2025-08-29 23:30:49'),
(3798, 10255, 4, 50.00, 25.00, '2025-08-29 23:30:57'),
(3799, 10255, 4, 50.00, 20.00, '2025-08-29 23:31:04'),
(3800, 10255, 4, 50.00, 25.00, '2025-08-29 23:31:10'),
(3801, 10256, 3, 15.00, 0.00, '2025-08-30 05:52:26'),
(3802, 10256, 3, 15.00, 5.00, '2025-08-30 05:52:37'),
(3803, 10256, 3, 15.00, 4.00, '2025-08-30 05:52:46'),
(3804, 10256, 3, 15.00, 0.00, '2025-08-30 05:52:54'),
(3805, 10256, 3, 15.00, 5.00, '2025-08-30 05:53:01'),
(3806, 10256, 3, 15.00, 0.00, '2025-08-30 05:53:11'),
(3807, 10256, 3, 15.00, 5.00, '2025-08-30 05:53:19'),
(3808, 10256, 3, 15.00, 0.00, '2025-08-30 05:53:29'),
(3809, 10256, 3, 15.00, 0.00, '2025-08-30 05:53:36'),
(3810, 10256, 3, 15.00, 100.00, '2025-08-30 05:56:44'),
(3811, 10256, 3, 15.00, 10.00, '2025-08-30 05:56:59'),
(3812, 10256, 3, 15.00, 4.00, '2025-08-30 05:57:06'),
(3813, 10256, 3, 15.00, 5.00, '2025-08-30 05:57:19'),
(3814, 10256, 3, 15.00, 0.00, '2025-08-30 05:57:27'),
(3815, 10256, 3, 15.00, 20.00, '2025-08-30 05:57:27'),
(3816, 10256, 3, 15.00, 4.00, '2025-08-30 05:57:34'),
(3817, 10256, 4, 50.00, 25.00, '2025-08-30 05:57:52'),
(3818, 10256, 4, 50.00, 150.00, '2025-08-30 05:58:00'),
(3819, 10256, 4, 50.00, 20.00, '2025-08-30 05:58:08'),
(3820, 10256, 4, 50.00, 0.00, '2025-08-30 05:58:15'),
(3821, 10256, 4, 50.00, 20.00, '2025-08-30 05:58:29'),
(3822, 10256, 4, 50.00, 100.00, '2025-08-30 05:58:36'),
(3823, 10256, 4, 50.00, 50.00, '2025-08-30 05:58:45'),
(3824, 10256, 4, 50.00, 25.00, '2025-08-30 05:58:53'),
(3825, 10256, 4, 50.00, 25.00, '2025-08-30 05:59:00'),
(3826, 10256, 4, 50.00, 0.00, '2025-08-30 05:59:09'),
(3827, 10256, 4, 50.00, 20.00, '2025-08-30 05:59:17'),
(3828, 10256, 4, 50.00, 20.00, '2025-08-30 05:59:24'),
(3829, 10256, 4, 50.00, 0.00, '2025-08-30 05:59:32'),
(3830, 10256, 3, 15.00, 10.00, '2025-08-30 06:02:48'),
(3831, 10256, 3, 15.00, 20.00, '2025-08-30 06:02:57'),
(3832, 10256, 1, 1.00, 10.00, '2025-08-30 06:03:29'),
(3833, 10256, 3, 15.00, 5.00, '2025-08-30 06:03:45'),
(3834, 10256, 3, 15.00, 20.00, '2025-08-30 06:03:52'),
(3835, 10256, 4, 50.00, 25.00, '2025-08-30 06:04:05'),
(3836, 10256, 4, 50.00, 25.00, '2025-08-30 06:04:12'),
(3837, 10256, 4, 50.00, 25.00, '2025-08-30 06:04:20'),
(3838, 10256, 4, 50.00, 50.00, '2025-08-30 06:04:29'),
(3839, 10256, 4, 50.00, 50.00, '2025-08-30 06:04:37'),
(3840, 10256, 4, 50.00, 25.00, '2025-08-30 06:04:45'),
(3841, 10256, 5, 1.00, 20.00, '2025-08-30 06:04:59'),
(3842, 10256, 5, 1.00, 25.00, '2025-08-30 06:05:07'),
(3843, 10256, 4, 50.00, 20.00, '2025-08-30 06:06:00'),
(3844, 10256, 4, 50.00, 20.00, '2025-08-30 06:06:08'),
(3845, 10256, 4, 50.00, 20.00, '2025-08-30 06:06:17'),
(3846, 10256, 4, 50.00, 50.00, '2025-08-30 06:06:24'),
(3847, 10256, 4, 50.00, 25.00, '2025-08-30 06:06:33'),
(3848, 10256, 3, 15.00, 4.00, '2025-08-30 06:06:48'),
(3849, 10256, 3, 15.00, 5.00, '2025-08-30 06:06:55'),
(3850, 10256, 4, 50.00, 20.00, '2025-08-30 06:07:33'),
(3851, 10256, 4, 50.00, 20.00, '2025-08-30 06:07:42'),
(3852, 10256, 4, 50.00, 25.00, '2025-08-30 06:07:50'),
(3853, 10256, 4, 50.00, 20.00, '2025-08-30 06:08:28'),
(3854, 10256, 4, 50.00, 20.00, '2025-08-30 06:08:36'),
(3855, 10252, 1, 1.00, 10.00, '2025-08-30 06:08:42'),
(3856, 10256, 4, 50.00, 25.00, '2025-08-30 06:08:46'),
(3857, 10252, 1, 1.00, 20.00, '2025-08-30 06:08:50'),
(3858, 10256, 4, 50.00, 25.00, '2025-08-30 06:08:54'),
(3859, 10256, 4, 50.00, 25.00, '2025-08-30 06:09:03'),
(3860, 10252, 1, 1.00, 0.00, '2025-08-30 06:09:25'),
(3861, 10252, 1, 1.00, 10.00, '2025-08-30 06:09:32'),
(3862, 10252, 1, 1.00, 0.00, '2025-08-30 06:09:39'),
(3863, 10252, 1, 1.00, 0.00, '2025-08-30 06:09:45'),
(3864, 10252, 1, 1.00, 0.00, '2025-08-30 06:09:52'),
(3865, 10252, 1, 1.00, 10.00, '2025-08-30 06:09:59'),
(3866, 10252, 1, 1.00, 0.00, '2025-08-30 06:10:08'),
(3867, 10252, 1, 1.00, 0.00, '2025-08-30 06:10:16'),
(3868, 10256, 4, 50.00, 250.00, '2025-08-30 06:11:06'),
(3869, 10256, 4, 50.00, 200.00, '2025-08-30 06:11:19'),
(3870, 10256, 4, 50.00, 50.00, '2025-08-30 06:11:26'),
(3871, 10256, 4, 50.00, 100.00, '2025-08-30 06:11:34'),
(3872, 10256, 4, 50.00, 50.00, '2025-08-30 06:11:41'),
(3873, 10252, 1, 1.00, 0.00, '2025-08-30 06:11:56'),
(3874, 10252, 1, 1.00, 20.00, '2025-08-30 06:12:04'),
(3875, 10256, 4, 50.00, 200.00, '2025-08-30 06:13:25'),
(3876, 10256, 4, 50.00, 25.00, '2025-08-30 06:13:39'),
(3877, 10256, 4, 50.00, 20.00, '2025-08-30 06:13:57'),
(3878, 10256, 4, 50.00, 50.00, '2025-08-30 06:13:57'),
(3879, 10256, 4, 50.00, 100.00, '2025-08-30 06:14:07'),
(3880, 10256, 4, 50.00, 20.00, '2025-08-30 06:14:15'),
(3881, 10256, 4, 50.00, 100.00, '2025-08-30 06:14:22'),
(3882, 10256, 4, 50.00, 200.00, '2025-08-30 06:14:30'),
(3883, 10252, 1, 1.00, 10.00, '2025-08-30 06:14:34'),
(3884, 10256, 4, 50.00, 100.00, '2025-08-30 06:14:37'),
(3885, 10256, 4, 50.00, 150.00, '2025-08-30 06:14:45'),
(3886, 10256, 4, 50.00, 20.00, '2025-08-30 06:14:53'),
(3887, 10252, 4, 50.00, 50.00, '2025-08-30 06:14:55'),
(3888, 10252, 4, 50.00, 20.00, '2025-08-30 06:15:02'),
(3889, 10252, 4, 50.00, 20.00, '2025-08-30 06:15:09'),
(3890, 10256, 4, 50.00, 20.00, '2025-08-30 06:15:13'),
(3891, 10252, 4, 50.00, 20.00, '2025-08-30 06:15:17'),
(3892, 10256, 4, 50.00, 20.00, '2025-08-30 06:15:21'),
(3893, 10252, 4, 50.00, 200.00, '2025-08-30 06:15:24'),
(3894, 10256, 4, 50.00, 50.00, '2025-08-30 06:15:28'),
(3895, 10252, 4, 50.00, 150.00, '2025-08-30 06:15:32'),
(3896, 10252, 4, 50.00, 20.00, '2025-08-30 06:15:40'),
(3897, 10252, 4, 50.00, 20.00, '2025-08-30 06:15:55'),
(3898, 10256, 4, 50.00, 20.00, '2025-08-30 06:15:58'),
(3899, 10252, 4, 50.00, 100.00, '2025-08-30 06:16:04'),
(3900, 10256, 4, 50.00, 20.00, '2025-08-30 06:16:27'),
(3901, 10256, 4, 50.00, 20.00, '2025-08-30 06:16:35'),
(3902, 10256, 4, 50.00, 20.00, '2025-08-30 06:16:42'),
(3903, 10256, 4, 50.00, 150.00, '2025-08-30 06:16:50'),
(3904, 10256, 4, 50.00, 20.00, '2025-08-30 06:16:57'),
(3905, 10256, 4, 50.00, 50.00, '2025-08-30 06:17:05'),
(3906, 10256, 4, 50.00, 25.00, '2025-08-30 06:17:12'),
(3907, 10256, 4, 50.00, 50.00, '2025-08-30 06:17:21'),
(3908, 10256, 4, 50.00, 25.00, '2025-08-30 06:17:28'),
(3909, 10252, 4, 50.00, 0.00, '2025-08-30 06:20:08'),
(3910, 10252, 4, 50.00, 0.00, '2025-08-30 06:20:14'),
(3911, 10252, 3, 15.00, 0.00, '2025-08-30 06:20:47'),
(3912, 10256, 4, 50.00, 0.00, '2025-08-30 06:21:18'),
(3913, 10256, 4, 50.00, 0.00, '2025-08-30 06:21:28'),
(3914, 10256, 4, 50.00, 100.00, '2025-08-30 06:21:35'),
(3915, 10256, 4, 50.00, 0.00, '2025-08-30 06:21:43'),
(3916, 10256, 4, 50.00, 4500.00, '2025-08-30 06:21:50'),
(3917, 10252, 3, 15.00, 0.00, '2025-08-30 06:21:58'),
(3918, 10252, 3, 15.00, 0.00, '2025-08-30 06:22:05'),
(3919, 10252, 4, 50.00, 20.00, '2025-08-30 06:22:16'),
(3920, 10252, 4, 50.00, 20.00, '2025-08-30 06:22:24'),
(3921, 10252, 4, 50.00, 200.00, '2025-08-30 06:22:33'),
(3922, 10252, 4, 50.00, 50.00, '2025-08-30 06:24:54'),
(3923, 10252, 4, 50.00, 5000.00, '2025-08-30 06:25:01'),
(3924, 10252, 4, 50.00, 4000.00, '2025-08-30 06:26:15'),
(3925, 10256, 3, 15.00, 0.00, '2025-08-30 06:34:24'),
(3926, 10256, 3, 15.00, 0.00, '2025-08-30 06:34:32'),
(3927, 10256, 3, 15.00, 0.00, '2025-08-30 06:34:40'),
(3928, 10256, 3, 15.00, 0.00, '2025-08-30 06:34:48'),
(3929, 10256, 3, 15.00, 0.00, '2025-08-30 06:34:57'),
(3930, 10256, 3, 15.00, 0.00, '2025-08-30 06:35:09'),
(3931, 10256, 3, 15.00, 0.00, '2025-08-30 06:35:16'),
(3932, 10256, 3, 15.00, 0.00, '2025-08-30 06:35:24'),
(3933, 10252, 5, 1.00, 0.00, '2025-08-30 07:06:29'),
(3934, 10252, 5, 1.00, 0.00, '2025-08-30 07:06:37'),
(3935, 10252, 5, 30.00, 0.00, '2025-08-30 17:58:43'),
(3936, 10252, 5, 30.00, 0.00, '2025-08-30 17:59:27'),
(3937, 10252, 5, 30.00, 25.00, '2025-08-30 17:59:59'),
(3938, 10252, 5, 30.00, 150.00, '2025-08-30 18:00:20'),
(3939, 10252, 5, 30.00, 20.00, '2025-08-30 18:01:29'),
(3940, 10252, 4, 50.00, 20.00, '2025-08-30 18:41:04'),
(3941, 10252, 4, 50.00, 25.00, '2025-08-30 18:41:19'),
(3942, 10252, 4, 50.00, 20.00, '2025-08-30 18:45:18'),
(3943, 10252, 4, 50.00, 20.00, '2025-08-30 18:45:25'),
(3944, 10252, 4, 50.00, 20.00, '2025-08-30 18:45:34'),
(3945, 10252, 4, 50.00, 20.00, '2025-08-30 18:45:41'),
(3946, 10252, 4, 50.00, 20.00, '2025-08-30 18:46:20'),
(3947, 10252, 4, 50.00, 20.00, '2025-08-30 18:46:29'),
(3948, 10252, 4, 50.00, 20.00, '2025-08-30 18:46:36'),
(3949, 10252, 4, 30.00, 20.00, '2025-08-30 19:04:43'),
(3950, 10261, 1, 1.00, 0.00, '2025-08-30 20:33:37'),
(3951, 10261, 1, 1.00, 0.00, '2025-08-30 20:33:55'),
(3952, 10261, 1, 1.00, 0.00, '2025-08-30 20:34:31'),
(3953, 10261, 1, 1.00, 0.00, '2025-08-30 20:36:54'),
(3954, 10261, 1, 1.00, 0.00, '2025-08-30 20:37:06'),
(3955, 10261, 1, 1.00, 0.00, '2025-08-30 20:37:15');

-- --------------------------------------------------------

--
-- Estrutura para tabela `raspadinhas`
--

CREATE TABLE `raspadinhas` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `data` datetime DEFAULT current_timestamp(),
  `premio` varchar(255) NOT NULL,
  `valor_ganho` decimal(10,2) DEFAULT 0.00,
  `custo` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `raspadinhas`
--

INSERT INTO `raspadinhas` (`id`, `usuario_id`, `data`, `premio`, `valor_ganho`, `custo`) VALUES
(1, 1, '2025-07-17 00:18:29', 'Iphone', 3000.00, 1.00),
(2, 1, '2025-07-17 00:18:32', 'R$1', 1.00, 1.00),
(3, 1, '2025-07-17 00:18:34', 'R$15', 15.00, 1.00),
(4, 1, '2025-07-17 00:20:09', 'Não foi dessa vez 😢', 0.00, 1.00),
(5, 1, '2025-07-17 00:20:12', 'Iphone', 3000.00, 1.00),
(6, 1, '2025-07-17 00:20:14', 'R$2', 2.00, 1.00),
(7, 1, '2025-07-17 00:20:16', 'Não foi dessa vez 😢', 0.00, 1.00),
(8, 1, '2025-07-17 00:20:17', 'R$10', 10.00, 1.00),
(9, 1, '2025-07-17 00:20:18', 'R$1', 1.00, 1.00),
(10, 1, '2025-07-17 00:20:18', 'Iphone', 3000.00, 1.00),
(11, 1, '2025-07-17 00:20:19', 'Não foi dessa vez 😢', 0.00, 1.00),
(12, 1, '2025-07-17 00:20:47', 'R$10', 10.00, 1.00),
(13, 1, '2025-07-17 00:20:52', 'Não foi dessa vez 😢', 0.00, 1.00),
(14, 1, '2025-07-17 00:21:20', 'R$5', 5.00, 1.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `raspadinhas_config`
--

CREATE TABLE `raspadinhas_config` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `chance_ganho` int(11) NOT NULL,
  `premios_json` text NOT NULL,
  `ativa` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `raspadinhas_config`
--

INSERT INTO `raspadinhas_config` (`id`, `nome`, `valor`, `chance_ganho`, `premios_json`, `ativa`) VALUES
(1, 'Raspadinha R$1', 1.00, 10, '{\"1\":50,\"2\":20,\"4\":10,\"10\":5,\"20\":0.001,\"50\":0.001,\"75\":0.001,\"100\":0.0008,\"150\":0.0008,\"200\":0.0006,\"250\":0.0006,\"500\":0.0004,\"1000\":0.0001}', 1),
(2, 'Raspadinha R$5', 5.00, 10, '{\"2\":50,\"3\":40,\"4\":30,\"5\":20,\"7\":0.001,\"10\":0.001,\"20\":0.001,\"25\":0.001,\"50\":0.001,\"100\":0.0009,\"150\":0.0009,\"200\":0.0008,\"250\":0.0008,\"300\":0.0006,\"400\":0.0006,\"500\":0.0006,\"600\":0.0004,\"750\":0.0004,\"1000\":0.0002,\"3000\":0.0002,\"4000\":0.0001,\"4500\":0.0001,\"5000\":0.0001}', 1),
(3, 'Raspadinha R$15', 15.00, 10, '{\"4\":60,\"5\":35,\"7\":15,\"10\":5,\"20\":0.001,\"25\":0.001,\"50\":0.001,\"100\":0.001,\"150\":0.001,\"200\":0.0009,\"250\":0.0009,\"300\":0.0008,\"400\":0.0008,\"500\":0.0006,\"600\":0.0006,\"750\":0.0006,\"1000\":0.0004,\"3000\":0.0004,\"4000\":0.0002,\"4500\":0.0002,\"5000\":0.0001,\"10000\":0.0001}', 1),
(4, 'Raspadinha R$30', 30.00, 10, '{\"20\":60,\"25\":30,\"50\":5,\"100\":0.001,\"150\":0.001,\"200\":0.001,\"250\":1.5,\"300\":0.3,\"400\":0.1,\"500\":0.0009,\"600\":0.0009,\"750\":0.0008,\"1000\":0.0008,\"1500\":0.0006,\"2000\":0.0006,\"2500\":0.0006,\"3000\":0.0004,\"4000\":0.0004,\"4500\":0.0004,\"5000\":0.0002,\"7000\":0.0001,\"15000\":0.0001}', 1),
(5, 'Raspadinha R$50', 50.00, 10, '{\"20\":40,\"25\":25,\"50\":15,\"100\":10,\"150\":5,\"200\":3,\"250\":1.5,\"300\":0.3,\"400\":0.1,\"500\":0.0009,\"600\":0.0009,\"750\":0.0008,\"1000\":0.0008,\"1500\":0.0006,\"2000\":0.0006,\"2500\":0.0006,\"3000\":0.0004,\"4000\":0.0004,\"4500\":0.0004,\"5000\":0.0001,\"7000\":0.0001,\"15000\":0.0001}', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `rollover`
--

CREATE TABLE `rollover` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `valor_deposito` decimal(10,2) NOT NULL,
  `valor_necessario` decimal(10,2) NOT NULL,
  `valor_acumulado` decimal(10,2) DEFAULT 0.00,
  `finalizado` tinyint(1) DEFAULT 0,
  `criado_em` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `rollover`
--

INSERT INTO `rollover` (`id`, `usuario_id`, `valor_deposito`, `valor_necessario`, `valor_acumulado`, `finalizado`, `criado_em`) VALUES
(40, 10251, 30.00, 60.00, 0.00, 0, '2025-08-27 01:18:56'),
(41, 10252, 1.00, 2.00, 0.00, 0, '2025-08-31 02:01:35'),
(42, 10252, 50.00, 100.00, 0.00, 0, '2025-08-31 02:28:03');

-- --------------------------------------------------------

--
-- Estrutura para tabela `roteamento_contador`
--

CREATE TABLE `roteamento_contador` (
  `chave` varchar(64) NOT NULL,
  `contador` int(11) NOT NULL DEFAULT 0,
  `atualizado_em` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `roteamento_contador`
--

INSERT INTO `roteamento_contador` (`chave`, `contador`, `atualizado_em`) VALUES
('pix_default', 0, '2025-08-30 15:38:18');

-- --------------------------------------------------------

--
-- Estrutura para tabela `saques`
--

CREATE TABLE `saques` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `chave_pix` varchar(255) NOT NULL,
  `tipo_chave` varchar(20) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'pendente',
  `external_id` varchar(64) DEFAULT NULL,
  `data` datetime DEFAULT current_timestamp(),
  `atualizado_em` datetime DEFAULT NULL,
  `data_aprovado` datetime DEFAULT NULL,
  `tipo` varchar(20) DEFAULT 'normal',
  `nome` varchar(255) NOT NULL,
  `taxId` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `saques`
--

INSERT INTO `saques` (`id`, `usuario_id`, `valor`, `chave_pix`, `tipo_chave`, `status`, `external_id`, `data`, `atualizado_em`, `data_aprovado`, `tipo`, `nome`, `taxId`) VALUES
(46, 10252, 500.00, '71238308147', 'CPF', 'recusado', 'saque_user10252_68b21e2a9a4c1', '2025-08-29 21:39:54', NULL, '2025-08-29 21:40:10', 'normal', 'lucas gabriel batista da silva', '71238308147');

-- --------------------------------------------------------

--
-- Estrutura para tabela `transacoes_pix`
--

CREATE TABLE `transacoes_pix` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `external_id` varchar(255) NOT NULL,
  `status` varchar(20) DEFAULT 'pendente',
  `conta_recebedora` varchar(20) DEFAULT NULL,
  `criado_em` datetime DEFAULT current_timestamp(),
  `transaction_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `transacoes_pix`
--

INSERT INTO `transacoes_pix` (`id`, `usuario_id`, `telefone`, `valor`, `external_id`, `status`, `conta_recebedora`, `criado_em`, `transaction_id`) VALUES
(140, 10252, '(62) 99948-4069', 30.00, 'e14a61d47d8fbb0ba418997bbaef3288', 'pendente', 'FIXA', '2025-08-29 20:50:40', 'aecd6d58ff554d8f14efmexb4o7a33km'),
(142, 10252, '(62) 99948-4069', 1.00, '951d6bd15f763bdbbe5d4db60d996b76', 'pendente', 'FIXA', '2025-08-30 14:38:44', '4010de69b48085a49dd4meyda7wj3s5m'),
(143, 10252, '(62) 99948-4069', 30.00, 'd5b3dbdcd3eadeced18688269ca6e676', 'pendente', 'FIXA', '2025-08-30 14:50:27', 'fc3e1c772e4f4e5b6f1emeydpab93agz'),
(145, 10252, '(62) 99948-4069', 1.00, '16209562f6a77e8065f71d398a24e0eb', 'pendente', 'FIXA', '2025-08-30 15:14:30', '071423e3e3f11dffdfc4meyek7ex2cb8'),
(146, 10252, '(62) 99948-4069', 1.00, '3ba17ff45b2c654e7daba74dbec8e4fa', 'pendente', 'FIXA', '2025-08-30 15:15:10', '059d22bd1baf33928c4emeyel2lp1huc'),
(148, 10252, '(62) 99948-4069', 1.00, '9209f2cdde2066ed193fa13d2ca0253f', 'pendente', 'FIXA', '2025-08-30 15:40:13', '7f6acb147b477d57d728meyfhaij5jtc'),
(149, 10252, '(62) 99948-4069', 1.00, '22efbe4ab19701ff76992040a6af9bde', 'pendente', 'FIXA', '2025-08-30 15:50:39', '7f180be694e0bcff4791meyfupb82x32'),
(150, 10261, '(62) 99848-2393', 3.00, 'b07fc7d82b9975f7a7ed11178eaf19ee', 'pendente', 'FIXA', '2025-08-30 19:32:49', '746e1aae17c33019775dmeynseq821bl'),
(151, 10262, '(11) 93758-9972', 1.00, 'ca6f55f82089ddd83e1f13bb893d6b75', 'pendente', 'FIXA', '2025-08-30 20:22:39', '7b81fb2100f894f881a9meypkhlb26l1'),
(152, 10252, '(62) 99948-4069', 1.00, 'ba95bbb39b826a038c2cad62cfed255e', 'pendente', 'FIXA', '2025-08-31 00:36:02', 'f8e77dd4eb27366c9e60meyymc812duu'),
(153, 10252, '(62) 99948-4069', 1.00, '6722a11d7f2cabb3849f364c0495583c', 'pendente', 'FIXA', '2025-08-31 01:24:08', '686294cc2f71111f97a6mez0c7h43ue7'),
(154, 10252, '(62) 99948-4069', 1.00, 'b0ab13edb1643e0a78f892442c5bc098', 'aprovado', 'FIXA', '2025-08-31 01:50:39', '10252'),
(155, 10252, '(62) 99948-4069', 1.00, 'c1cacfb8485977b47422af77ea45bd18', 'pendente', 'FIXA', '2025-08-31 02:06:25', '8817b430e84769bb19e0mez1uknv1wxr'),
(156, 10252, '(62) 99948-4069', 50.00, '02ca6a361935122cc6e72b9a304e5d9a', 'aprovado', 'FIXA', '2025-08-31 02:23:48', '10252');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `senha` varchar(255) DEFAULT NULL,
  `saldo` decimal(10,2) DEFAULT 0.00,
  `percentual_ganho` decimal(5,2) DEFAULT NULL,
  `comissao` decimal(10,2) DEFAULT 0.00,
  `indicado_por` int(11) DEFAULT NULL,
  `codigo_convite` varchar(20) DEFAULT NULL,
  `saldo_comissao` decimal(10,2) DEFAULT 0.00,
  `telefone` varchar(20) DEFAULT NULL,
  `rollover_ativo` tinyint(1) DEFAULT 0,
  `rollover_valor` decimal(10,2) DEFAULT 0.00,
  `rollover_atingido` decimal(10,2) DEFAULT 0.00,
  `data_cadastro` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `senha`, `saldo`, `percentual_ganho`, `comissao`, `indicado_por`, `codigo_convite`, `saldo_comissao`, `telefone`, `rollover_ativo`, `rollover_valor`, `rollover_atingido`, `data_cadastro`) VALUES
(10252, 'lucas gabriel batista da silva', 'leopardovida@gmail.com', '$2y$10$tJHlNNewKcwflJsplt9OTOzxRCS7AinnL7stZpylFNqzI7Q29uT66', 102.00, 100.00, 0.00, NULL, '37C14B07', 0.00, '(62) 99948-4069', 0, 0.00, 0.00, '2025-08-29 20:44:10'),
(10253, 'lucas peniche', 'asgteampf@gmail.com', '$2y$10$4MCpHy08RksauMY8dAVc6ewS9FbZ/ZpTVNo6iCRBlY9fwJZRHylh6', 200.00, 50.00, 0.00, NULL, 'D92A1E9E', 0.00, '(27) 99719-9316', 0, 0.00, 0.00, '2025-08-29 21:06:31'),
(10254, 'Juca Pururuca', 'jota6796@gmail.com', '$2y$10$nM89MWdTJWTqXYNoj9bIIethy/yrRLuy7hc2LUcMs4WpwIpD7ZRdu', 193.00, 50.00, 0.00, NULL, 'DA88959B', 0.00, '(31) 98877-6655', 0, 0.00, 0.00, '2025-08-29 21:31:51'),
(10255, 'Pedro henrique', 'pedro.pedrinho.ph202@gmail.com', '$2y$10$iI5zAqVaIsidgxO.DcovIuljiDql9gvcZm7ZGrl6CBPo51o.ji0UC', 40.00, 100.00, 0.00, NULL, '53279EA7', 0.00, '(62) 99316-6552', 0, 0.00, 0.00, '2025-08-29 21:36:54'),
(10256, 'Lucas Rodrigues serpa', 'serpakmwfoxx@gmail.com', '$2y$10$v.4f3A65uSJi4JFuXWPO/ezUfEnJRkA/mwCLJhXRLLFGJjIzR1.5G', 4996.00, NULL, 0.00, NULL, '765D2159', 0.00, '(51) 99863-8721', 0, 0.00, 0.00, '2025-08-29 22:51:03'),
(10257, 'Fabricio morais', 'fabriciomorais017@gmail.com', '$2y$10$uac7Kd1ZZiNXKR94iIc0DOPs5NgnqX0RtdYEKRBNISOgzwE7CXEiO', 200.00, 70.00, 0.00, NULL, '02352503', 0.00, '(15) 99638-2759', 0, 0.00, 0.00, '2025-08-30 13:11:32'),
(10261, 'Adriano reis dos Santos', 'adri2025ano@gmail.com', '$2y$10$xh89nlXGhdASlEVrAVxctuHPeq8ysAMZxxv.T/SXvpZL8NhcZTEUi', 0.00, NULL, 0.00, NULL, 'E8A891FC', 0.00, '(62) 99848-2393', 0, 0.00, 0.00, '2025-08-30 18:59:47'),
(10262, 'DREAM TEAM', 'woshintongouveia@gmail.com', '$2y$10$W38wEtzlx.y0Opx/8uLY8OZrgEPAzMw0f.fzw9PGXNJkv4QqmkgjW', 0.00, NULL, 0.00, NULL, '447E6F39', 0.00, '(11) 93758-9972', 0, 0.00, 0.00, '2025-08-30 20:22:35');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `apostas`
--
ALTER TABLE `apostas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `comissoes`
--
ALTER TABLE `comissoes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `configuracoes`
--
ALTER TABLE `configuracoes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `gateways`
--
ALTER TABLE `gateways`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `historico_jogos`
--
ALTER TABLE `historico_jogos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `raspadinhas`
--
ALTER TABLE `raspadinhas`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `raspadinhas_config`
--
ALTER TABLE `raspadinhas_config`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `rollover`
--
ALTER TABLE `rollover`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `roteamento_contador`
--
ALTER TABLE `roteamento_contador`
  ADD PRIMARY KEY (`chave`);

--
-- Índices de tabela `saques`
--
ALTER TABLE `saques`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `transacoes_pix`
--
ALTER TABLE `transacoes_pix`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10253;

--
-- AUTO_INCREMENT de tabela `apostas`
--
ALTER TABLE `apostas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `comissoes`
--
ALTER TABLE `comissoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `configuracoes`
--
ALTER TABLE `configuracoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `gateways`
--
ALTER TABLE `gateways`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `historico_jogos`
--
ALTER TABLE `historico_jogos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3956;

--
-- AUTO_INCREMENT de tabela `raspadinhas`
--
ALTER TABLE `raspadinhas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de tabela `raspadinhas_config`
--
ALTER TABLE `raspadinhas_config`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `rollover`
--
ALTER TABLE `rollover`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT de tabela `saques`
--
ALTER TABLE `saques`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT de tabela `transacoes_pix`
--
ALTER TABLE `transacoes_pix`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=157;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10263;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `apostas`
--
ALTER TABLE `apostas`
  ADD CONSTRAINT `apostas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
