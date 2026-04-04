-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema VentaCocinas
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema VentaCocinas
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `VentaCocinas` DEFAULT CHARACTER SET utf8 ;
USE `VentaCocinas` ;

-- -----------------------------------------------------
-- Table `VentaCocinas`.`DIRECCION`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`DIRECCION` (
  `idDireccion` VARCHAR(25) NOT NULL,
  `calle` VARCHAR(45) NULL,
  `numero` INT(100) NULL,
  `ciudad` VARCHAR(45) NULL,
  `estado` VARCHAR(45) NULL,
  `pais` VARCHAR(45) NULL,
  PRIMARY KEY (`idDireccion`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`CLIENTE`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`CLIENTE` (
  `nipCliente` VARCHAR(45) NOT NULL,
  `nombre` VARCHAR(45) NULL,
  `telefono` VARCHAR(45) NULL,
  `DIRECCION_idDireccion` VARCHAR(25) NOT NULL,
  PRIMARY KEY (`nipCliente`, `DIRECCION_idDireccion`),
  INDEX `fk_CLIENTE_DIRECCION1_idx` (`DIRECCION_idDireccion` ASC) VISIBLE,
  CONSTRAINT `fk_CLIENTE_DIRECCION1`
    FOREIGN KEY (`DIRECCION_idDireccion`)
    REFERENCES `VentaCocinas`.`DIRECCION` (`idDireccion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`MONTADOR`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`MONTADOR` (
  `nipMontador` CHAR(20) NOT NULL,
  `nombre` VARCHAR(45) NULL,
  `DIRECCION_idDireccion` VARCHAR(25) NOT NULL,
  `telefono` VARCHAR(15) NULL,
  PRIMARY KEY (`nipMontador`, `DIRECCION_idDireccion`),
  INDEX `fk_MONTADOR_DIRECCION1_idx` (`DIRECCION_idDireccion` ASC) VISIBLE,
  CONSTRAINT `fk_MONTADOR_DIRECCION1`
    FOREIGN KEY (`DIRECCION_idDireccion`)
    REFERENCES `VentaCocinas`.`DIRECCION` (`idDireccion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`FABRICANTE`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`FABRICANTE` (
  `nombre` VARCHAR(45) NOT NULL,
  `DIRECCION_idDireccion` VARCHAR(25) NOT NULL,
  PRIMARY KEY (`nombre`, `DIRECCION_idDireccion`),
  INDEX `fk_FABRICANTE_DIRECCION1_idx` (`DIRECCION_idDireccion` ASC) VISIBLE,
  CONSTRAINT `fk_FABRICANTE_DIRECCION1`
    FOREIGN KEY (`DIRECCION_idDireccion`)
    REFERENCES `VentaCocinas`.`DIRECCION` (`idDireccion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`DISTRIBUIDOR`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`DISTRIBUIDOR` (
  `nombre` VARCHAR(45) NOT NULL,
  `DIRECCION_idDireccion` VARCHAR(25) NOT NULL,
  PRIMARY KEY (`nombre`, `DIRECCION_idDireccion`),
  INDEX `fk_DISTRIBUIDOR_DIRECCION1_idx` (`DIRECCION_idDireccion` ASC) VISIBLE,
  CONSTRAINT `fk_DISTRIBUIDOR_DIRECCION1`
    FOREIGN KEY (`DIRECCION_idDireccion`)
    REFERENCES `VentaCocinas`.`DIRECCION` (`idDireccion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`TELEFONOS_FABRICANTE`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`TELEFONOS_FABRICANTE` (
  `telefono` VARCHAR(15) NOT NULL,
  `FABRICANTE_nombre` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`telefono`, `FABRICANTE_nombre`),
  INDEX `fk_TELEFONOS_FABRICANTE_FABRICANTE_idx` (`FABRICANTE_nombre` ASC) VISIBLE,
  CONSTRAINT `fk_TELEFONOS_FABRICANTE_FABRICANTE`
    FOREIGN KEY (`FABRICANTE_nombre`)
    REFERENCES `VentaCocinas`.`FABRICANTE` (`nombre`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`TELEFONOS_DISTRIBUIDOR`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`TELEFONOS_DISTRIBUIDOR` (
  `telefono` VARCHAR(15) NOT NULL,
  `DISTRIBUIDOR_nombre` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`telefono`, `DISTRIBUIDOR_nombre`),
  INDEX `fk_TELEFONOS_DISTRIBUIDOR_DISTRIBUIDOR1_idx` (`DISTRIBUIDOR_nombre` ASC) VISIBLE,
  CONSTRAINT `fk_TELEFONOS_DISTRIBUIDOR_DISTRIBUIDOR1`
    FOREIGN KEY (`DISTRIBUIDOR_nombre`)
    REFERENCES `VentaCocinas`.`DISTRIBUIDOR` (`nombre`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`COCINA`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`COCINA` (
  `codigo` CHAR(20) NOT NULL,
  PRIMARY KEY (`codigo`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`MUEBLE`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`MUEBLE` (
  `codigo` CHAR(10) NOT NULL,
  `linea` VARCHAR(45) NULL,
  `color` VARCHAR(45) NULL,
  `ancho` DECIMAL(5,2) NULL,
  `largo` DECIMAL(5,2) NULL,
  `alto` DECIMAL(5,2) NULL,
  `stock` INT(10) NULL,
  `COCINA_codigo` CHAR(20) NOT NULL,
  `FABRICANTE_nombre` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`codigo`, `COCINA_codigo`, `FABRICANTE_nombre`),
  INDEX `fk_MUEBLE_FABRICANTE1_idx` (`FABRICANTE_nombre` ASC) VISIBLE,
  INDEX `fk_MUEBLE_COCINA1_idx` (`COCINA_codigo` ASC) VISIBLE,
  CONSTRAINT `fk_MUEBLE_FABRICANTE1`
    FOREIGN KEY (`FABRICANTE_nombre`)
    REFERENCES `VentaCocinas`.`FABRICANTE` (`nombre`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_MUEBLE_COCINA1`
    FOREIGN KEY (`COCINA_codigo`)
    REFERENCES `VentaCocinas`.`COCINA` (`codigo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`ENCIMERA`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`ENCIMERA` (
  `tipo` VARCHAR(45) NULL,
  `MUEBLE_codigo` CHAR(10) NOT NULL,
  PRIMARY KEY (`MUEBLE_codigo`),
  CONSTRAINT `fk_ENCIMERA_MUEBLE1`
    FOREIGN KEY (`MUEBLE_codigo`)
    REFERENCES `VentaCocinas`.`MUEBLE` (`codigo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`BAJO`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`BAJO` (
  `alto` DECIMAL(5,2) NULL,
  `MUEBLE_codigo` CHAR(10) NOT NULL,
  PRIMARY KEY (`MUEBLE_codigo`),
  CONSTRAINT `fk_BAJO_MUEBLE1`
    FOREIGN KEY (`MUEBLE_codigo`)
    REFERENCES `VentaCocinas`.`MUEBLE` (`codigo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`ALTO`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`ALTO` (
  `MUEBLE_codigo` CHAR(10) NOT NULL,
  PRIMARY KEY (`MUEBLE_codigo`),
  CONSTRAINT `fk_ALTO_MUEBLE1`
    FOREIGN KEY (`MUEBLE_codigo`)
    REFERENCES `VentaCocinas`.`MUEBLE` (`codigo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`PANEL`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`PANEL` (
  `MUEBLE_codigo` CHAR(10) NOT NULL,
  PRIMARY KEY (`MUEBLE_codigo`),
  CONSTRAINT `fk_PANEL_MUEBLE1`
    FOREIGN KEY (`MUEBLE_codigo`)
    REFERENCES `VentaCocinas`.`MUEBLE` (`codigo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`COMPRA`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`COMPRA` (
  `CLIENTE_nipCliente` VARCHAR(45) NOT NULL,
  `COCINA_codigo` CHAR(20) NOT NULL,
  PRIMARY KEY (`CLIENTE_nipCliente`, `COCINA_codigo`),
  INDEX `fk_COMPRA_CLIENTE1_idx` (`CLIENTE_nipCliente` ASC) VISIBLE,
  CONSTRAINT `fk_COMPRA_COCINA1`
    FOREIGN KEY (`COCINA_codigo`)
    REFERENCES `VentaCocinas`.`COCINA` (`codigo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_COMPRA_CLIENTE1`
    FOREIGN KEY (`CLIENTE_nipCliente`)
    REFERENCES `VentaCocinas`.`CLIENTE` (`nipCliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`MONTA`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`MONTA` (
  `MONTADOR_nipMontador` CHAR(20) NOT NULL,
  `COCINA_codigo` CHAR(20) NOT NULL,
  PRIMARY KEY (`MONTADOR_nipMontador`, `COCINA_codigo`),
  INDEX `fk_MONTADOR_has_COCINA_COCINA1_idx` (`COCINA_codigo` ASC) VISIBLE,
  INDEX `fk_MONTADOR_has_COCINA_MONTADOR1_idx` (`MONTADOR_nipMontador` ASC) VISIBLE,
  CONSTRAINT `fk_MONTADOR_has_COCINA_MONTADOR1`
    FOREIGN KEY (`MONTADOR_nipMontador`)
    REFERENCES `VentaCocinas`.`MONTADOR` (`nipMontador`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_MONTADOR_has_COCINA_COCINA1`
    FOREIGN KEY (`COCINA_codigo`)
    REFERENCES `VentaCocinas`.`COCINA` (`codigo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`TRABAJA`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`TRABAJA` (
  `FABRICANTE_nombre` VARCHAR(45) NOT NULL,
  `DISTRIBUIDOR_nombre` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`FABRICANTE_nombre`, `DISTRIBUIDOR_nombre`),
  INDEX `fk_FABRICANTE_has_DISTRIBUIDOR_DISTRIBUIDOR1_idx` (`DISTRIBUIDOR_nombre` ASC) VISIBLE,
  INDEX `fk_FABRICANTE_has_DISTRIBUIDOR_FABRICANTE1_idx` (`FABRICANTE_nombre` ASC) VISIBLE,
  CONSTRAINT `fk_FABRICANTE_has_DISTRIBUIDOR_FABRICANTE1`
    FOREIGN KEY (`FABRICANTE_nombre`)
    REFERENCES `VentaCocinas`.`FABRICANTE` (`nombre`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_FABRICANTE_has_DISTRIBUIDOR_DISTRIBUIDOR1`
    FOREIGN KEY (`DISTRIBUIDOR_nombre`)
    REFERENCES `VentaCocinas`.`DISTRIBUIDOR` (`nombre`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`VENDE`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`VENDE` (
  `fecha_venta` DATE NULL,
  `DISTRIBUIDOR_nombre` VARCHAR(45) NOT NULL,
  `COCINA_codigo` CHAR(20) NOT NULL,
  PRIMARY KEY (`DISTRIBUIDOR_nombre`, `COCINA_codigo`),
  INDEX `fk_VENDE_DISTRIBUIDOR1_idx` (`DISTRIBUIDOR_nombre` ASC) VISIBLE,
  CONSTRAINT `fk_VENDE_COCINA1`
    FOREIGN KEY (`COCINA_codigo`)
    REFERENCES `VentaCocinas`.`COCINA` (`codigo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_VENDE_DISTRIBUIDOR1`
    FOREIGN KEY (`DISTRIBUIDOR_nombre`)
    REFERENCES `VentaCocinas`.`DISTRIBUIDOR` (`nombre`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `VentaCocinas`.`CEDE`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VentaCocinas`.`CEDE` (
  `DISTRIBUIDOR_nombre` VARCHAR(45) NOT NULL,
  `DISTRIBUIDOR_nombre1` VARCHAR(45) NOT NULL,
  `COCINA_codigo` CHAR(20) NOT NULL,
  PRIMARY KEY (`DISTRIBUIDOR_nombre`, `DISTRIBUIDOR_nombre1`, `COCINA_codigo`),
  INDEX `fk_DISTRIBUIDOR_has_DISTRIBUIDOR_DISTRIBUIDOR2_idx` (`DISTRIBUIDOR_nombre1` ASC) VISIBLE,
  INDEX `fk_DISTRIBUIDOR_has_DISTRIBUIDOR_DISTRIBUIDOR1_idx` (`DISTRIBUIDOR_nombre` ASC) VISIBLE,
  INDEX `fk_CEDE_COCINA1_idx` (`COCINA_codigo` ASC) VISIBLE,
  CONSTRAINT `fk_DISTRIBUIDOR_has_DISTRIBUIDOR_DISTRIBUIDOR1`
    FOREIGN KEY (`DISTRIBUIDOR_nombre`)
    REFERENCES `VentaCocinas`.`DISTRIBUIDOR` (`nombre`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_DISTRIBUIDOR_has_DISTRIBUIDOR_DISTRIBUIDOR2`
    FOREIGN KEY (`DISTRIBUIDOR_nombre1`)
    REFERENCES `VentaCocinas`.`DISTRIBUIDOR` (`nombre`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_CEDE_COCINA1`
    FOREIGN KEY (`COCINA_codigo`)
    REFERENCES `VentaCocinas`.`COCINA` (`codigo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;
SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
