-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 01-Abr-2026 às 03:07
-- Versão do servidor: 10.4.32-MariaDB
-- versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `locadoradefilmes`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `cliente`
--

CREATE TABLE `cliente` (
  `cpf` bigint(11) NOT NULL,
  `nome` varchar(45) DEFAULT NULL,
  `quantidadeDeFilmes` int(11) DEFAULT NULL,
  `generoFavorito` varchar(45) DEFAULT NULL,
  `dataDeNascimento` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `cliente`
--

INSERT INTO `cliente` (`cpf`, `nome`, `quantidadeDeFilmes`, `generoFavorito`, `dataDeNascimento`) VALUES
(11952589924, 'Pedro', 19, 'ação', '0000-00-00');

-- --------------------------------------------------------

--
-- Estrutura da tabela `dono`
--

CREATE TABLE `dono` (
  `cpf` bigint(11) NOT NULL,
  `faturamento` int(11) DEFAULT NULL,
  `porteEmpresarial` varchar(45) DEFAULT NULL,
  `nome` varchar(45) DEFAULT NULL,
  `dataDeNascimento` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `dono`
--

INSERT INTO `dono` (`cpf`, `faturamento`, `porteEmpresarial`, `nome`, `dataDeNascimento`) VALUES
(1998459011, 100000, 'EPP', 'Claudio', '1978-09-12');

-- --------------------------------------------------------

--
-- Estrutura da tabela `estrutura`
--

CREATE TABLE `estrutura` (
  `cnpj` int(11) NOT NULL,
  `altura` double DEFAULT NULL,
  `area` double DEFAULT NULL,
  `diametro` double DEFAULT NULL,
  `endereco` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `estrutura`
--

INSERT INTO `estrutura` (`cnpj`, `altura`, `area`, `diametro`, `endereco`) VALUES
(1234590198, 80, 90, 70, 'Rua pedro bolinha, 783'),
(2147483647, 80, 90, 70, 'Rua pedro bolinha, 783');

-- --------------------------------------------------------

--
-- Estrutura da tabela `filme`
--

CREATE TABLE `filme` (
  `cod` int(11) NOT NULL,
  `nome` varchar(45) DEFAULT NULL,
  `dataDeLancamento` date DEFAULT NULL,
  `duracao` time DEFAULT NULL,
  `genero` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `filme`
--

INSERT INTO `filme` (`cod`, `nome`, `dataDeLancamento`, `duracao`, `genero`) VALUES
(1, 'Scooby Doo', '0000-00-00', '01:02:03', 'suspense'),
(12, 'Scooby Doo', '1998-08-04', '01:03:02', 'suspense');

-- --------------------------------------------------------

--
-- Estrutura da tabela `fornecedor`
--

CREATE TABLE `fornecedor` (
  `lote` int(11) NOT NULL,
  `nome` varchar(45) DEFAULT NULL,
  `dataDeEntrada` date DEFAULT NULL,
  `endereco` tinytext DEFAULT NULL,
  `cargaHoraria` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `fornecedor`
--

INSERT INTO `fornecedor` (`lote`, `nome`, `dataDeEntrada`, `endereco`, `cargaHoraria`) VALUES
(101, 'João Silva', '0000-00-00', 'Rua das Flores, 123', '00:00:40'),
(102, 'Maria Oliveira', '0000-00-00', 'Av. Brasil, 456', '00:00:35'),
(103, 'Carlos Souza', '0000-00-00', 'Rua América, 78', '00:00:44'),
(104, 'Ana Pereira', '0000-00-00', 'Av. Paulista, 321', '00:00:40'),
(105, 'Rafael Costa', '0000-00-00', 'Rua Japão, 99', '00:00:36'),
(106, 'Juliana Lima', '0000-00-00', 'Rua Itália, 22', '00:00:40'),
(107, 'Paulo Fernandes', '0000-00-00', 'Av. Liberdade, 88', '00:00:38'),
(108, 'Carla Mendes', '0000-00-00', 'Rua Alemanha, 12', '00:00:42'),
(109, 'Ricardo Alves', '0000-00-00', 'Av. Espanha, 77', '00:00:40'),
(110, 'Fernanda Rocha', '0000-00-00', 'Rua França, 55', '00:00:36'),
(112, 'Ricardo Alves', '0000-00-00', 'Av. Espanha, 77', '00:00:40'),
(114, 'Fernanda Rocha', '0000-00-00', 'Rua França, 55', '00:00:36'),
(115, 'Rafael Costa', '0000-00-00', 'Rua Japão, 99', '00:00:36'),
(121, 'Carla Mendes', '0000-00-00', 'Rua Alemanha, 12', '00:00:42'),
(122, 'Maria Oliveira', '0000-00-00', 'Av. Brasil, 456', '00:00:35'),
(124, 'Fernanda Rocha', '0000-00-00', 'Rua França, 55', '00:00:36'),
(142, 'Maria Oliveira', '0000-00-00', 'Av. Brasil, 456', '00:00:35'),
(145, 'Rafael Costa', '0000-00-00', 'Rua Japão, 99', '00:00:36'),
(148, 'Carla Mendes', '0000-00-00', 'Rua Alemanha, 12', '00:00:42'),
(163, 'Carlos Souza', '0000-00-00', 'Rua América, 78', '00:00:44'),
(166, 'Juliana Lima', '0000-00-00', 'Rua Itália, 22', '00:00:40'),
(172, 'Ricardo Alves', '0000-00-00', 'Av. Espanha, 77', '00:00:40'),
(173, 'Carlos Souza', '0000-00-00', 'Rua América, 78', '00:00:44'),
(176, 'Paulo Fernandes', '0000-00-00', 'Av. Liberdade, 88', '00:00:38'),
(184, 'Ana Pereira', '0000-00-00', 'Av. Paulista, 321', '00:00:40'),
(186, 'Juliana Lima', '0000-00-00', 'Rua Itália, 22', '00:00:40'),
(194, 'Ana Pereira', '0000-00-00', 'Av. Paulista, 321', '00:00:40'),
(197, 'Paulo Fernandes', '0000-00-00', 'Av. Liberdade, 88', '00:00:38'),
(201, 'Jão Silva', '0000-00-00', 'Rua das Flores, 123', '00:00:40'),
(209, 'Jão Silva', '0000-00-00', 'Rua das Flores, 123', '00:00:40'),
(230, 'Pedro Filmes', '2026-03-02', 'Rua 10/02, 731', '06:02:03');

-- --------------------------------------------------------

--
-- Estrutura da tabela `fornecimento`
--

CREATE TABLE `fornecimento` (
  `id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `fornecimento`
--

INSERT INTO `fornecimento` (`id`) VALUES
(12),
(43),
(45),
(67),
(123),
(678),
(1231),
(11231),
(12314),
(123134),
(1291204013),
(2147483647);

-- --------------------------------------------------------

--
-- Estrutura da tabela `funcionario`
--

CREATE TABLE `funcionario` (
  `matricula` int(11) NOT NULL,
  `dataDeNascimento` date DEFAULT NULL,
  `nome` varchar(45) DEFAULT NULL,
  `cargo` varchar(45) DEFAULT NULL,
  `endereco` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `funcionario`
--

INSERT INTO `funcionario` (`matricula`, `dataDeNascimento`, `nome`, `cargo`, `endereco`) VALUES
(1023958112, '1998-03-04', 'Valdemir Mozzer', 'caixa', 'Avenida Indio, 192'),
(2147483647, '1998-03-04', 'Valdemir Mozzer', 'caixa', 'Avenida Indio, 192');

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`cpf`);

--
-- Índices para tabela `dono`
--
ALTER TABLE `dono`
  ADD PRIMARY KEY (`cpf`);

--
-- Índices para tabela `estrutura`
--
ALTER TABLE `estrutura`
  ADD PRIMARY KEY (`cnpj`);

--
-- Índices para tabela `filme`
--
ALTER TABLE `filme`
  ADD PRIMARY KEY (`cod`);

--
-- Índices para tabela `fornecedor`
--
ALTER TABLE `fornecedor`
  ADD PRIMARY KEY (`lote`);

--
-- Índices para tabela `fornecimento`
--
ALTER TABLE `fornecimento`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `funcionario`
--
ALTER TABLE `funcionario`
  ADD PRIMARY KEY (`matricula`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
