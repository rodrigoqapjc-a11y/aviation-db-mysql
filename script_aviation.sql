-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema aviation_db
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema aviation_db
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `aviation_db` DEFAULT CHARACTER SET utf8 ;
USE `aviation_db` ;

-- -----------------------------------------------------
-- Table `aviation_db`.`CIDADES`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`CIDADES` (
  `id_cidade` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  `estado` VARCHAR(2) NOT NULL,
  `pais` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_cidade`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `aviation_db`.`AEROPORTOS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`AEROPORTOS` (
  `id_aeroporto` INT NOT NULL AUTO_INCREMENT,
  `codigo_iata` VARCHAR(3) NOT NULL,
  `nome` VARCHAR(100) NOT NULL,
  `endereco` VARCHAR(100) NOT NULL,
  `fuso_horario` VARCHAR(10) NOT NULL,
  `id_cidade` INT NOT NULL,
  PRIMARY KEY (`id_aeroporto`),
  INDEX `fk_aeroportos_1_idx` (`id_cidade` ASC) VISIBLE,
  CONSTRAINT `fk_aeroportos_1`
    FOREIGN KEY (`id_cidade`)
    REFERENCES `aviation_db`.`CIDADES` (`id_cidade`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `aviation_db`.`AERONAVES`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`AERONAVES` (
  `id_aeronave` INT NOT NULL AUTO_INCREMENT,
  `modelo` VARCHAR(60) NOT NULL,
  `fabricante` VARCHAR(60) NOT NULL,
  `capacidade_total` INT NOT NULL,
  `registro` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_aeronave`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `aviation_db`.`PASSAGEIROS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`PASSAGEIROS` (
  `id_passageiro` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  `cpf` VARCHAR(11) NOT NULL,
  `passaporte` VARCHAR(20) NOT NULL,
  `email` VARCHAR(60) NOT NULL,
  `telefone` VARCHAR(20) NOT NULL,
  `data_nascimento` DATE NOT NULL,
  PRIMARY KEY (`id_passageiro`))
ENGINE = InnoDB
COMMENT = '	';


-- -----------------------------------------------------
-- Table `aviation_db`.`FUNCIONARIOS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`FUNCIONARIOS` (
  `id_funcionario` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  `cargo` VARCHAR(45) NOT NULL,
  `base_operacional` VARCHAR(45) NOT NULL,
  `cpf` VARCHAR(11) NOT NULL,
  `data_admissao` DATE NOT NULL,
  PRIMARY KEY (`id_funcionario`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `aviation_db`.`COMPANHIAS_AEREAS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`COMPANHIAS_AEREAS` (
  `id_companhia` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  `codigo_iata` VARCHAR(2) NOT NULL,
  `cnpj` VARCHAR(18) NOT NULL,
  `telefone` VARCHAR(20) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `site` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_companhia`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `aviation_db`.`MANUTENCAO`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`MANUTENCAO` (
  `id_manutencao` INT NOT NULL AUTO_INCREMENT,
  `id_aeronave` INT NOT NULL,
  `data_inicio` DATE NOT NULL,
  `data_fim` DATE NOT NULL,
  `tipo_manutencao` VARCHAR(100) NOT NULL,
  `descricao` VARCHAR(100) NOT NULL,
  `custo` DECIMAL(10,2) NOT NULL,
  `proxima_manutencaol` DATE NOT NULL,
  PRIMARY KEY (`id_manutencao`),
  INDEX `fk_manutencao_1_idx` (`id_aeronave` ASC) VISIBLE,
  CONSTRAINT `fk_manutencao_1`
    FOREIGN KEY (`id_aeronave`)
    REFERENCES `aviation_db`.`AERONAVES` (`id_aeronave`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `aviation_db`.`PILOTOS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`PILOTOS` (
  `id_piloto` INT NOT NULL AUTO_INCREMENT,
  `id_funcionario` INT NOT NULL,
  `numero_licenca` VARCHAR(20) NOT NULL,
  `data_validade_licenca` DATE NOT NULL,
  `horas_voo` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_piloto`),
  INDEX `fk_pilotos_1_idx` (`id_funcionario` ASC) VISIBLE,
  CONSTRAINT `fk_pilotos_1`
    FOREIGN KEY (`id_funcionario`)
    REFERENCES `aviation_db`.`FUNCIONARIOS` (`id_funcionario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `aviation_db`.`VOOS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`VOOS` (
  `id_voo` INT NOT NULL AUTO_INCREMENT,
  `id_aeronave` INT NOT NULL,
  `id_piloto` INT NOT NULL,
  `id_aeroporto_origem` INT NOT NULL,
  `id_aeroporto_destino` INT NOT NULL,
  `numero_voo` VARCHAR(10) NOT NULL,
  `data_saida` DATETIME NOT NULL,
  `data_chegada_estimada` DATETIME NOT NULL,
  `data_chegada_real` DATETIME NOT NULL,
  `status` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`id_voo`),
  INDEX `fk_voos_1_idx` (`id_aeronave` ASC) VISIBLE,
  INDEX `fk_voos_2_idx` (`id_aeroporto_origem` ASC) VISIBLE,
  INDEX `fk_voos_3_idx` (`id_aeroporto_destino` ASC) VISIBLE,
  INDEX `fk_voos_4_idx` (`id_piloto` ASC) VISIBLE,
  CONSTRAINT `fk_voos_1`
    FOREIGN KEY (`id_aeronave`)
    REFERENCES `aviation_db`.`AERONAVES` (`id_aeronave`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_voos_2`
    FOREIGN KEY (`id_aeroporto_origem`)
    REFERENCES `aviation_db`.`AEROPORTOS` (`id_aeroporto`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_voos_3`
    FOREIGN KEY (`id_aeroporto_destino`)
    REFERENCES `aviation_db`.`AEROPORTOS` (`id_aeroporto`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_voos_4`
    FOREIGN KEY (`id_piloto`)
    REFERENCES `aviation_db`.`PILOTOS` (`id_piloto`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `aviation_db`.`COMISSARIOS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`COMISSARIOS` (
  `id_comissario` INT NOT NULL AUTO_INCREMENT,
  `id_funcionario` INT NOT NULL,
  `numero_registro` VARCHAR(20) NOT NULL,
  `data_validade` DATE NOT NULL,
  PRIMARY KEY (`id_comissario`),
  INDEX `fk_comissarios_1_idx` (`id_funcionario` ASC) VISIBLE,
  CONSTRAINT `fk_comissarios_1`
    FOREIGN KEY (`id_funcionario`)
    REFERENCES `aviation_db`.`FUNCIONARIOS` (`id_funcionario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `aviation_db`.`ASSENTOS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`ASSENTOS` (
  `id_assento` INT NOT NULL AUTO_INCREMENT,
  `id_aeronave` INT NOT NULL,
  `numero_assento` VARCHAR(5) NOT NULL,
  `localizacao` VARCHAR(20) NOT NULL,
  `status` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`id_assento`),
  INDEX `fk_assentos_1_idx` (`id_aeronave` ASC) VISIBLE,
  CONSTRAINT `fk_assentos_1`
    FOREIGN KEY (`id_aeronave`)
    REFERENCES `aviation_db`.`AERONAVES` (`id_aeronave`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `aviation_db`.`RESERVAS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`RESERVAS` (
  `id_reserva` INT NOT NULL AUTO_INCREMENT,
  `id_passageiro` INT NOT NULL,
  `id_voo` INT NOT NULL,
  `data_reserva` DATETIME NOT NULL,
  `codigo_localizador` VARCHAR(10) NOT NULL,
  `status` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`id_reserva`),
  INDEX `fk_reservas_1_idx` (`id_passageiro` ASC) VISIBLE,
  INDEX `fk_reservas_2_idx` (`id_voo` ASC) VISIBLE,
  CONSTRAINT `fk_reservas_1`
    FOREIGN KEY (`id_passageiro`)
    REFERENCES `aviation_db`.`PASSAGEIROS` (`id_passageiro`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_reservas_2`
    FOREIGN KEY (`id_voo`)
    REFERENCES `aviation_db`.`VOOS` (`id_voo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `aviation_db`.`BILHETES`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`BILHETES` (
  `id_bilhete` INT NOT NULL AUTO_INCREMENT,
  `id_reserva` INT NOT NULL,
  `id_assento` INT NOT NULL,
  `numero_bilhete` VARCHAR(20) NOT NULL,
  `tarifa` DECIMAL(10,2) NOT NULL,
  `data_emissao` DATETIME NOT NULL,
  `status` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`id_bilhete`),
  INDEX `fk_bilhetes_1_idx` (`id_assento` ASC) VISIBLE,
  INDEX `fk_bilhetes_2_idx` (`id_reserva` ASC) VISIBLE,
  CONSTRAINT `fk_bilhetes_1`
    FOREIGN KEY (`id_assento`)
    REFERENCES `aviation_db`.`ASSENTOS` (`id_assento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_bilhetes_2`
    FOREIGN KEY (`id_reserva`)
    REFERENCES `aviation_db`.`RESERVAS` (`id_reserva`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `aviation_db`.`BAGAGENS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`BAGAGENS` (
  `id_bagagem` INT NOT NULL AUTO_INCREMENT,
  `id_bilhete` INT NOT NULL,
  `tag` VARCHAR(20) NOT NULL,
  `peso` DECIMAL(5,2) NOT NULL,
  `tipo` VARCHAR(20) NOT NULL,
  `status` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`id_bagagem`),
  INDEX `fk_bagagens_1_idx` (`id_bilhete` ASC) VISIBLE,
  CONSTRAINT `fk_bagagens_1`
    FOREIGN KEY (`id_bilhete`)
    REFERENCES `aviation_db`.`BILHETES` (`id_bilhete`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `aviation_db`.`PAGAMENTOS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `aviation_db`.`PAGAMENTOS` (
  `id_pagamento` INT NOT NULL AUTO_INCREMENT,
  `id_reserva` INT NOT NULL,
  `data_pagamento` DATETIME NOT NULL,
  `valor` DECIMAL(10,2) NOT NULL,
  `forma_pagamento` VARCHAR(30) NOT NULL,
  `status` VARCHAR(20) NOT NULL,
  `transacao` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_pagamento`),
  INDEX `fk_pagamentos_1_idx` (`id_reserva` ASC) VISIBLE,
  CONSTRAINT `fk_pagamentos_1`
    FOREIGN KEY (`id_reserva`)
    REFERENCES `aviation_db`.`RESERVAS` (`id_reserva`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
