-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 08/12/2026 às 07:15
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `orbita_simples`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `categorias`
--

CREATE TABLE `categorias` (
  `id` int(10) UNSIGNED NOT NULL,
  `nome` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `categorias`
--

INSERT INTO `categorias` (`id`, `nome`) VALUES
(1, 'Cnidários'),
(3, 'Mamíferos marinhos'),
(2, 'Moluscos'),
(6, 'Peixes'),
(5, 'Peixes cartilaginosos'),
(4, 'Répteis marinhos');

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_pedido`
--

CREATE TABLE `itens_pedido` (
  `id` int(10) UNSIGNED NOT NULL,
  `pedido_id` int(10) UNSIGNED NOT NULL,
  `produto_id` int(10) UNSIGNED NOT NULL,
  `nome` varchar(100) NOT NULL,
  `preco_centavos` int(10) UNSIGNED NOT NULL,
  `quantidade` smallint(5) UNSIGNED NOT NULL
) ;

--
-- Despejando dados para a tabela `itens_pedido`
--

INSERT INTO `itens_pedido` (`id`, `pedido_id`, `produto_id`, `nome`, `preco_centavos`, `quantidade`) VALUES
(1, 1, 1, 'Jelly', 7990, 1),
(2, 2, 1, 'Jelly', 7990, 1),
(3, 3, 1, 'Lumine', 7990, 1),
(4, 3, 2, 'Octo', 8990, 1),
(5, 3, 3, 'Willy', 9990, 1),
(6, 3, 4, 'Coco-Jambo', 8490, 1),
(7, 3, 5, 'Disco', 7490, 1),
(8, 3, 6, 'Nemo', 5990, 1),
(9, 3, 7, 'Yo-Chan', 6990, 1),
(10, 3, 8, 'Mako', 9490, 1),
(11, 3, 9, 'Coral', 6490, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedidos`
--

CREATE TABLE `pedidos` (
  `id` int(10) UNSIGNED NOT NULL,
  `codigo` char(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `total_centavos` bigint(20) UNSIGNED NOT NULL,
  `status` enum('pendente','recusado','pago') NOT NULL DEFAULT 'pendente',
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `pedidos`
--

INSERT INTO `pedidos` (`id`, `codigo`, `nome`, `email`, `total_centavos`, `status`, `criado_em`) VALUES
(1, '26af290287db4b4b1e83959d8443ab85', 'luiza thier', 'lu.thier02@gmail.com', 7990, 'pago', '2026-12-07 17:44:28'),
(2, '1dcc0dd28e61e9f5d134e2abe47dee04', 'luiza thier', 'lu.thier02@gmail.com', 7990, 'pago', '2026-12-07 17:46:43'),
(3, '45a3bb0b931cbeebb2b1d422e288bbdc', 'mariana thier de andrades', 'mariana@gmail.cu', 71910, 'pago', '2026-12-08 05:31:19');

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id` int(10) UNSIGNED NOT NULL,
  `nome` varchar(100) NOT NULL,
  `categoria_id` int(10) UNSIGNED NOT NULL,
  `preco_centavos` int(10) UNSIGNED NOT NULL,
  `estoque` int(10) UNSIGNED NOT NULL,
  `descricao` text NOT NULL,
  `desenho` varchar(30) NOT NULL,
  `cor` char(7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `produtos`
--

INSERT INTO `produtos` (`id`, `nome`, `categoria_id`, `preco_centavos`, `estoque`, `descricao`, `desenho`, `cor`) VALUES
(1, 'Lumine', 1, 7990, 9, 'Pelúcia de água-viva, macia e cheia de personalidade. Uma companhia delicada inspirada nos cnidários.', '', '#BBA9EA'),
(2, 'Octo', 2, 8990, 7, 'Pelúcia de polvo com inspiração nos moluscos. Um abraço de oito tentáculos para a sua coleção.', '', '#F5A5C8'),
(3, 'Willy', 3, 9990, 14, 'Pelúcia de baleia para quem ama os gigantes gentis do oceano.', '', '#58C5D8'),
(4, 'Coco-Jambo', 4, 8490, 8, 'Pelúcia de tartaruga-marinha inspirada nos répteis que atravessam os oceanos.', '', '#A5E4D7'),
(5, 'Disco', 5, 7490, 9, 'Pelúcia de arraia com formato suave, inspirada nos peixes cartilaginosos.', '', '#BBA9EA'),
(6, 'Nemo', 6, 5990, 19, 'Pelúcia de peixe-palhaço, pequena e colorida, inspirada nos recifes de coral.', '', '#FFE18B'),
(7, 'Yo-Chan', 3, 6990, 13, 'Pelúcia de foca, perfeita para deixar qualquer cantinho mais aconchegante.', '', '#A5E4D7'),
(8, 'Mako', 5, 9490, 4, 'Pelúcia de tubarão-martelo para fãs dos animais mais curiosos do mar.', '', '#58C5D8'),
(9, 'Coral', 6, 6490, 17, 'Pelúcia de cavalo-marinho, um pequeno destaque para sua coleção oceânica.', '', '#FFE18B'),
(10, 'Luly', 2, 8990, 0, 'Pelúcia de lula inspirada nos moluscos. Item temporariamente sem estoque.', '', '#F5A5C8');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Índices de tabela `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `produto_unico_no_pedido` (`pedido_id`,`produto_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `itens_pedido`
--
ALTER TABLE `itens_pedido`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD CONSTRAINT `itens_pedido_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`),
  ADD CONSTRAINT `itens_pedido_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `produtos`
--
ALTER TABLE `produtos`
  ADD CONSTRAINT `produtos_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
