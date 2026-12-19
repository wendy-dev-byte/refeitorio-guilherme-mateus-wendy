-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 19, 2026 at 03:47 AM
-- Server version: 10.11.20-MariaDB
-- PHP Version: 8.6.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `refeitorio_ifs`
--

-- --------------------------------------------------------

--
-- Table structure for table `alimento`
--

CREATE TABLE `alimento` (
  `id_alimento` int(11) NOT NULL,
  `nome` varchar(60) NOT NULL,
  `categoria` enum('PRATO_PRINCIPAL','ACOMPANHAMENTO','SALADA','SOBREMESA','BEBIDA') NOT NULL,
  `contem_gluten` tinyint(1) NOT NULL DEFAULT 0,
  `contem_lactose` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `alimento`
--

INSERT INTO `alimento` (`id_alimento`, `nome`, `categoria`, `contem_gluten`, `contem_lactose`) VALUES
(1, 'Frango assado', 'PRATO_PRINCIPAL', 0, 0),
(2, 'Carne de sol acebolada', 'PRATO_PRINCIPAL', 0, 0),
(3, 'Peixe ao molho', 'PRATO_PRINCIPAL', 0, 1),
(4, 'Arroz branco', 'ACOMPANHAMENTO', 0, 0),
(5, 'Feijão carioca', 'ACOMPANHAMENTO', 0, 0),
(6, 'Macarrão', 'ACOMPANHAMENTO', 1, 0),
(7, 'Cuscuz de milho', 'ACOMPANHAMENTO', 0, 0),
(8, 'Salada de alface e tomate', 'SALADA', 0, 0),
(9, 'Vinagrete', 'SALADA', 0, 0),
(10, 'Banana', 'SOBREMESA', 0, 0),
(11, 'Doce de leite', 'SOBREMESA', 0, 1),
(12, 'Suco de caju', 'BEBIDA', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `aluno`
--

CREATE TABLE `aluno` (
  `matricula` char(12) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `turno` enum('MATUTINO','VESPERTINO','NOTURNO') NOT NULL,
  `id_curso` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `aluno`
--

INSERT INTO `aluno` (`matricula`, `nome`, `email`, `turno`, `id_curso`) VALUES
('2026101001', 'Ana Beatriz Santos', 'ana.santos@academico.ifs.edu.br', 'MATUTINO', 1),
('2026101002', 'Bruno Costa Lima', 'bruno.lima@academico.ifs.edu.br', 'MATUTINO', 1),
('2026101003', 'Carla Menezes', 'carla.menezes@academico.ifs.edu.br', 'VESPERTINO', 3),
('2026101006', 'Felipe Oliveira', 'felipe.o@academico.ifs.edu.br', 'VESPERTINO', 3),
('2026201004', 'Diego Araújo', 'diego.araujo@academico.ifs.edu.br', 'NOTURNO', 2),
('2026201005', 'Eduarda Nascimento', 'eduarda.n@academico.ifs.edu.br', 'NOTURNO', 2);

-- --------------------------------------------------------

--
-- Table structure for table `cardapio`
--

CREATE TABLE `cardapio` (
  `id_cardapio` int(11) NOT NULL,
  `data_refeicao` date NOT NULL,
  `tipo` enum('ALMOCO','JANTAR') NOT NULL,
  `vagas_total` int(11) NOT NULL,
  `vagas_disponiveis` int(11) NOT NULL,
  `observacao` varchar(200) DEFAULT NULL
) ;

--
-- Dumping data for table `cardapio`
--

INSERT INTO `cardapio` (`id_cardapio`, `data_refeicao`, `tipo`, `vagas_total`, `vagas_disponiveis`, `observacao`) VALUES
(1, '2026-12-18', 'ALMOCO', 300, 298, NULL),
(2, '2026-12-18', 'JANTAR', 3, 0, NULL),
(3, '2026-12-19', 'ALMOCO', 300, 299, NULL),
(4, '2026-12-19', 'JANTAR', 120, 120, NULL),
(5, '2026-12-20', 'ALMOCO', 300, 300, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cardapio_alimento`
--

CREATE TABLE `cardapio_alimento` (
  `id_cardapio` int(11) NOT NULL,
  `id_alimento` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cardapio_alimento`
--

INSERT INTO `cardapio_alimento` (`id_cardapio`, `id_alimento`) VALUES
(1, 1),
(1, 4),
(1, 5),
(1, 8),
(1, 10),
(1, 12),
(2, 2),
(2, 7),
(2, 9),
(2, 12),
(3, 3),
(3, 4),
(3, 5),
(3, 8),
(3, 11),
(4, 1),
(4, 6),
(4, 9),
(4, 12),
(5, 2),
(5, 4),
(5, 5),
(5, 8),
(5, 10);

-- --------------------------------------------------------

--
-- Table structure for table `cartao_refeitorio`
--

CREATE TABLE `cartao_refeitorio` (
  `id_cartao` int(11) NOT NULL,
  `matricula` char(12) NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `emitido_em` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cartao_refeitorio`
--

INSERT INTO `cartao_refeitorio` (`id_cartao`, `matricula`, `codigo`, `emitido_em`) VALUES
(1, '2026101001', 'TB-0001', '2026-02-10'),
(2, '2026101002', 'TB-0002', '2026-02-10'),
(3, '2026101003', 'TB-0003', '2026-02-11'),
(4, '2026201004', 'TB-0004', '2026-02-12'),
(5, '2026201005', 'TB-0005', '2026-02-12');

-- --------------------------------------------------------

--
-- Table structure for table `curso`
--

CREATE TABLE `curso` (
  `id_curso` int(11) NOT NULL,
  `nome` varchar(80) NOT NULL,
  `modalidade` enum('INTEGRADO','SUBSEQUENTE','SUPERIOR') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `curso`
--

INSERT INTO `curso` (`id_curso`, `nome`, `modalidade`) VALUES
(1, 'Técnico Integrado em Desenvolvimento de Sistemas', 'INTEGRADO'),
(2, 'Técnico Subsequente em Informática', 'SUBSEQUENTE'),
(3, 'Técnico Integrado em Agroindústria', 'INTEGRADO');

-- --------------------------------------------------------

--
-- Table structure for table `reserva`
--

CREATE TABLE `reserva` (
  `id_reserva` int(11) NOT NULL,
  `matricula` char(12) NOT NULL,
  `id_cardapio` int(11) NOT NULL,
  `status` enum('RESERVADA','CONSUMIDA','CANCELADA') NOT NULL DEFAULT 'RESERVADA',
  `criada_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reserva`
--

INSERT INTO `reserva` (`id_reserva`, `matricula`, `id_cardapio`, `status`, `criada_em`) VALUES
(1, '2026101001', 1, 'CONSUMIDA', '2026-12-18 00:08:55'),
(2, '2026101002', 1, 'RESERVADA', '2026-12-18 00:08:55'),
(3, '2026101003', 1, 'CANCELADA', '2026-12-18 00:08:55'),
(4, '2026201004', 2, 'RESERVADA', '2026-12-18 00:08:55'),
(5, '2026201005', 2, 'RESERVADA', '2026-12-18 00:08:55'),
(6, '2026101006', 2, 'RESERVADA', '2026-12-18 23:33:16'),
(7, '2026101006', 3, 'RESERVADA', '2026-12-18 23:34:46');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `alimento`
--
ALTER TABLE `alimento`
  ADD PRIMARY KEY (`id_alimento`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Indexes for table `aluno`
--
ALTER TABLE `aluno`
  ADD PRIMARY KEY (`matricula`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_aluno_curso` (`id_curso`);

--
-- Indexes for table `cardapio`
--
ALTER TABLE `cardapio`
  ADD PRIMARY KEY (`id_cardapio`),
  ADD UNIQUE KEY `uq_cardapio_dia` (`data_refeicao`,`tipo`);

--
-- Indexes for table `cardapio_alimento`
--
ALTER TABLE `cardapio_alimento`
  ADD PRIMARY KEY (`id_cardapio`,`id_alimento`),
  ADD KEY `fk_ca_alimento` (`id_alimento`);

--
-- Indexes for table `cartao_refeitorio`
--
ALTER TABLE `cartao_refeitorio`
  ADD PRIMARY KEY (`id_cartao`),
  ADD UNIQUE KEY `matricula` (`matricula`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Indexes for table `curso`
--
ALTER TABLE `curso`
  ADD PRIMARY KEY (`id_curso`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Indexes for table `reserva`
--
ALTER TABLE `reserva`
  ADD PRIMARY KEY (`id_reserva`),
  ADD UNIQUE KEY `uq_reserva` (`matricula`,`id_cardapio`),
  ADD KEY `fk_reserva_cardapio` (`id_cardapio`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `alimento`
--
ALTER TABLE `alimento`
  MODIFY `id_alimento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `cardapio`
--
ALTER TABLE `cardapio`
  MODIFY `id_cardapio` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cartao_refeitorio`
--
ALTER TABLE `cartao_refeitorio`
  MODIFY `id_cartao` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `curso`
--
ALTER TABLE `curso`
  MODIFY `id_curso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `reserva`
--
ALTER TABLE `reserva`
  MODIFY `id_reserva` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `aluno`
--
ALTER TABLE `aluno`
  ADD CONSTRAINT `fk_aluno_curso` FOREIGN KEY (`id_curso`) REFERENCES `curso` (`id_curso`) ON UPDATE CASCADE;

--
-- Constraints for table `cardapio_alimento`
--
ALTER TABLE `cardapio_alimento`
  ADD CONSTRAINT `fk_ca_alimento` FOREIGN KEY (`id_alimento`) REFERENCES `alimento` (`id_alimento`),
  ADD CONSTRAINT `fk_ca_cardapio` FOREIGN KEY (`id_cardapio`) REFERENCES `cardapio` (`id_cardapio`) ON DELETE CASCADE;

--
-- Constraints for table `cartao_refeitorio`
--
ALTER TABLE `cartao_refeitorio`
  ADD CONSTRAINT `fk_cartao_aluno` FOREIGN KEY (`matricula`) REFERENCES `aluno` (`matricula`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `reserva`
--
ALTER TABLE `reserva`
  ADD CONSTRAINT `fk_reserva_aluno` FOREIGN KEY (`matricula`) REFERENCES `aluno` (`matricula`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reserva_cardapio` FOREIGN KEY (`id_cardapio`) REFERENCES `cardapio` (`id_cardapio`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
