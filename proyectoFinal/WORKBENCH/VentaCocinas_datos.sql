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

-- -------------------------------
-- DATOS DIRECCION
-- -------------------------------
INSERT INTO DIRECCION VALUES ('DIR-DIST-001','Avenida Insurgentes Sur ','1200','CDMX','CDMX','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-002','Hidalgo','345','Monterrey','Nuevo León','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-003','Boulevard Sánchez Taboada','580','Tijuana','Baja California','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-004','Avenida Amazonas','890','Guadalajara','Jalisco','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-005','Calzada Ignacio','77','Toluca','Edo. México','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-006','Avenida Juárez','410','Puebla','Puebla','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-007','9 sur','450','Mérida','Yucatán','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-008','Avenida Universidad','123','León','Guanajuato','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-009','Boulevard Kukulcán','12','Cancún','Quintana Roo','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-010','Calzada del Valle','520','San Pedro','Nuevo León','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-011','Avenida Revolución','99','Chihuahua','Chihuahua','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-012','Eje Central','700','CDMX','CDMX','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-013','Boulevard San Luis','340','San Luis Potosí','San Luis Potosí','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-014','10 poniente','88','Juárez','Chihuahua','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-015','Avenida Itzáes','300','Mérida','Yucatán','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-016','Avenida Vallarta','560','Guadalajara','Jalisco','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-017','Boulevard Adolfo Ruiz','102','Coatzacalcos','Veracruz','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-018','Boulevard Independencia','700','Torreon','Coahuila','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-019','Avenida Juárez','200','Oaxaca','Oaxaca','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-020','Salamanca','4','Celaya','Guanajuato','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-021','Avenida Patriotismo','150','CDMX','CDMX','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-022','Boulevard Kino','345','Hermosillo','Sonora','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-023','Boulevard Rosales','444','Mazatlán','Sinaloa','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-024','Avenida Juárez','80','Zacatetcas','Zacatecas','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-025','5 deMayo','300','Coatzacalcos','Veracruz','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-026','Rosal','3445','Orlando','Florida','Estado Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-DIST-027','Book','25','Los Angeles','California','Estado Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-DIST-028','Roma','11','Oklahoma','California','Estado Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-DIST-029','Paseo norte','20','Orange','California','Estado Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-DIST-030','Paseo Oriente','8990','Valquirico','Tlaxcala','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-031','Think','23','Seedney','Mapple','Canada');
INSERT INTO DIRECCION VALUES ('DIR-DIST-032','Golder','65','Reno','Orange','Canada');
INSERT INTO DIRECCION VALUES ('DIR-DIST-033','Farner','3456','Tehuacán','Puebla','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-034','Roca','57','Lumba','Lumba','Honduras');
INSERT INTO DIRECCION VALUES ('DIR-DIST-035','Kitzan','104','Rest','Took','Alemania');
INSERT INTO DIRECCION VALUES ('DIR-DIST-036','Fuji','357','Busan','Busan','Corea del sur');
INSERT INTO DIRECCION VALUES ('DIR-DIST-037','Tokyo','89','Victoria','Nuevo León','México');
INSERT INTO DIRECCION VALUES ('DIR-DIST-038','Renos','1','Gotica','Gotica','Gotham');
INSERT INTO DIRECCION VALUES ('DIR-DIST-039','Boulevard Norte','255','Paris','Paris','Francia');
INSERT INTO DIRECCION VALUES ('DIR-DIST-040','Paseo Sur','121','Berman','Astrid','Alemania');
INSERT INTO DIRECCION VALUES ('DIR-DIST-041','Wolf','9001','Ripo','Honey','Inglaterra');
INSERT INTO DIRECCION VALUES ('DIR-DIST-042','Air','7621','Londres','Londres','Inglaterra');
INSERT INTO DIRECCION VALUES ('DIR-DIST-043','Jaguar','662','Quito','Quito','Ecuador');
INSERT INTO DIRECCION VALUES ('DIR-DIST-044','Took','7898','Luka','Roni','Estado Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-DIST-045','Red','212','German','German','Alemania');
INSERT INTO DIRECCION VALUES ('DIR-DIST-046','Londres','991','Litoa','Sinaloa','Francia');
INSERT INTO DIRECCION VALUES ('DIR-DIST-047','Gales','349','Remi','Paris','Francia');
INSERT INTO DIRECCION VALUES ('DIR-DIST-048','Lemon','876','Luta','Monkey','Honduras');
INSERT INTO DIRECCION VALUES ('DIR-DIST-049','Bit','378','Mongo','Dila','Chile');
INSERT INTO DIRECCION VALUES ('DIR-DIST-050','Green','75','Kila','Rupia','Chile');
INSERT INTO DIRECCION VALUES ('DIR-FABR-001','Avenida Reforma','123','A','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-002','Hidalgo','45','B','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-003','Avenida Juárez','67','C','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-004','Morelos','89','D','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-005','Avenida Insurgentes','101','E','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-006','Zaragoza','33','F','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-007','Avenida Universidad','56','G','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-008','Independencia  ','78','H','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-009','Avenida Tecnológico','22','I','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-010','Benito Juárez','99','J','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-011','Avenida Constitución ','150','K','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-012','5 de Mayo','200','L','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-013','Avenida Central','12','M','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-014','Victoria','34','N','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-015','Avenida Las Palmas','88','O','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-016','San Luis','77','P','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-017','Avenida Colón','300','Q','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-018','Monterrey ','210','R','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-019','Avenida Toluca','56','S','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-020','Oaxaca','145','T','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-021','Avenida Puebla','78','U','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-022','Durango','99','V','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-023','Avenida Mazatlán','67','W','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-024','Calle Tepic','101','X','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-025','Avenida Campeche','33','Y','Letra','Palabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-026','Rosa','234','Z','Letra','Pabra');
INSERT INTO DIRECCION VALUES ('DIR-FABR-027','Gira','347','Rota','Caos','Emergencia');
INSERT INTO DIRECCION VALUES ('DIR-FABR-028','Avenida Corre','87','Hamb','Caos','Emergencia');
INSERT INTO DIRECCION VALUES ('DIR-FABR-029','Boulevard Grita','4578','Enoj','Caos','Emergencia');
INSERT INTO DIRECCION VALUES ('DIR-FABR-030','Avanida Romper','425','Adulto','Caos','Emergencia');
INSERT INTO DIRECCION VALUES ('DIR-FABR-031','Gritar','6589','Joven','Caos','Emergencia');
INSERT INTO DIRECCION VALUES ('DIR-FABR-032','Avenida Prisma','35','Rojo','Mappita','Color');
INSERT INTO DIRECCION VALUES ('DIR-FABR-033','Poper','77','Morado','Blanca','Color');
INSERT INTO DIRECCION VALUES ('DIR-FABR-034','Tri','987','Azul','Honey','Color');
INSERT INTO DIRECCION VALUES ('DIR-FABR-035','Bimo','79','Verde','Lituania','Color');
INSERT INTO DIRECCION VALUES ('DIR-FABR-036','Boulevard Rio','6585','Depresion','Agua','Elementos');
INSERT INTO DIRECCION VALUES ('DIR-FABR-037','Laguna','564','Meseta','Agua','Elementos');
INSERT INTO DIRECCION VALUES ('DIR-FABR-038','Charco','474','Rocoso','Agua','Elementos');
INSERT INTO DIRECCION VALUES ('DIR-FABR-039','Lodo','875','Rocoso','Tierra','Elementos');
INSERT INTO DIRECCION VALUES ('DIR-FABR-040','Barro','664','Meseta','Tierra','Elementos');
INSERT INTO DIRECCION VALUES ('DIR-FABR-041','Llama','6768','Volcan','Fuego','Elementos');
INSERT INTO DIRECCION VALUES ('DIR-FABR-042','Ardiente','454','Profo','Fuego','Elementos');
INSERT INTO DIRECCION VALUES ('DIR-FABR-043','Rojo','11','Rocoso','Fuego','Elementos');
INSERT INTO DIRECCION VALUES ('DIR-FABR-044','Naranja','986','Altura','Fuego','Elementos');
INSERT INTO DIRECCION VALUES ('DIR-FABR-045','Viento','372','Altura','Aire','Elementos');
INSERT INTO DIRECCION VALUES ('DIR-FABR-046','Polvo','578','Meseta','Aire','Elementos');
INSERT INTO DIRECCION VALUES ('DIR-FABR-047','Avenida Nube','686','Altura','Aire','Elementos');
INSERT INTO DIRECCION VALUES ('DIR-FABR-048','Avenida Alas','9849','Meseta','Tundra','Selva');
INSERT INTO DIRECCION VALUES ('DIR-FABR-049','Boulevard Colores','39','Amazonas','Tao','Selva');
INSERT INTO DIRECCION VALUES ('DIR-FABR-050','Ramas','2819','Blanco','Inver','Selva');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-001','Avenida Universidad','90','Veracruz','Yucatán','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-002','Paseo Independencia','349','Tehuacán','Jalisco','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-003','Boulevard Insurgentes','168','Tehuacán','Oaxaca','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-004','Camino Hidalgo','7','Mérida','Hidalgo','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-005','Reforma','299','Veracruz','Hidalgo','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-006','Boulevard Independencia','535','Oaxaca','Nuevo León','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-007','Camino Madero','702','Oaxaca','Estado de México','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-008','Paseo Reforma','868','Ciudad de México','Ciudad de México','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-009','Independencia','346','Veracruz','Ciudad de México','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-010','Paseo Independencia','17','Monterrey','Ciudad de México','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-011','Madero','545','Tehuacán','Yucatán','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-012','Paseo Central','182','Ciudad de México','Estado de México','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-013','Avenida Reforma','138','Oaxaca','Nuevo León','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-014','Carretera Universidad','978','Veracruz','Oaxaca','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-015','Avenida Independencia','725','Puebla','Ciudad de México','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-016','Paseo Madero','30','Miami','Florida','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-017','Paseo Independencia','425','Miami','California','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-018','Avenida Juárez','382','Seattle','Texas','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-019','Paseo Madero','551','Miami','Texas','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-020','Independencia','530','Los Ángeles','Washington','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-021','Avenida Juárez','466','Seattle','California','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-022','Boulevard Madero','811','Los Ángeles','Texas','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-023','Paseo Juárez','352','Chicago','California','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-024','Boulevard Hidalgo','279','Montreal','Quebec','Canada');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-025','Camino Reforma','961','Toronto','Quebec','Canada');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-026','Universidad','579','San Pedro Sula','Cortés','Honduras');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-027','Boulevard Juárez','952','La Ceiba','Cortés','Honduras');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-028','Avenida Universidad','731','Colonia','Hamburgo','Alemania');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-029','Paseo Central','352','Londres','Gran Londres','Inglaterra');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-030','Boulevard Independencia','222','Málaga','Andalucía','España');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-031','Avenida Madero','265','Barcelona','Cataluña','España');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-032','Paseo Reforma','427','Chicago','Washington','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-033','Camino Central','726','Miami','Texas','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-034','Independencia','445','Chicago','Washington','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-035','Paseo Juárez','342','Los Ángeles','Florida','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-036','Carretera Independencia','82','Valencia','Comunidad Valenciana','España');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-037','Avenida Central','265','Madrid','Comunidad de Madrid','España');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-038','Paseo Central','405','Guadalajara','Veracruz','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-039','Boulevard Juárez','264','Puebla','Puebla','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-040','Avenida Independencia','517','Mérida','Yucatán','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-041','Reforma','208','Veracruz','Veracruz','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-042','Boulevard Universidad','732','Tehuacán','Hidalgo','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-043','Carretera Hidalgo','388','Oaxaca','Oaxaca','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-044','Camino Independencia','611','Veracruz','Estado de México','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-045','Avenida Juárez','157','Monterrey','Nuevo León','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-046','Paseo Reforma','233','Ciudad de México','Ciudad de México','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-047','Madero','443','Oaxaca','Oaxaca','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-048','Boulevard Independencia','120','Puebla','Estado de México','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-049','Carretera Universidad','396','Guadalajara','Jalisco','México');
INSERT INTO DIRECCION VALUES ('DIR-CLIE-050','Paseo Central','579','Mérida','Yucatán','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-001','Carretera Reforma','97','Múnich','Baviera','Alemania');
INSERT INTO DIRECCION VALUES ('DIR-MONT-002','Boulevard Insurgentes','749','Houston','Texas','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-MONT-003','Boulevard Madero','970','Barcelona','Cataluña','España');
INSERT INTO DIRECCION VALUES ('DIR-MONT-004','Boulevard Insurgentes','685','Toronto','Ontario','Canada');
INSERT INTO DIRECCION VALUES ('DIR-MONT-005','Paseo Constitución','366','Miami','Florida','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-MONT-006','Paseo Hidalgo','954','Mérida','Yucatán','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-007','Carretera Libertad','428','Houston','Texas','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-MONT-008','Carretera Juárez','264','Puebla','Puebla','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-009','Camino Juárez','716','San Pedro Sula','Cortés','Honduras');
INSERT INTO DIRECCION VALUES ('DIR-MONT-010','Boulevard Universidad','359','Berlín','Berlín','Alemania');
INSERT INTO DIRECCION VALUES ('DIR-MONT-011','Carretera Libertad','977','Houston','Texas','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-MONT-012','Paseo Libertad','276','Valencia','Comunidad Valenciana','España');
INSERT INTO DIRECCION VALUES ('DIR-MONT-013','Carretera Libertad','444','Los Ángeles','California','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-MONT-014','Boulevard Universidad','470','Londres','Gran Londres','Inglaterra');
INSERT INTO DIRECCION VALUES ('DIR-MONT-015','Carretera Libertad','478','Tegucigalpa','Francisco Morazán','Honduras');
INSERT INTO DIRECCION VALUES ('DIR-MONT-016','Camino Independencia','428','Guadalajara','Jalisco','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-017','Avenida Hidalgo','935','San Pedro Sula','Cortés','Honduras');
INSERT INTO DIRECCION VALUES ('DIR-MONT-018','Avenida Universidad','118','Houston','Texas','Estados Unidos de América');
INSERT INTO DIRECCION VALUES ('DIR-MONT-019','Boulevard Constitución','715','Montreal','Quebec','Canada');
INSERT INTO DIRECCION VALUES ('DIR-MONT-020','Paseo Universidad','266','Puebla','Puebla','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-021','Carretera Independencia','305','Londres','Gran Londres','Inglaterra');
INSERT INTO DIRECCION VALUES ('DIR-MONT-022','Avenida Universidad','311','Manchester','Lancashire','Inglaterra');
INSERT INTO DIRECCION VALUES ('DIR-MONT-023','Paseo Constitución','339','Berlín','Berlín','Alemania');
INSERT INTO DIRECCION VALUES ('DIR-MONT-024','Paseo Reforma','675','Vancouver','British Columbia','Canada');
INSERT INTO DIRECCION VALUES ('DIR-MONT-025','Boulevard Insurgentes','243','Berlín','Berlín','Alemania');
INSERT INTO DIRECCION VALUES ('DIR-MONT-026','Boulevard Hidalgo','702','Sevilla','Andalucía','España');
INSERT INTO DIRECCION VALUES ('DIR-MONT-027','Avenida Madero','837','San Pedro Sula','Cortés','Honduras');
INSERT INTO DIRECCION VALUES ('DIR-MONT-028','Boulevard Insurgentes','47','San Pedro Sula','Cortés','Honduras');
INSERT INTO DIRECCION VALUES ('DIR-MONT-029','Paseo Madero','7','Guadalajara','Jalisco','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-030','Boulevard Madero','945','Madrid','Comunidad de Madrid','España');
INSERT INTO DIRECCION VALUES ('DIR-MONT-031','Paseo Hidalgo','363','Mérida','Yucatán','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-032','Boulevard Constitución','444','Vancouver','British Columbia','Canada');
INSERT INTO DIRECCION VALUES ('DIR-MONT-033','Carretera Reforma','324','Monterrey','Nuevo León','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-034','Paseo Libertad','218','Madrid','Comunidad de Madrid','España');
INSERT INTO DIRECCION VALUES ('DIR-MONT-035','Carretera Independencia','772','Londres','Gran Londres','Inglaterra');
INSERT INTO DIRECCION VALUES ('DIR-MONT-036','Boulevard Universidad','417','Berlín','Berlín','Alemania');
INSERT INTO DIRECCION VALUES ('DIR-MONT-037','Avenida Constitución','163','Valencia','Comunidad Valenciana','España');
INSERT INTO DIRECCION VALUES ('DIR-MONT-038','Paseo Reforma','118','Ciudad de México','Ciudad de México','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-039','Avenida Universidad','581','Toronto','Ontario','Canada');
INSERT INTO DIRECCION VALUES ('DIR-MONT-040','Avenida Reforma','412','Ciudad de México','Ciudad de México','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-041','Boulevard Independencia','275','Monterrey','Nuevo León','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-042','Paseo Madero','593','Guadalajara','Jalisco','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-043','Carretera Universidad','120','Puebla','Puebla','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-044','Camino Constitución','367','Mérida','Yucatán','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-045','Boulevard Hidalgo','808','Oaxaca','Oaxaca','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-046','Paseo Libertad','221','Veracruz','Veracruz','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-047','Avenida Juárez','539','Toluca','Estado de México','México');
INSERT INTO DIRECCION VALUES ('DIR-MONT-048','Boulevard Central','432','Madrid','Comunidad de Madrid','España');
INSERT INTO DIRECCION VALUES ('DIR-MONT-049','Avenida Universidad','318','Toronto','Ontario','Canada');
INSERT INTO DIRECCION VALUES ('DIR-MONT-050','Paseo Insurgentes','684','Ciudad de México','Ciudad de México','México');

-- ----------------------------
-- DATOS DISTRIBUIDOR
-- -----------------------------
INSERT INTO DISTRIBUIDOR VALUES ('Distribuciones del Valle','DIR-DIST-001');
INSERT INTO DISTRIBUIDOR VALUES ('Comercializadora Norteña','DIR-DIST-002');
INSERT INTO DISTRIBUIDOR VALUES ('Abastecedora del Pacífico','DIR-DIST-003');
INSERT INTO DISTRIBUIDOR VALUES ('Grupo Andina','DIR-DIST-004');
INSERT INTO DISTRIBUIDOR VALUES ('Distribuidora Santa Fe','DIR-DIST-005');
INSERT INTO DISTRIBUIDOR VALUES ('Comercializadora del Centro','DIR-DIST-006');
INSERT INTO DISTRIBUIDOR VALUES ('Suministros del Sureste','DIR-DIST-007');
INSERT INTO DISTRIBUIDOR VALUES ('Distribuciones Bajío','DIR-DIST-008');
INSERT INTO DISTRIBUIDOR VALUES ('Logística Riviera','DIR-DIST-009');
INSERT INTO DISTRIBUIDOR VALUES ('Alianza Comercial del Norte','DIR-DIST-010');
INSERT INTO DISTRIBUIDOR VALUES ('Abastecedora Sierra Madre','DIR-DIST-011');
INSERT INTO DISTRIBUIDOR VALUES ('Proveedora Metropolitana','DIR-DIST-012');
INSERT INTO DISTRIBUIDOR VALUES ('Distribuidora del Altiplano','DIR-DIST-013');
INSERT INTO DISTRIBUIDOR VALUES ('Suministros Frontera','DIR-DIST-014');
INSERT INTO DISTRIBUIDOR VALUES ('Comercializadora Peninsular','DIR-DIST-015');
INSERT INTO DISTRIBUIDOR VALUES ('Grupo Occidente','DIR-DIST-016');
INSERT INTO DISTRIBUIDOR VALUES ('Abastecedora Golfo','DIR-DIST-017');
INSERT INTO DISTRIBUIDOR VALUES ('Distribuciones Laguneras','DIR-DIST-018');
INSERT INTO DISTRIBUIDOR VALUES ('Proveedora Sureña','DIR-DIST-019');
INSERT INTO DISTRIBUIDOR VALUES ('Comercial Centro Bajío','DIR-DIST-020');
INSERT INTO DISTRIBUIDOR VALUES ('Suministros Capitalinos','DIR-DIST-021');
INSERT INTO DISTRIBUIDOR VALUES ('Almacenes del Desierto','DIR-DIST-022');
INSERT INTO DISTRIBUIDOR VALUES ('Distribuidora Costa del Pacífico','DIR-DIST-023');
INSERT INTO DISTRIBUIDOR VALUES ('Proveedora Sierra','DIR-DIST-024');
INSERT INTO DISTRIBUIDOR VALUES ('Red Comercial del Istmo','DIR-DIST-025');
INSERT INTO DISTRIBUIDOR VALUES ('Cocinas S.A. de C.V.','DIR-DIST-026');
INSERT INTO DISTRIBUIDOR VALUES ('Mabe','DIR-DIST-027');
INSERT INTO DISTRIBUIDOR VALUES ('Kitchen Ross','DIR-DIST-028');
INSERT INTO DISTRIBUIDOR VALUES ('Mommy Kitchen','DIR-DIST-029');
INSERT INTO DISTRIBUIDOR VALUES ('Dinner ','DIR-DIST-030');
INSERT INTO DISTRIBUIDOR VALUES ('Comercializadora dorada','DIR-DIST-031');
INSERT INTO DISTRIBUIDOR VALUES ('El dorado','DIR-DIST-032');
INSERT INTO DISTRIBUIDOR VALUES ('El Pariente','DIR-DIST-033');
INSERT INTO DISTRIBUIDOR VALUES ('Dos hermanos','DIR-DIST-034');
INSERT INTO DISTRIBUIDOR VALUES ('Cocinas Daniel','DIR-DIST-035');
INSERT INTO DISTRIBUIDOR VALUES ('Samsung Home','DIR-DIST-036');
INSERT INTO DISTRIBUIDOR VALUES ('Amazon Home','DIR-DIST-037');
INSERT INTO DISTRIBUIDOR VALUES ('WorkHome','DIR-DIST-038');
INSERT INTO DISTRIBUIDOR VALUES ('Belanova','DIR-DIST-039');
INSERT INTO DISTRIBUIDOR VALUES ('Distribuidora Agnes','DIR-DIST-040');
INSERT INTO DISTRIBUIDOR VALUES ('Apple home','DIR-DIST-041');
INSERT INTO DISTRIBUIDOR VALUES ('Distribuidor Viva','DIR-DIST-042');
INSERT INTO DISTRIBUIDOR VALUES ('Salva','DIR-DIST-043');
INSERT INTO DISTRIBUIDOR VALUES ('Modern Family','DIR-DIST-044');
INSERT INTO DISTRIBUIDOR VALUES ('Rock Cocina','DIR-DIST-045');
INSERT INTO DISTRIBUIDOR VALUES ('Fabrica de cocinas S.A. de C.V.','DIR-DIST-046');
INSERT INTO DISTRIBUIDOR VALUES ('Simi Cocina','DIR-DIST-047');
INSERT INTO DISTRIBUIDOR VALUES ('Redmi Cook','DIR-DIST-048');
INSERT INTO DISTRIBUIDOR VALUES ('Audi Home','DIR-DIST-049');
INSERT INTO DISTRIBUIDOR VALUES ('Sky Kitchen','DIR-DIST-050');

-- ----------------------------
-- DATOS TELEFONO_DISTRIBUIDOR
-- ------------------------------
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551000026','Distribuciones del Valle');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551004808','Distribuciones del Valle');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551009590','Comercializadora Norteña');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551014372','Abastecedora del Pacífico');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551019154','Grupo Andina');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551023936','Distribuidora Santa Fe');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551028718','Comercializadora del Centro');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551033500','Suministros del Sureste');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551038282','Distribuciones Bajío');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551043064','Logística Riviera');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551047846','Alianza Comercial del Norte');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551052628','Abastecedora Sierra Madre');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551057410','Proveedora Metropolitana');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551062192','Distribuidora del Altiplano');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551066974','Suministros Frontera');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551071756','Comercializadora Peninsular');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551076538','Grupo Occidente');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551081320','Abastecedora Golfo');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551086102','Distribuciones Laguneras');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551090884','Proveedora Sureña');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551095666','Comercial Centro Bajío');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551100448','Suministros Capitalinos');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551105230','Almacenes del Desierto');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551110012','Distribuidora Costa del Pacífico');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551114794','Proveedora Sierra');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551119576','Red Comercial del Istmo');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551124358','Cocinas S.A. de C.V.');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551129140','Mabe');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551133922','Kitchen Ross');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551138704','Mommy Kitchen');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551143486','Dinner');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551148268','Comercializadora dorada');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551153050','El dorado');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551157832','El Pariente');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551162614','Dos hermanos');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551167396','Cocinas Daniel');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551172178','Samsung Home');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551176960','Amazon Home');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551181742','WorkHome');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551186524','Belanova');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551191306','Distribuidora Agnes');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551196088','Apple home');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551200870','Distribuidor Viva');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551205652','Salva');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551210434','Modern Family');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551215216','Rock Cocina');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551219998','Fabrica de cocinas S.A. de C.V.');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551224780','Simi Cocina');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551229562','Redmi Cook');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551234344','Audi Home');
INSERT INTO TELEFONOS_DISTRIBUIDOR VALUES ('551239126','Sky Kitchen');


-- ---------------------------------------
-- DATOS FABRICANTE
-- ----------------------------------------
INSERT INTO FABRICANTE VALUES ('Muebles García','DIR-FABR-001');
INSERT INTO FABRICANTE VALUES ('Cocinas López','DIR-FABR-002');
INSERT INTO FABRICANTE VALUES ('Diseños Rivera','DIR-FABR-003');
INSERT INTO FABRICANTE VALUES ('Grupo Altavista','DIR-FABR-004');
INSERT INTO FABRICANTE VALUES ('Comercial del Bajío','DIR-FABR-005');
INSERT INTO FABRICANTE VALUES ('Distribuciones Nova','DIR-FABR-006');
INSERT INTO FABRICANTE VALUES ('Suministros del Istmo','DIR-FABR-007');
INSERT INTO FABRICANTE VALUES ('Logística Integral','DIR-FABR-008');
INSERT INTO FABRICANTE VALUES ('Proveedora del Centro','DIR-FABR-009');
INSERT INTO FABRICANTE VALUES ('Almacenes del Sur','DIR-FABR-010');
INSERT INTO FABRICANTE VALUES ('Distribuidora Oriente','DIR-FABR-011');
INSERT INTO FABRICANTE VALUES ('Grupo Sierra','DIR-FABR-012');
INSERT INTO FABRICANTE VALUES ('Comercializadora del Valle','DIR-FABR-013');
INSERT INTO FABRICANTE VALUES ('Red de Suministros','DIR-FABR-014');
INSERT INTO FABRICANTE VALUES ('Distribuciones Capitalinas','DIR-FABR-015');
INSERT INTO FABRICANTE VALUES ('Abastecedora Peninsular','DIR-FABR-016');
INSERT INTO FABRICANTE VALUES ('Proveedora del Norte','DIR-FABR-017');
INSERT INTO FABRICANTE VALUES ('Comercial Riviera','DIR-FABR-018');
INSERT INTO FABRICANTE VALUES ('Distribuidora Metropolitana','DIR-FABR-019');
INSERT INTO FABRICANTE VALUES ('Grupo Costero','DIR-FABR-020');
INSERT INTO FABRICANTE VALUES ('Suministros del Golfo','DIR-FABR-021');
INSERT INTO FABRICANTE VALUES ('Almacenes del Pacífico','DIR-FABR-022');
INSERT INTO FABRICANTE VALUES ('Distribuciones Andinas','DIR-FABR-023');
INSERT INTO FABRICANTE VALUES ('Comercializadora del Sureste','DIR-FABR-024');
INSERT INTO FABRICANTE VALUES ('Red Comercial Central','DIR-FABR-025');
INSERT INTO FABRICANTE VALUES ('Tools','DIR-FABR-026');
INSERT INTO FABRICANTE VALUES ('Rosca','DIR-FABR-027');
INSERT INTO FABRICANTE VALUES ('Gira','DIR-FABR-028');
INSERT INTO FABRICANTE VALUES ('Tornilla','DIR-FABR-029');
INSERT INTO FABRICANTE VALUES ('Tulco','DIR-FABR-030');
INSERT INTO FABRICANTE VALUES ('Yuca','DIR-FABR-031');
INSERT INTO FABRICANTE VALUES ('Fabri Mesa','DIR-FABR-032');
INSERT INTO FABRICANTE VALUES ('Gula','DIR-FABR-033');
INSERT INTO FABRICANTE VALUES ('Remos S.A de C.V.','DIR-FABR-034');
INSERT INTO FABRICANTE VALUES ('Nether','DIR-FABR-035');
INSERT INTO FABRICANTE VALUES ('Ender','DIR-FABR-036');
INSERT INTO FABRICANTE VALUES ('Mob','DIR-FABR-037');
INSERT INTO FABRICANTE VALUES ('Creeper','DIR-FABR-038');
INSERT INTO FABRICANTE VALUES ('Alpe','DIR-FABR-039');
INSERT INTO FABRICANTE VALUES ('Samsi','DIR-FABR-040');
INSERT INTO FABRICANTE VALUES ('Home Depot','DIR-FABR-041');
INSERT INTO FABRICANTE VALUES ('Gales','DIR-FABR-042');
INSERT INTO FABRICANTE VALUES ('Trine','DIR-FABR-043');
INSERT INTO FABRICANTE VALUES ('Escarbal','DIR-FABR-044');
INSERT INTO FABRICANTE VALUES ('Kitchen Factory','DIR-FABR-045');
INSERT INTO FABRICANTE VALUES ('Vento Fabric','DIR-FABR-046');
INSERT INTO FABRICANTE VALUES ('Jaguar de oro','DIR-FABR-047');
INSERT INTO FABRICANTE VALUES ('Koala','DIR-FABR-048');
INSERT INTO FABRICANTE VALUES ('Jurnal','DIR-FABR-049');
INSERT INTO FABRICANTE VALUES ('Tialma','DIR-FABR-050');


-- --------------
-- DATOS TELEFONOS_FABRICANTE
-- ----------------------------
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000514','Muebles García');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000524','Cocinas López');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000531','Diseños Rivera');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000542','Grupo Altavista');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000553','Comercial del Bajío');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000564','Distribuciones Nova');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000575','Suministros del Istmo');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000586','Logística Integral');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000597','Proveedora del Centro');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000608','Almacenes del Sur');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000619','Distribuidora Oriente');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000620','Grupo Sierra');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000631','Comercializadora del Valle');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000642','Red de Suministros');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000653','Distribuciones Capitalinas');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000664','Abastecedora Peninsular');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000675','Proveedora del Norte');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000686','Comercial Riviera');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000697','Distribuidora Metropolitana');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000708','Grupo Costero');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000719','Suministros del Golfo');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000720','Almacenes del Pacífico');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000731','Distribuciones Andinas');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000749','Comercializadora del Sureste');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5510000758','Red Comercial Central');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5515663957','Tools');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5521327156','Rosca');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5526990355','Gira');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5532653554','Tornilla');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5538316753','Tulco');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5543979952','Yuca');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5549643151','Fabri Mesa');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5555306350','Gula');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5560969549','Remos S.A de C.V.');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5566632748','Nether');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5572295947','Ender');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5577959146','Mob');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5583622345','Creeper');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5589285544','Alpe');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5594948743','Samsi');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5600611942','Home Depot');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5606275141','Gales');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5611938340','Trine');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5617601539','Escarbal');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5623264738','Kitchen Factory');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5628927937','Vento Fabric');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5634591136','Jaguar de oro');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5640254335','Koala');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5645917534','Jurnal');
INSERT INTO TELEFONOS_FABRICANTE VALUES ('5651580733','Tialma');




-- ---------------------
-- DATOS COCINA
-- ----------------------
INSERT INTO COCINA VALUES ('C0001');
INSERT INTO COCINA VALUES ('C0002');
INSERT INTO COCINA VALUES ('C0003');
INSERT INTO COCINA VALUES ('C0004');
INSERT INTO COCINA VALUES ('C0005');
INSERT INTO COCINA VALUES ('C0006');
INSERT INTO COCINA VALUES ('C0007');
INSERT INTO COCINA VALUES ('C0008');
INSERT INTO COCINA VALUES ('C0009');
INSERT INTO COCINA VALUES ('C0010');
INSERT INTO COCINA VALUES ('C0011');
INSERT INTO COCINA VALUES ('C0012');
INSERT INTO COCINA VALUES ('C0013');
INSERT INTO COCINA VALUES ('C0014');
INSERT INTO COCINA VALUES ('C0015');
INSERT INTO COCINA VALUES ('C0016');
INSERT INTO COCINA VALUES ('C0017');
INSERT INTO COCINA VALUES ('C0018');
INSERT INTO COCINA VALUES ('C0019');
INSERT INTO COCINA VALUES ('C0020');
INSERT INTO COCINA VALUES ('C0021');
INSERT INTO COCINA VALUES ('C0022');
INSERT INTO COCINA VALUES ('C0023');
INSERT INTO COCINA VALUES ('C0024');
INSERT INTO COCINA VALUES ('C0025');
INSERT INTO COCINA VALUES ('C0026');
INSERT INTO COCINA VALUES ('C0027');
INSERT INTO COCINA VALUES ('C0028');
INSERT INTO COCINA VALUES ('C0029');
INSERT INTO COCINA VALUES ('C0030');
INSERT INTO COCINA VALUES ('C0031');
INSERT INTO COCINA VALUES ('C0032');
INSERT INTO COCINA VALUES ('C0033');
INSERT INTO COCINA VALUES ('C0034');
INSERT INTO COCINA VALUES ('C0035');
INSERT INTO COCINA VALUES ('C0036');
INSERT INTO COCINA VALUES ('C0037');
INSERT INTO COCINA VALUES ('C0038');
INSERT INTO COCINA VALUES ('C0039');
INSERT INTO COCINA VALUES ('C0040');
INSERT INTO COCINA VALUES ('C0041');
INSERT INTO COCINA VALUES ('C0042');
INSERT INTO COCINA VALUES ('C0043');
INSERT INTO COCINA VALUES ('C0044');
INSERT INTO COCINA VALUES ('C0045');
INSERT INTO COCINA VALUES ('C0046');
INSERT INTO COCINA VALUES ('C0047');
INSERT INTO COCINA VALUES ('C0048');
INSERT INTO COCINA VALUES ('C0049');
INSERT INTO COCINA VALUES ('C0050');

-- -----------------------
-- DATOS MUEBLE
-- -----------------------
INSERT INTO MUEBLE VALUES ('M1101','Clásica','Blanco',1.20,0.80,0.60,779,'C0037','Muebles García ');
INSERT INTO MUEBLE VALUES ('M1102','Moderna','Negro',1.00,0.85,0.55,3494,'C0012','Cocinas López ');
INSERT INTO MUEBLE VALUES ('M1103','Vintage','Cerezo',1.10,0.75,0.60,3295,'C0044','Diseños Rivera');
INSERT INTO MUEBLE VALUES ('M1104','Rústica','Roble',1.50,0.90,0.70,1483,'C0008','Grupo Altavista');
INSERT INTO MUEBLE VALUES ('M1105','Minimalista','Gris',1.00,0.80,0.50,1646,'C0029','Comercial del Bajío');
INSERT INTO MUEBLE VALUES ('M1106','Industrial','Negro Mate',1.30,0.90,0.70,3473,'C0012','Muebles García  ');
INSERT INTO MUEBLE VALUES ('M1107','Nórdica','Blanco Mate',1.10,0.80,0.60,3111,'C0003','Distribuciones Nova  ');
INSERT INTO MUEBLE VALUES ('M1108','Contemporánea','Arena',1.25,0.85,0.65,2858,'C0041','Diseños Rivera  ');
INSERT INTO MUEBLE VALUES ('M1109','Italiana','Nogal',1.40,0.90,0.70,2562,'C0033','Suministros del Istmo  ');
INSERT INTO MUEBLE VALUES ('M1110','Escandinava','Gris Claro',1.00,0.75,0.55,2054,'C0018','Logística Integral  ');
INSERT INTO MUEBLE VALUES ('M1111','Minimalista','Negro',1.20,0.85,0.60,793,'C0020','Cocinas López  ');
INSERT INTO MUEBLE VALUES ('M1112','Vintage','Blanco',1.10,0.80,0.60,2841,'C0001','Proveedora del Centro  ');
INSERT INTO MUEBLE VALUES ('M1113','Rústica','Caoba',1.50,0.95,0.75,1630,'C0001','Almacenes del Sur  ');
INSERT INTO MUEBLE VALUES ('M1114','Industrial','Gris Grafito',1.35,0.90,0.70,1721,'C0047','Distribuidora Oriente  ');
INSERT INTO MUEBLE VALUES ('M1115','Moderna','Negro Satinado',1.00,0.80,0.55,672,'C0030','Grupo Sierra  ');
INSERT INTO MUEBLE VALUES ('M1116','Clásica','Blanco Hueso',1.10,0.85,0.65,1969,'C0026','Diseños Rivera  ');
INSERT INTO MUEBLE VALUES ('M1117','Contemporánea','Gris Arena',1.25,0.90,0.70,3500,'C0050','Comercializadora del Valle  ');
INSERT INTO MUEBLE VALUES ('M1118','Rústica','Pino',1.40,0.95,0.75,3160,'C0035','Red de Suministros  ');
INSERT INTO MUEBLE VALUES ('M1119','Italiana','Nogal Oscuro',1.45,0.90,0.70,1323,'C0010','Muebles García  ');
INSERT INTO MUEBLE VALUES ('M1120','Escandinava','Gris Claro',1.15,0.80,0.60,1654,'C0022','Abastecedora Peninsular  ');
INSERT INTO MUEBLE VALUES ('M1121','Minimalista','Negro Mate',1.20,0.85,0.60,1341,'C0006','Proveedora del Norte  ');
INSERT INTO MUEBLE VALUES ('M1122','Vintage','Cerezo',1.10,0.75,0.55,2935,'C0048','Comercial Riviera  ');
INSERT INTO MUEBLE VALUES ('M1123','Industrial','Gris Antracita',1.35,0.90,0.70,1022,'C0048','Diseños Rivera  ');
INSERT INTO MUEBLE VALUES ('M1124','Contemporánea','Arena',1.25,0.85,0.65,2587,'C0014','Grupo Costero  ');
INSERT INTO MUEBLE VALUES ('M1125','Moderna','Blanco Brillante',1.00,0.80,0.55,3094,'C0029','Cocinas López  ');
INSERT INTO MUEBLE VALUES ('M1126','Clásica','Marfil',1.15,0.85,0.6,2858,'C0004','Creeper');
INSERT INTO MUEBLE VALUES ('M1127','Moderna','Grafito',1.05,0.8,0.55,1360,'C0039','Gales');
INSERT INTO MUEBLE VALUES ('M1128','Vintage','Nogal Claro',1.12,0.78,0.58,568,'C0017','Kitchen Factory');
INSERT INTO MUEBLE VALUES ('M1129','Rústica','Encino',1.45,0.95,0.72,2663,'C0042','Koala');
INSERT INTO MUEBLE VALUES ('M1130','Minimalista','Blanco Mate',1,0.78,0.52,2883,'C0025','Fabri Mesa');
INSERT INTO MUEBLE VALUES ('M1131','Industrial','Acero Negro',1.32,0.88,0.7,3379,'C0009','Samsi');
INSERT INTO MUEBLE VALUES ('M1132','Nórdica','Hielo',1.08,0.82,0.6,1659,'C0009','Trine');
INSERT INTO MUEBLE VALUES ('M1133','Contemporánea','Terracota',1.27,0.87,0.68,2650,'C0031','Tulco');
INSERT INTO MUEBLE VALUES ('M1134','Italiana','Olmo',1.38,0.92,0.7,2658,'C0023','Remos S.A de C.V.');
INSERT INTO MUEBLE VALUES ('M1135','Escandinava','Arena Suave',1.12,0.79,0.57,2456,'C0040','Jaguar de oro');
INSERT INTO MUEBLE VALUES ('M1136','Clásica','Perla',1.18,0.82,0.63,2299,'C0040','Tools');
INSERT INTO MUEBLE VALUES ('M1137','Moderna','Plata',1.02,0.83,0.56,3183,'C0016','Nether');
INSERT INTO MUEBLE VALUES ('M1138','Vintage','Cedro',1.11,0.77,0.59,3027,'C0002','Yuca');
INSERT INTO MUEBLE VALUES ('M1139','Rústica','Abeto',1.48,0.93,0.74,2633,'C0002','Ender');
INSERT INTO MUEBLE VALUES ('M1140','Minimalista','Gris Perlado',1.03,0.8,0.5,679,'C0038','Home Depot');
INSERT INTO MUEBLE VALUES ('M1141','Industrial','Óxido Mate',1.34,0.91,0.69,1503,'C0038','Jurnal');
INSERT INTO MUEBLE VALUES ('M1142','Nórdica','Blanco Nevada',1.09,0.81,0.61,1508,'C0019','Mob');
INSERT INTO MUEBLE VALUES ('M1143','Contemporánea','Beige Arena',1.26,0.86,0.65,2628,'C0046','Gula');
INSERT INTO MUEBLE VALUES ('M1144','Italiana','Nogal Claro',1.42,0.94,0.71,1738,'C0034','Vento Fabric');
INSERT INTO MUEBLE VALUES ('M1145','Escandinava','Gris Hielo',1.14,0.82,0.58,3478,'C0013','Rosca');
INSERT INTO MUEBLE VALUES ('M1146','Clásica','Champaña',1.17,0.84,0.62,1555,'C0028','Escarbal');
INSERT INTO MUEBLE VALUES ('M1147','Moderna','Carbón',1.04,0.79,0.54,1202,'C0028','Alpe');
INSERT INTO MUEBLE VALUES ('M1148','Vintage','Roble Antiguo',1.13,0.76,0.6,1979,'C0049','Tialma');
INSERT INTO MUEBLE VALUES ('M1149','Industrial','Plomo Mate',1.36,0.9,0.7,1896,'C0045','Gira');
INSERT INTO MUEBLE VALUES ('M1150','Contemporánea','Trufa',1.28,0.88,0.66,2094,'C0007','Tornilla');
INSERT INTO MUEBLE VALUES ('M1151','Art Deco','Encino',1.31,1.05,0.6,3383,'C0031','Jaguar de oro');
INSERT INTO MUEBLE VALUES ('M1152','Barroco','Roble',1.21,0.62,0.65,1013,'C0022','Muebles García');
INSERT INTO MUEBLE VALUES ('M1153','Retro Futurista','Cedro',1.31,0.55,0.69,2228,'C0006','Ender');
INSERT INTO MUEBLE VALUES ('M1154','Colonial','Terracota',1.2,0.97,0.72,2597,'C0028','Fabri Mesa');
INSERT INTO MUEBLE VALUES ('M1155','Mediterráneo','Hielo',1.43,1.25,0.64,1149,'C0039','Proveedora del Centro');
INSERT INTO MUEBLE VALUES ('M1156','Bohemio','Champaña',1.35,0.85,0.56,1762,'C0042','Vento Fabric');
INSERT INTO MUEBLE VALUES ('M1157','Tropical','Caoba',1.35,1.22,0.6,1267,'C0010','Grupo Costero');
INSERT INTO MUEBLE VALUES ('M1158','Urbano','Nogal Oscuro',1.25,0.91,0.56,2152,'C0018','Cocinas López');
INSERT INTO MUEBLE VALUES ('M1159','Japonés','Trufa',1.35,0.61,0.67,1072,'C0009','Red de Suministros');
INSERT INTO MUEBLE VALUES ('M1160','Zen','Gris Antracita',1.24,0.86,0.57,1214,'C0008','Comercializadora del Valle');
INSERT INTO MUEBLE VALUES ('M1161','Wabi-Sabi','Carbón',1.41,1.13,0.56,2014,'C0020','Cocinas López');
INSERT INTO MUEBLE VALUES ('M1162','Oriental','Nogal',1.44,0.61,0.56,2367,'C0025','Mob');
INSERT INTO MUEBLE VALUES ('M1163','Francés Provincial','Terracota',1.29,0.51,0.7,597,'C0048','Distribuciones Nova');
INSERT INTO MUEBLE VALUES ('M1164','Inglés Tradicional','Nogal Oscuro',1.43,0.65,0.6,2129,'C0029','Gira');
INSERT INTO MUEBLE VALUES ('M1165','Glam','Acero Negro',1.42,1.03,0.62,1385,'C0033','Home Depot');
INSERT INTO MUEBLE VALUES ('M1166','Boho Chic','Carbón',1.35,1.28,0.62,1680,'C0026','Home Depot');
INSERT INTO MUEBLE VALUES ('M1167','Transicional','Nogal Claro',1.37,0.99,0.55,1515,'C0041','Diseños Rivera');
INSERT INTO MUEBLE VALUES ('M1168','Loft','Carbón',1.28,1.39,0.58,3082,'C0016','Tools');
INSERT INTO MUEBLE VALUES ('M1169','Farmhouse','Plomo Mate',1.36,1.10,0.70,2298,'C0047','Muebles García');
INSERT INTO MUEBLE VALUES ('M1170','Costero','Gris Grafito',1.29,0.68,0.63,1333,'C0007','Suministros del Istmo');
INSERT INTO MUEBLE VALUES ('M1171','Náutico','Nogal Oscuro',1.38,1.26,0.71,2477,'C0040','Tialma');
INSERT INTO MUEBLE VALUES ('M1172','Tropical Moderno','Olmo',1.41,1.22,0.61,792,'C0030','Distribuidora Oriente');
INSERT INTO MUEBLE VALUES ('M1173','Étnico','Pino',1.32,1.17,0.58,673,'C0048','Diseños Rivera');
INSERT INTO MUEBLE VALUES ('M1174','Ecléctico','Gris',1.27,1.13,0.57,1226,'C0001','Jurnal');
INSERT INTO MUEBLE VALUES ('M1175','Árabe','Negro',1.40,0.93,0.56,2791,'C0001','Home Depot');
INSERT INTO MUEBLE VALUES ('M1176','Marroquí','Nogal Oscuro',1.23,0.81,0.71,1183,'C0050','Diseños Rivera');
INSERT INTO MUEBLE VALUES ('M1177','Clásico Francés','Gris Claro',1.28,0.68,0.60,2043,'C0045','Koala');
INSERT INTO MUEBLE VALUES ('M1178','Victoriano','Gris Claro',1.35,0.86,0.72,2751,'C0017','Escarbal');
INSERT INTO MUEBLE VALUES ('M1179','Luis XV','Óxido Mate',1.34,0.98,0.62,2593,'C0007','Diseños Rivera');
INSERT INTO MUEBLE VALUES ('M1180','Luis XVI','Negro Mate',1.30,1.26,0.58,1963,'C0049','Tornilla');
INSERT INTO MUEBLE VALUES ('M1181','Rococó','Blanco',1.22,1.36,0.61,2341,'C0001','Nether');
INSERT INTO MUEBLE VALUES ('M1182','Neoclásico','Plata',1.45,0.59,0.58,1768,'C0007','Trine');
INSERT INTO MUEBLE VALUES ('M1183','Futurista','Terracota',1.28,0.57,0.66,1569,'C0007','Gales');
INSERT INTO MUEBLE VALUES ('M1184','High-Tech','Grafito',1.30,1.01,0.71,2707,'C0033','Remos S.A de C.V.');
INSERT INTO MUEBLE VALUES ('M1185','Paramétrico','Arena',1.22,1.17,0.67,2119,'C0013','Jaguar de oro');
INSERT INTO MUEBLE VALUES ('M1186','Orgánico','Trufa',1.39,1.36,0.69,3248,'C0033','Koala');
INSERT INTO MUEBLE VALUES ('M1187','Biofílico','Blanco Nevada',1.44,0.53,0.63,728,'C0014','Diseños Rivera');
INSERT INTO MUEBLE VALUES ('M1188','Artesanal','Gris Claro',1.26,1.08,0.68,883,'C0004','Samsi');
INSERT INTO MUEBLE VALUES ('M1189','Mexicano Colonial','Marfil',1.28,1.01,0.59,1291,'C0046','Diseños Rivera');
INSERT INTO MUEBLE VALUES ('M1190','Mexicano Contemporáneo','Pino',1.20,0.63,0.63,2949,'C0002','Grupo Sierra');
INSERT INTO MUEBLE VALUES ('M1191','Mexicano Artesanal','Nogal Oscuro',1.28,0.54,0.55,1835,'C0038','Muebles García');
INSERT INTO MUEBLE VALUES ('M1192','Mudéjar','Blanco Brillante',1.22,0.61,0.58,2719,'C0012','Abastecedora Peninsular');
INSERT INTO MUEBLE VALUES ('M1193','Andaluz','Arena Suave',1.44,0.62,0.67,1551,'C0001','Comercial del Bajío');
INSERT INTO MUEBLE VALUES ('M1194','Minimalismo Cálido','Negro Satinado',1.42,0.69,0.67,1879,'C0035','Alpe');
INSERT INTO MUEBLE VALUES ('M1195','Minimalismo Japonés','Pino',1.20,0.68,0.66,654,'C0029','Yuca');
INSERT INTO MUEBLE VALUES ('M1196','Mediterráneo Blanco','Beige Arena',1.33,0.56,0.68,3195,'C0007','Creeper');
INSERT INTO MUEBLE VALUES ('M1197','Provenzal','Carbón',1.22,0.99,0.64,3520,'C0034','Cocinas López');
INSERT INTO MUEBLE VALUES ('M1198','Shabby Chic','Pino',1.26,1.13,0.55,1027,'C0019','Logística Integral');
INSERT INTO MUEBLE VALUES ('M1199','Cottagecore','Gris Hielo',1.36,0.91,0.66,3335,'C0044','Muebles García');
INSERT INTO MUEBLE VALUES ('M1200','Prairie Style','Cerezo',1.22,0.52,0.60,1619,'C0023','Cocinas López');
INSERT INTO MUEBLE VALUES ('M1201','Norteamericano Tradicional','Encino',1.25,0.89,0.61,1565,'C0033','Cocinas López');
INSERT INTO MUEBLE VALUES ('M1202','Mountain Lodge','Roble',1.25,1.13,0.64,1788,'C0026','Tulco');
INSERT INTO MUEBLE VALUES ('M1203','Forestal','Cedro',1.38,0.91,0.60,3063,'C0012','Comercial Riviera');
INSERT INTO MUEBLE VALUES ('M1204','Alpino','Terracota',1.33,1.29,0.69,3449,'C0029','Muebles García');
INSERT INTO MUEBLE VALUES ('M1205','Montañés','Hielo',1.22,1.19,0.62,1612,'C0025','Ender');
INSERT INTO MUEBLE VALUES ('M1206','Vintage Industrial Light','Champaña',1.20,1.13,0.69,3134,'C0038','Distribuciones Nova');
INSERT INTO MUEBLE VALUES ('M1207','Industrial Moderno','Caoba',1.37,0.69,0.60,2944,'C0028','Tornilla');
INSERT INTO MUEBLE VALUES ('M1208','Industrial Cálido','Nogal Oscuro',1.31,0.94,0.63,904,'C0029','Creeper');
INSERT INTO MUEBLE VALUES ('M1209','Ethno Fusion','Trufa',1.26,0.87,0.62,2660,'C0008','Koala');
INSERT INTO MUEBLE VALUES ('M1210','Clásico Renovado','Gris Antracita',1.28,1.13,0.60,1455,'C0022','Logística Integral');
INSERT INTO MUEBLE VALUES ('M1211','Retro 70’s','Carbón',1.29,0.68,0.65,2738,'C0040','Gira');
INSERT INTO MUEBLE VALUES ('M1212','Retro 80’s','Nogal',1.39,1.09,0.63,1841,'C0007','Mob');
INSERT INTO MUEBLE VALUES ('M1213','Retro 90’s','Terracota',1.25,1.37,0.63,1315,'C0010','Jaguar de oro');
INSERT INTO MUEBLE VALUES ('M1214','Desértico','Nogal Oscuro',1.29,1.08,0.68,2285,'C0029','Muebles García');
INSERT INTO MUEBLE VALUES ('M1215','Safari Style','Acero Negro',1.29,1.20,0.67,2974,'C0001','Cocinas López');
INSERT INTO MUEBLE VALUES ('M1216','Zen Moderno','Carbón',1.22,1.34,0.55,617,'C0007','Muebles García');
INSERT INTO MUEBLE VALUES ('M1217','Japandi','Nogal Claro',1.32,0.94,0.60,1899,'C0048','Nether');
INSERT INTO MUEBLE VALUES ('M1218','Geométrico','Carbón',1.33,1.11,0.68,3044,'C0033','Almacenes del Sur');
INSERT INTO MUEBLE VALUES ('M1219','Monocromático','Plomo Mate',1.22,0.65,0.67,770,'C0046','Muebles García');
INSERT INTO MUEBLE VALUES ('M1220','Color Block','Gris Grafito',1.25,0.97,0.56,3109,'C0034','Diseños Rivera');
INSERT INTO MUEBLE VALUES ('M1221','Heritage Style','Nogal Oscuro',1.39,0.83,0.71,2457,'C0016','Home Depot');
INSERT INTO MUEBLE VALUES ('M1222','Rural Europeo','Olmo',1.39,0.55,0.6,772,'C0033','Home Depot');
INSERT INTO MUEBLE VALUES ('M1223','Escenográfico','Pino',1.38,0.57,0.56,2658,'C0007','Red de Suministros');
INSERT INTO MUEBLE VALUES ('M1224','Cinemático','Gris',1.34,1.38,0.56,3232,'C0004','Diseños Rivera');
INSERT INTO MUEBLE VALUES ('M1225','Boutique','Negro',1.33,0.96,0.56,1075,'C0049','Diseños Rivera');
INSERT INTO MUEBLE VALUES ('M1226','Arte Moderno','Nogal Oscuro',1.37,1.16,0.59,2650,'C0047','Cocinas López');
INSERT INTO MUEBLE VALUES ('M1227','Arte Contemporáneo','Gris Claro',1.32,1.37,0.68,2991,'C0017','Koala');
INSERT INTO MUEBLE VALUES ('M1228','Boho Natural','Gris Claro',1.23,1.07,0.61,683,'C0044','Escarbal');
INSERT INTO MUEBLE VALUES ('M1229','Boho Oscuro','Óxido Mate',1.4,0.91,0.55,2926,'C0007','Home Depot');
INSERT INTO MUEBLE VALUES ('M1230','Eco-Friendly','Negro Mate',1.45,0.88,0.7,1421,'C0007','Diseños Rivera');
INSERT INTO MUEBLE VALUES ('M1231','Verde Urbano','Blanco',1.43,1,0.66,2777,'C0050','Cocinas López');
INSERT INTO MUEBLE VALUES ('M1232','Neo-Rústico','Plata',1.32,1.05,0.67,1266,'C0040','Grupo Altavista');
INSERT INTO MUEBLE VALUES ('M1233','Neo-Art Deco','Terracota',1.34,0.55,0.66,1215,'C0048','Cocinas López');
INSERT INTO MUEBLE VALUES ('M1234','Postmoderno','Grafito',1.37,0.67,0.6,2364,'C0031','Diseños Rivera');
INSERT INTO MUEBLE VALUES ('M1235','Grunge Chic','Arena',1.26,1.02,0.6,710,'C0042','Cocinas López');
INSERT INTO MUEBLE VALUES ('M1236','Chic Urbano','Trufa',1.27,0.66,0.69,3317,'C0007','Gales');
INSERT INTO MUEBLE VALUES ('M1237','Elegancia Urbana','Blanco Nevada',1.26,0.87,0.6,2714,'C0001','Home Depot');
INSERT INTO MUEBLE VALUES ('M1238','Neo-Tradicional','Gris Claro',1.25,0.59,0.7,2332,'C0001','Rosca');
INSERT INTO MUEBLE VALUES ('M1239','Euro Chic','Marfil',1.34,1.07,0.55,578,'C0029','Koala');
INSERT INTO MUEBLE VALUES ('M1240','Casa de Campo Moderna','Pino',1.31,1.17,0.61,3258,'C0003','Jurnal');
INSERT INTO MUEBLE VALUES ('M1241','Antiguo Europeo','Nogal Oscuro',1.3,0.83,0.68,2879,'C0001','Yuca');
INSERT INTO MUEBLE VALUES ('M1242','Diseño Paramétrico Suave','Blanco Brillante',1.27,0.83,0.68,1231,'C0030','Kitchen Factory');
INSERT INTO MUEBLE VALUES ('M1243','Maximalista','Arena Suave',1.21,0.99,0.55,2106,'C0001','Muebles García');
INSERT INTO MUEBLE VALUES ('M1244','Cottage Moderno','Negro Satinado',1.2,0.67,0.6,938,'C0002','Grupo Costero');
INSERT INTO MUEBLE VALUES ('M1245','Oceanic Style','Pino',1.36,0.58,0.62,2491,'C0035','Jaguar de oro');
INSERT INTO MUEBLE VALUES ('M1246','Coral Style','Beige Arena',1.37,1.2,0.59,1061,'C0020','Proveedora del Norte');
INSERT INTO MUEBLE VALUES ('M1247','Fiesta Mexicana','Carbón',1.36,0.98,0.6,1723,'C0045','Jaguar de oro');
INSERT INTO MUEBLE VALUES ('M1248','Caribeño','Pino',1.22,0.59,0.59,1855,'C0007','Samsi');
INSERT INTO MUEBLE VALUES ('M1249','Colonial Moderno','Gris Hielo',1.28,0.95,0.62,2470,'C0040','Diseños Rivera');
INSERT INTO MUEBLE VALUES ('M1250','Clásico Modernizado','Cerezo',1.33,1.26,0.65,3514,'C0019','Proveedora del Centro');
INSERT INTO MUEBLE VALUES ('M1251','Artisanal Loft','Roble Antiguo',1.3,1.02,0.56,1101,'C0007','Tulco');
INSERT INTO MUEBLE VALUES ('M1252','Stone House Style','Encino',1.28,1.37,0.56,2104,'C0001','Almacenes del Sur');
INSERT INTO MUEBLE VALUES ('M1253','Granero Moderno','Pino',1.44,1.12,0.58,3373,'C0019','Proveedora del Centro');
INSERT INTO MUEBLE VALUES ('M1254','Byzantino','Pino',1.3,0.99,0.7,2207,'C0042','Alpe');
INSERT INTO MUEBLE VALUES ('M1255','Maya Contemporáneo','Grafito',1.4,0.87,0.57,3420,'C0009','Gira');
INSERT INTO MUEBLE VALUES ('M1256','Inca Moderno','Blanco Brillante',1.32,1.4,0.6,2426,'C0050','Abastecedora Peninsular');
INSERT INTO MUEBLE VALUES ('M1257','Cálido Mediterráneo','Negro Satinado',1.41,1.23,0.57,1866,'C0002','Abastecedora Peninsular');
INSERT INTO MUEBLE VALUES ('M1258','Sahariano','Negro Satinado',1.26,1.02,0.69,588,'C0033','Logística Integral');
INSERT INTO MUEBLE VALUES ('M1259','Nomad Style','Roble Antiguo',1.21,1.2,0.56,2883,'C0045','Remos S.A de C.V.');
INSERT INTO MUEBLE VALUES ('M1260','Safari Luxury','Arena Suave',1.3,0.59,0.59,1310,'C0013','Distribuidora Oriente');
INSERT INTO MUEBLE VALUES ('M1261','Urban Jungle','Cerezo',1.4,1.39,0.67,1522,'C0010','Proveedora del Norte');
INSERT INTO MUEBLE VALUES ('M1262','Botánico Moderno','Arena Suave',1.34,0.85,0.57,3361,'C0044','Gales');
INSERT INTO MUEBLE VALUES ('M1263','Organic Chic','Cerezo',1.32,1.09,0.68,1883,'C0029','Abastecedora Peninsular');
INSERT INTO MUEBLE VALUES ('M1264','Art House','Cerezo',1.43,1.37,0.68,2747,'C0049','Muebles García');
INSERT INTO MUEBLE VALUES ('M1265','Neo-Bohemio','Encino',1.32,0.93,0.68,618,'C0045','Koala');
INSERT INTO MUEBLE VALUES ('M1266','Estilo Hamptons','Carbón',1.41,1.3,0.69,2374,'C0013','Comercial del Bajío');
INSERT INTO MUEBLE VALUES ('M1267','Garden Style','Gris Grafito',1.22,0.99,0.62,2007,'C0006','Distribuciones Nova');
INSERT INTO MUEBLE VALUES ('M1268','Ocean Breeze','Encino',1.39,1.2,0.56,2232,'C0023','Comercializadora del Valle');
INSERT INTO MUEBLE VALUES ('M1269','Californiano','Negro Satinado',1.24,1.08,0.66,3245,'C0016','Grupo Altavista');
INSERT INTO MUEBLE VALUES ('M1270','Desert Modern','Blanco Nevada',1.29,0.97,0.55,2286,'C0013','Samsi');
INSERT INTO MUEBLE VALUES ('M1271','Oasis Style','Acero Negro',1.41,0.63,0.71,609,'C0003','Ender');
INSERT INTO MUEBLE VALUES ('M1272','Urban Warm','Nogal Oscuro',1.29,1.31,0.56,1248,'C0025','Tulco');
INSERT INTO MUEBLE VALUES ('M1273','Elemental Style','Roble Antiguo',1.21,0.88,0.7,2865,'C0016','Home Depot');
INSERT INTO MUEBLE VALUES ('M1274','Zen Orgánico','Plata',1.26,1.15,0.57,2426,'C0022','Grupo Costero');
INSERT INTO MUEBLE VALUES ('M1275','Retro Pop','Encino',1.38,0.55,0.67,2584,'C0047','Escarbal');
INSERT INTO MUEBLE VALUES ('M1276','Kitsch Moderno','Roble Antiguo',1.33,1.21,0.69,2894,'C0002','Alpe');
INSERT INTO MUEBLE VALUES ('M1277','Vintage Pastel','Gris',1.3,0.61,0.61,1416,'C0016','Gula');
INSERT INTO MUEBLE VALUES ('M1278','Art Revival','Negro Satinado',1.44,0.59,0.59,3466,'C0028','Cocinas López');
INSERT INTO MUEBLE VALUES ('M1279','Colonial Blanco','Plomo Mate',1.37,0.84,0.63,1152,'C0039','Alpe');
INSERT INTO MUEBLE VALUES ('M1280','Eco Rústico','Negro Satinado',1.28,0.83,0.6,3508,'C0038','Grupo Sierra');
INSERT INTO MUEBLE VALUES ('M1281','Bio Casa','Plata',1.4,0.88,0.65,1961,'C0012','Jaguar de oro');
INSERT INTO MUEBLE VALUES ('M1282','Greco Moderno','Perla',1.4,1.22,0.72,1834,'C0014','Comercial Riviera');
INSERT INTO MUEBLE VALUES ('M1283','Artesanal Norteño','Roble Antiguo',1.27,1.4,0.71,3165,'C0035','Creeper');
INSERT INTO MUEBLE VALUES ('M1284','Casa Adobe','Blanco Mate',1.36,0.56,0.62,2437,'C0017','Suministros del Istmo');
INSERT INTO MUEBLE VALUES ('M1285','Estilo Piedra Viva','Gris Perlado',1.41,0.69,0.66,1301,'C0030','Abastecedora Peninsular');
INSERT INTO MUEBLE VALUES ('M1286','Naturaleza Urbana','Negro Satinado',1.34,1.32,0.65,932,'C0003','Vento Fabric');

-- -------------------------------
-- DATOS ENCIMERA
-- ----------------------------------
INSERT INTO ENCIMERA VALUES ('Granito','M1214');
INSERT INTO ENCIMERA VALUES ('Silestone','M1153');
INSERT INTO ENCIMERA VALUES ('Madera maciza','M1177');
INSERT INTO ENCIMERA VALUES ('Corian','M1122');
INSERT INTO ENCIMERA VALUES ('Porcelánico','M1249');
INSERT INTO ENCIMERA VALUES ('Mármol blanco','M1183');
INSERT INTO ENCIMERA VALUES ('Aglomerado de cuarzo','M1270');
INSERT INTO ENCIMERA VALUES ('Acero inoxidable','M1206');
INSERT INTO ENCIMERA VALUES ('Laminado HPL','M1141');
INSERT INTO ENCIMERA VALUES ('Piedra sintética','M1264');
INSERT INTO ENCIMERA VALUES ('Cerámica técnica','M1252');
INSERT INTO ENCIMERA VALUES ('Basalto','M1195');
INSERT INTO ENCIMERA VALUES ('Dekton','M1209');
INSERT INTO ENCIMERA VALUES ('Bambú tratado','M1172');
INSERT INTO ENCIMERA VALUES ('Mármol negro','M1114');
INSERT INTO ENCIMERA VALUES ('Travertino','M1168');
INSERT INTO ENCIMERA VALUES ('Cuarcita natural','M1278');
INSERT INTO ENCIMERA VALUES ('Onix','M1210');
INSERT INTO ENCIMERA VALUES ('Terrazo','M1139');
INSERT INTO ENCIMERA VALUES ('Piedra caliza','M1187');
INSERT INTO ENCIMERA VALUES ('Arenisca','M1233');
INSERT INTO ENCIMERA VALUES ('Pizarra','M1129');
INSERT INTO ENCIMERA VALUES ('Limestone','M1159');
INSERT INTO ENCIMERA VALUES ('Esteatita (Soapstone)','M1272');
INSERT INTO ENCIMERA VALUES ('Aluminio cepillado','M1224');
INSERT INTO ENCIMERA VALUES ('Titanio anodizado','M1199');
INSERT INTO ENCIMERA VALUES ('Bronce patinado','M1202');
INSERT INTO ENCIMERA VALUES ('Latón pulido','M1180');
INSERT INTO ENCIMERA VALUES ('Cobre envejecido','M1147');
INSERT INTO ENCIMERA VALUES ('Microcemento','M1162');
INSERT INTO ENCIMERA VALUES ('Cemento pulido','M1256');
INSERT INTO ENCIMERA VALUES ('Mortero autonivelante','M1269');
INSERT INTO ENCIMERA VALUES ('Resina epóxica','M1217');
INSERT INTO ENCIMERA VALUES ('Poliuretano macizo','M1135');
INSERT INTO ENCIMERA VALUES ('PVC estructural','M1179');
INSERT INTO ENCIMERA VALUES ('Policarbonato sólido','M1150');
INSERT INTO ENCIMERA VALUES ('Metacrilato (PMMA)','M1238');
INSERT INTO ENCIMERA VALUES ('Fibra de vidrio','M1284');
INSERT INTO ENCIMERA VALUES ('Fibra de carbono','M1245');
INSERT INTO ENCIMERA VALUES ('Triplay de abedul','M1221');
INSERT INTO ENCIMERA VALUES ('Madera de nogal','M1262');
INSERT INTO ENCIMERA VALUES ('Madera de encino','M1143');
INSERT INTO ENCIMERA VALUES ('Madera de haya','M1165');
INSERT INTO ENCIMERA VALUES ('Madera de tzalam','M1189');
INSERT INTO ENCIMERA VALUES ('Madera de maple','M1203');
INSERT INTO ENCIMERA VALUES ('Madera de cerezo','M1118');

-- ----------------------------------------
-- DATOS BAJO
-- ---------------------------------------------
INSERT INTO BAJO VALUES (0.51,'M1107');
INSERT INTO BAJO VALUES (0.52,'M1111');
INSERT INTO BAJO VALUES (0.53,'M1119');
INSERT INTO BAJO VALUES (0.54,'M1125');
INSERT INTO BAJO VALUES (0.55,'M1130');
INSERT INTO BAJO VALUES (0.55,'M1136');
INSERT INTO BAJO VALUES (0.55,'M1144');
INSERT INTO BAJO VALUES (0.55,'M1149');
INSERT INTO BAJO VALUES (0.56,'M1154');
INSERT INTO BAJO VALUES (0.56,'M1157');
INSERT INTO BAJO VALUES (0.57,'M1161');
INSERT INTO BAJO VALUES (0.57,'M1166');
INSERT INTO BAJO VALUES (0.58,'M1170');
INSERT INTO BAJO VALUES (0.59,'M1174');
INSERT INTO BAJO VALUES (0.59,'M1181');
INSERT INTO BAJO VALUES (0.59,'M1186');
INSERT INTO BAJO VALUES (0.59,'M1190');
INSERT INTO BAJO VALUES (0.59,'M1194');
INSERT INTO BAJO VALUES (0.61,'M1198');
INSERT INTO BAJO VALUES (0.61,'M1204');
INSERT INTO BAJO VALUES (0.61,'M1207');
INSERT INTO BAJO VALUES (0.61,'M1211');
INSERT INTO BAJO VALUES (0.62,'M1216');
INSERT INTO BAJO VALUES (0.62,'M1220');
INSERT INTO BAJO VALUES (0.63,'M1226');
INSERT INTO BAJO VALUES (0.63,'M1229');
INSERT INTO BAJO VALUES (0.65,'M1232');
INSERT INTO BAJO VALUES (0.65,'M1237');
INSERT INTO BAJO VALUES (0.66,'M1242');
INSERT INTO BAJO VALUES (0.67,'M1247');
INSERT INTO BAJO VALUES (0.67,'M1250');
INSERT INTO BAJO VALUES (0.68,'M1254');
INSERT INTO BAJO VALUES (0.68,'M1257');
INSERT INTO BAJO VALUES (0.68,'M1261');
INSERT INTO BAJO VALUES (0.68,'M1266');
INSERT INTO BAJO VALUES (0.69,'M1271');
INSERT INTO BAJO VALUES (0.69,'M1274');
INSERT INTO BAJO VALUES (0.69,'M1276');
INSERT INTO BAJO VALUES (0.75,'M1280');
INSERT INTO BAJO VALUES (0.75,'M1283');
INSERT INTO BAJO VALUES (0.75,'M1285');
INSERT INTO BAJO VALUES (0.76,'M1121');
INSERT INTO BAJO VALUES (0.77,'M1138');
INSERT INTO BAJO VALUES (0.78,'M1151');
INSERT INTO BAJO VALUES (0.78,'M1176');
INSERT INTO BAJO VALUES (0.79,'M1244');

-- ---------------------------------
-- DATOS PANEL
-- --------------------------------
INSERT INTO PANEL VALUES ('M1103');
INSERT INTO PANEL VALUES ('M1106');
INSERT INTO PANEL VALUES ('M1110');
INSERT INTO PANEL VALUES ('M1112');
INSERT INTO PANEL VALUES ('M1115');
INSERT INTO PANEL VALUES ('M1117');
INSERT INTO PANEL VALUES ('M1120');
INSERT INTO PANEL VALUES ('M1123');
INSERT INTO PANEL VALUES ('M1127');
INSERT INTO PANEL VALUES ('M1131');
INSERT INTO PANEL VALUES ('M1134');
INSERT INTO PANEL VALUES ('M1140');
INSERT INTO PANEL VALUES ('M1146');
INSERT INTO PANEL VALUES ('M1152');
INSERT INTO PANEL VALUES ('M1156');
INSERT INTO PANEL VALUES ('M1160');
INSERT INTO PANEL VALUES ('M1164');
INSERT INTO PANEL VALUES ('M1169');
INSERT INTO PANEL VALUES ('M1171');
INSERT INTO PANEL VALUES ('M1175');
INSERT INTO PANEL VALUES ('M1182');
INSERT INTO PANEL VALUES ('M1184');
INSERT INTO PANEL VALUES ('M1188');
INSERT INTO PANEL VALUES ('M1191');
INSERT INTO PANEL VALUES ('M1193');
INSERT INTO PANEL VALUES ('M1197');
INSERT INTO PANEL VALUES ('M1200');
INSERT INTO PANEL VALUES ('M1205');
INSERT INTO PANEL VALUES ('M1208');
INSERT INTO PANEL VALUES ('M1212');
INSERT INTO PANEL VALUES ('M1215');
INSERT INTO PANEL VALUES ('M1219');
INSERT INTO PANEL VALUES ('M1223');
INSERT INTO PANEL VALUES ('M1227');
INSERT INTO PANEL VALUES ('M1231');
INSERT INTO PANEL VALUES ('M1234');
INSERT INTO PANEL VALUES ('M1239');
INSERT INTO PANEL VALUES ('M1241');
INSERT INTO PANEL VALUES ('M1251');
INSERT INTO PANEL VALUES ('M1253');
INSERT INTO PANEL VALUES ('M1258');
INSERT INTO PANEL VALUES ('M1263');
INSERT INTO PANEL VALUES ('M1265');
INSERT INTO PANEL VALUES ('M1273');
INSERT INTO PANEL VALUES ('M1279');
INSERT INTO PANEL VALUES ('M1281');

-- ------------------------
-- DATOS ALTO
-- ------------------------
INSERT INTO ALTO VALUES ('M1101');
INSERT INTO ALTO VALUES ('M1102');
INSERT INTO ALTO VALUES ('M1104');
INSERT INTO ALTO VALUES ('M1105');
INSERT INTO ALTO VALUES ('M1108');
INSERT INTO ALTO VALUES ('M1109');
INSERT INTO ALTO VALUES ('M1113');
INSERT INTO ALTO VALUES ('M1116');
INSERT INTO ALTO VALUES ('M1124');
INSERT INTO ALTO VALUES ('M1126');
INSERT INTO ALTO VALUES ('M1128');
INSERT INTO ALTO VALUES ('M1132');
INSERT INTO ALTO VALUES ('M1133');
INSERT INTO ALTO VALUES ('M1137');
INSERT INTO ALTO VALUES ('M1142');
INSERT INTO ALTO VALUES ('M1145');
INSERT INTO ALTO VALUES ('M1148');
INSERT INTO ALTO VALUES ('M1155');
INSERT INTO ALTO VALUES ('M1158');
INSERT INTO ALTO VALUES ('M1163');
INSERT INTO ALTO VALUES ('M1167');
INSERT INTO ALTO VALUES ('M1173');
INSERT INTO ALTO VALUES ('M1178');
INSERT INTO ALTO VALUES ('M1185');
INSERT INTO ALTO VALUES ('M1192');
INSERT INTO ALTO VALUES ('M1196');
INSERT INTO ALTO VALUES ('M1201');
INSERT INTO ALTO VALUES ('M1213');
INSERT INTO ALTO VALUES ('M1218');
INSERT INTO ALTO VALUES ('M1222');
INSERT INTO ALTO VALUES ('M1225');
INSERT INTO ALTO VALUES ('M1228');
INSERT INTO ALTO VALUES ('M1230');
INSERT INTO ALTO VALUES ('M1235');
INSERT INTO ALTO VALUES ('M1236');
INSERT INTO ALTO VALUES ('M1240');
INSERT INTO ALTO VALUES ('M1243');
INSERT INTO ALTO VALUES ('M1246');
INSERT INTO ALTO VALUES ('M1248');
INSERT INTO ALTO VALUES ('M1255');
INSERT INTO ALTO VALUES ('M1259');
INSERT INTO ALTO VALUES ('M1260');
INSERT INTO ALTO VALUES ('M1267');
INSERT INTO ALTO VALUES ('M1268');
INSERT INTO ALTO VALUES ('M1275');
INSERT INTO ALTO VALUES ('M1277');
INSERT INTO ALTO VALUES ('M1282');
INSERT INTO ALTO VALUES ('M1286');

-- -------------------------------
-- DATOS CLIENTE
-- ------------------------------
INSERT INTO CLIENTE VALUES ('R702','DIR-CLIE-001','5458836053','Metalúrgica Titanio');
INSERT INTO CLIENTE VALUES ('R703','DIR-CLIE-002','5875034668','InnovaWorks');
INSERT INTO CLIENTE VALUES ('R704','DIR-CLIE-003','4322535098','Metalúrgica Titanio');
INSERT INTO CLIENTE VALUES ('R705','DIR-CLIE-004','1188495181','Constructora Altavista');
INSERT INTO CLIENTE VALUES ('R706','DIR-CLIE-005','6434515333','Miguel Ortega');
INSERT INTO CLIENTE VALUES ('R707','DIR-CLIE-006','9420556109','Laura Sánchez');
INSERT INTO CLIENTE VALUES ('R708','DIR-CLIE-007','8166025032','Carlos Gómez');
INSERT INTO CLIENTE VALUES ('R709','DIR-CLIE-008','9219046621','Soluciones Delta');
INSERT INTO CLIENTE VALUES ('R710','DIR-CLIE-009','8400715364','Muebles Orion');
INSERT INTO CLIENTE VALUES ('R711','DIR-CLIE-010','2561286529','Metalúrgica Titanio');
INSERT INTO CLIENTE VALUES ('R712','DIR-CLIE-011','9554686211','Juan Pérez');
INSERT INTO CLIENTE VALUES ('R713','DIR-CLIE-012','7204079921','Ana Torres');
INSERT INTO CLIENTE VALUES ('R714','DIR-CLIE-013','5385199328','TechNova Solutions');
INSERT INTO CLIENTE VALUES ('R715','DIR-CLIE-014','1001526150','Luis Herrera');
INSERT INTO CLIENTE VALUES ('R716','DIR-CLIE-015','7596215155','Grupo Monteverde');
INSERT INTO CLIENTE VALUES ('R717','DIR-CLIE-016','9399951402','Soluciones Delta');
INSERT INTO CLIENTE VALUES ('R718','DIR-CLIE-017','5164769987','Soluciones Delta');
INSERT INTO CLIENTE VALUES ('R719','DIR-CLIE-018','4195945332','Metalúrgica Titanio');
INSERT INTO CLIENTE VALUES ('R720','DIR-CLIE-019','8884163346','Muebles Orion');
INSERT INTO CLIENTE VALUES ('R721','DIR-CLIE-020','7825970320','Ana Torres');
INSERT INTO CLIENTE VALUES ('R722','DIR-CLIE-021','6796228815','Laura Sánchez');
INSERT INTO CLIENTE VALUES ('R723','DIR-CLIE-022','7535182622','Metalúrgica Titanio');
INSERT INTO CLIENTE VALUES ('R724','DIR-CLIE-023','2584845280','Soluciones Delta');
INSERT INTO CLIENTE VALUES ('R725','DIR-CLIE-024','9102432937','Logística Horizonte');
INSERT INTO CLIENTE VALUES ('R726','DIR-CLIE-025','3169521169','Ana Torres');
INSERT INTO CLIENTE VALUES ('R727','DIR-CLIE-026','7872385235','Luis Herrera');
INSERT INTO CLIENTE VALUES ('R728','DIR-CLIE-027','7373555550','Juan Pérez');
INSERT INTO CLIENTE VALUES ('R729','DIR-CLIE-028','3726371184','Miguel Ortega');
INSERT INTO CLIENTE VALUES ('R730','DIR-CLIE-029','7273922823','Pedro Díaz');
INSERT INTO CLIENTE VALUES ('R731','DIR-CLIE-030','7701881929','María López');
INSERT INTO CLIENTE VALUES ('R732','DIR-CLIE-031','9655430127','Juan Pérez');
INSERT INTO CLIENTE VALUES ('R733','DIR-CLIE-032','8353439691','María López');
INSERT INTO CLIENTE VALUES ('R734','DIR-CLIE-033','3211985404','Carlos Gómez');
INSERT INTO CLIENTE VALUES ('R735','DIR-CLIE-034','6530455891','Juan Pérez');
INSERT INTO CLIENTE VALUES ('R736','DIR-CLIE-035','6791852280','María López');
INSERT INTO CLIENTE VALUES ('R737','DIR-CLIE-036','7701881929','María López');
INSERT INTO CLIENTE VALUES ('R738','DIR-CLIE-037','9655430127','Juan Pérez');
INSERT INTO CLIENTE VALUES ('R739','DIR-CLIE-038','6172453062','Elena Cruz');
INSERT INTO CLIENTE VALUES ('R740','DIR-CLIE-039','8295174306','Ana Torres');
INSERT INTO CLIENTE VALUES ('R741','DIR-CLIE-040','3164208579','Luis Herrera');
INSERT INTO CLIENTE VALUES ('R742','DIR-CLIE-041','5041632891','Laura Sánchez');
INSERT INTO CLIENTE VALUES ('R743','DIR-CLIE-042','7805142365','Sofía Ramírez');
INSERT INTO CLIENTE VALUES ('R744','DIR-CLIE-043','2651849307','Laura Sánchez');
INSERT INTO CLIENTE VALUES ('R745','DIR-CLIE-044','9027135460','Miguel Ortega');
INSERT INTO CLIENTE VALUES ('R746','DIR-CLIE-045','1286409753','Pedro Díaz');
INSERT INTO CLIENTE VALUES ('R747','DIR-CLIE-046','8412569070','Ana Torres');
INSERT INTO CLIENTE VALUES ('R748','DIR-CLIE-047','9176402531','Elena Cruz');
INSERT INTO CLIENTE VALUES ('R749','DIR-CLIE-048','7063519428','Luis Herrera');
INSERT INTO CLIENTE VALUES ('R750','DIR-CLIE-049','9342086159','Carlos Gómez');
INSERT INTO CLIENTE VALUES ('R751','DIR-CLIE-050','8260451793','Sofía Ramírez');



-- --------------------------
-- DATOS MONTADOR
-- -------------------------
INSERT INTO MONTADOR VALUES ('M3671','Cocinas Factory','DIR-MONT-001','2863509499');
INSERT INTO MONTADOR VALUES ('M3672','Cocinas Moderna','DIR-MONT-002','7994442884');
INSERT INTO MONTADOR VALUES ('M3673','Cocinas Prime','DIR-MONT-003','1791715053');
INSERT INTO MONTADOR VALUES ('M3674','Cocinas Total','DIR-MONT-004','3393359597');
INSERT INTO MONTADOR VALUES ('M3675','Diseño Avanza','DIR-MONT-005','7517531127');
INSERT INTO MONTADOR VALUES ('M3676','Diseño Creativa','DIR-MONT-006','7473406151');
INSERT INTO MONTADOR VALUES ('M3677','Diseño Premium','DIR-MONT-007','2421630270');
INSERT INTO MONTADOR VALUES ('M3678','Diseño Studio','DIR-MONT-008','2435116475');
INSERT INTO MONTADOR VALUES ('M3679','Diseño Total','DIR-MONT-009','3690919995');
INSERT INTO MONTADOR VALUES ('M3680','Encimeras Deluxe','DIR-MONT-010','4547561279');
INSERT INTO MONTADOR VALUES ('M3681','Encimeras Elite','DIR-MONT-011','8548580833');
INSERT INTO MONTADOR VALUES ('M3682','Encimeras Integral','DIR-MONT-012','3747864374');
INSERT INTO MONTADOR VALUES ('M3683','Encimeras Total','DIR-MONT-013','7707693285');
INSERT INTO MONTADOR VALUES ('M3684','Estudio Avanza','DIR-MONT-014','5529066999');
INSERT INTO MONTADOR VALUES ('M3685','Estudio Factory','DIR-MONT-015','3704884057');
INSERT INTO MONTADOR VALUES ('M3686','Estudio Plus','DIR-MONT-016','5044246325');
INSERT INTO MONTADOR VALUES ('M3687','Estudio Studio','DIR-MONT-017','7130410025');
INSERT INTO MONTADOR VALUES ('M3688','Estudio Total','DIR-MONT-018','8375241968');
INSERT INTO MONTADOR VALUES ('M3689','Fabricación Avanza','DIR-MONT-019','9220848007');
INSERT INTO MONTADOR VALUES ('M3690','Fabricación Factory','DIR-MONT-020','8190875402');
INSERT INTO MONTADOR VALUES ('M3691','Fabricación Plus','DIR-MONT-021','2097758070');
INSERT INTO MONTADOR VALUES ('M3692','Hogar Elite','DIR-MONT-022','2869379589');
INSERT INTO MONTADOR VALUES ('M3693','Hogar Factory','DIR-MONT-023','1586723281');
INSERT INTO MONTADOR VALUES ('M3694','Hogar Plus','DIR-MONT-024','9098307624');
INSERT INTO MONTADOR VALUES ('M3695','Hogar Prime','DIR-MONT-025','5762785466');
INSERT INTO MONTADOR VALUES ('M3696','Interiores Avanza','DIR-MONT-026','8829306287');
INSERT INTO MONTADOR VALUES ('M3697','Interiores Elite','DIR-MONT-027','3379089065');
INSERT INTO MONTADOR VALUES ('M3698','Interiores Express','DIR-MONT-028','5822640532');
INSERT INTO MONTADOR VALUES ('M3699','Interiores Master','DIR-MONT-029','9136897448');
INSERT INTO MONTADOR VALUES ('M3700','Interiores Moderna','DIR-MONT-030','1129396265');
INSERT INTO MONTADOR VALUES ('M3701','Kitchen Avanza','DIR-MONT-031','7283612090');
INSERT INTO MONTADOR VALUES ('M3702','Kitchen Deluxe','DIR-MONT-032','6196946243');
INSERT INTO MONTADOR VALUES ('M3703','Kitchen Express','DIR-MONT-033','7165184272');
INSERT INTO MONTADOR VALUES ('M3704','Kitchen Integral','DIR-MONT-034','3026449512');
INSERT INTO MONTADOR VALUES ('M3705','Kitchen Master','DIR-MONT-035','8731790630');
INSERT INTO MONTADOR VALUES ('M3706','Kitchen Plus','DIR-MONT-036','8077375110');
INSERT INTO MONTADOR VALUES ('M3707','Kitchen Premium','DIR-MONT-037','9215879042');
INSERT INTO MONTADOR VALUES ('M3708','Kitchen Prime','DIR-MONT-038','3976508402');
INSERT INTO MONTADOR VALUES ('M3709','Kitchen Studio','DIR-MONT-039','8625468047');
INSERT INTO MONTADOR VALUES ('M3710','Cocinas Atlas','DIR-MONT-040','9246153708');
INSERT INTO MONTADOR VALUES ('M3711','Montajes de Cocina Zenith','DIR-MONT-041','7159042638');
INSERT INTO MONTADOR VALUES ('M3712','Encimeras Vertex','DIR-MONT-042','8362715094');
INSERT INTO MONTADOR VALUES ('M3713','Kitchen Horizon','DIR-MONT-043','5179038462');
INSERT INTO MONTADOR VALUES ('M3714','HogarCocina Signature','DIR-MONT-044','2648901753');
INSERT INTO MONTADOR VALUES ('M3715','Estudio Encimeras Aurora','DIR-MONT-045','9031724685');
INSERT INTO MONTADOR VALUES ('M3716','Muebles de Cocina Boreal','DIR-MONT-046','6802143597');
INSERT INTO MONTADOR VALUES ('M3717','Interiores Cocina Vanguard','DIR-MONT-047','7912356408');
INSERT INTO MONTADOR VALUES ('M3718','Instalaciones Gourmet Line','DIR-MONT-048','6209357481');
INSERT INTO MONTADOR VALUES ('M3719','Cocina & Encimeras NorthBay','DIR-MONT-049','9586314072');
INSERT INTO MONTADOR VALUES ('M3720','Cocina Integral Horizonte','DIR-MONT-050','7543908621');



-- ----------------------
-- DATOS TRABAJA
-- ----------------------
INSERT INTO TRABAJA VALUES ('Distribuidora Santa Fe','Distribuidora Oriente');
INSERT INTO TRABAJA VALUES ('Almacenes del Desierto','Red de Suministros');
INSERT INTO TRABAJA VALUES ('Comercializadora dorada','Gales');
INSERT INTO TRABAJA VALUES ('Kitchen Ross','Distribuciones Nova');
INSERT INTO TRABAJA VALUES ('Proveedora Sierra','Yuca');
INSERT INTO TRABAJA VALUES ('Proveedora Sureña','Grupo Altavista');
INSERT INTO TRABAJA VALUES ('Comercializadora Norteña','Proveedora del Norte');
INSERT INTO TRABAJA VALUES ('Distribuidora del Altiplano','Nether');
INSERT INTO TRABAJA VALUES ('Salva','Home Depot');
INSERT INTO TRABAJA VALUES ('Rock Cocina','Gales');
INSERT INTO TRABAJA VALUES ('Proveedora Metropolitana','Diseños Rivera');
INSERT INTO TRABAJA VALUES ('Apple home','Distribuciones Nova');
INSERT INTO TRABAJA VALUES ('Salva','Red Comercial Central');
INSERT INTO TRABAJA VALUES ('Comercializadora dorada','Samsi');
INSERT INTO TRABAJA VALUES ('El Pariente','Almacenes del Sur');
INSERT INTO TRABAJA VALUES ('Comercializadora dorada','Rosca');
INSERT INTO TRABAJA VALUES ('Suministros del Sureste','Fabri Mesa');
INSERT INTO TRABAJA VALUES ('Red Comercial del Istmo','Home Depot');
INSERT INTO TRABAJA VALUES ('Abastecedora Golfo','Grupo Altavista');
INSERT INTO TRABAJA VALUES ('Salva','Samsi');
INSERT INTO TRABAJA VALUES ('Distribuidor Viva','Distribuidora Metropolitana');
INSERT INTO TRABAJA VALUES ('Apple home','Fabri Mesa');
INSERT INTO TRABAJA VALUES ('Distribuciones Laguneras','Jaguar de oro');
INSERT INTO TRABAJA VALUES ('Cocinas Daniel','Gira');
INSERT INTO TRABAJA VALUES ('Cocinas S.A. de C.V.','Escarbal');
INSERT INTO TRABAJA VALUES ('Distribuidora del Altiplano','Alpe');
INSERT INTO TRABAJA VALUES ('Salva','Tialma');
INSERT INTO TRABAJA VALUES ('Proveedora Sierra','Samsi');
INSERT INTO TRABAJA VALUES ('Mommy Kitchen','Gales');
INSERT INTO TRABAJA VALUES ('Mabe','Grupo Costero');
INSERT INTO TRABAJA VALUES ('Abastecedora Golfo','Proveedora del Norte');
INSERT INTO TRABAJA VALUES ('Salva','Trine');
INSERT INTO TRABAJA VALUES ('Distribuidora del Altiplano','Remos S.A de C.V.');
INSERT INTO TRABAJA VALUES ('Comercial Centro Bajío','Comercializadora del Valle');
INSERT INTO TRABAJA VALUES ('Samsung Home','Muebles García');
INSERT INTO TRABAJA VALUES ('Cocinas Daniel','Jurnal');
INSERT INTO TRABAJA VALUES ('Simi Cocina','Comercializadora del Sureste');
INSERT INTO TRABAJA VALUES ('Distribuciones Laguneras','Comercial del Bajío');
INSERT INTO TRABAJA VALUES ('Rock Cocina','Proveedora del Centro');
INSERT INTO TRABAJA VALUES ('Cocinas S.A. de C.V.','Cocinas López');
INSERT INTO TRABAJA VALUES ('Almacenes del Desierto','Tools');
INSERT INTO TRABAJA VALUES ('Comercializadora del Centro','Muebles García');
INSERT INTO TRABAJA VALUES ('Modern Family','Tornilla');
INSERT INTO TRABAJA VALUES ('Grupo Andina','Proveedora del Norte');
INSERT INTO TRABAJA VALUES ('Proveedora Sureña','Home Depot');
INSERT INTO TRABAJA VALUES ('Proveedora Sierra','Abastecedora Peninsular');
INSERT INTO TRABAJA VALUES ('Proveedora Sureña','Comercial del Bajío');
INSERT INTO TRABAJA VALUES ('Distribuidora Santa Fe','Jaguar de oro');
INSERT INTO TRABAJA VALUES ('Distribuidor Viva','Proveedora del Norte');

-- ---------------
-- DATOS COMPRA
-- ---------------
INSERT INTO COMPRA VALUES ('R708','C0001');
INSERT INTO COMPRA VALUES ('R730','C0002');
INSERT INTO COMPRA VALUES ('R746','C0003');
INSERT INTO COMPRA VALUES ('R703','C0004');
INSERT INTO COMPRA VALUES ('R716','C0005');
INSERT INTO COMPRA VALUES ('R713','C0006');
INSERT INTO COMPRA VALUES ('R729','C0007');
INSERT INTO COMPRA VALUES ('R745','C0008');
INSERT INTO COMPRA VALUES ('R741','C0009');
INSERT INTO COMPRA VALUES ('R707','C0010');
INSERT INTO COMPRA VALUES ('R746','C0011');
INSERT INTO COMPRA VALUES ('R709','C0012');
INSERT INTO COMPRA VALUES ('R712','C0013');
INSERT INTO COMPRA VALUES ('R713','C0014');
INSERT INTO COMPRA VALUES ('R750','C0015');
INSERT INTO COMPRA VALUES ('R722','C0016');
INSERT INTO COMPRA VALUES ('R743','C0017');
INSERT INTO COMPRA VALUES ('R709','C0018');
INSERT INTO COMPRA VALUES ('R722','C0019');
INSERT INTO COMPRA VALUES ('R705','C0020');
INSERT INTO COMPRA VALUES ('R718','C0021');
INSERT INTO COMPRA VALUES ('R726','C0022');
INSERT INTO COMPRA VALUES ('R707','C0023');
INSERT INTO COMPRA VALUES ('R720','C0024');
INSERT INTO COMPRA VALUES ('R724','C0025');
INSERT INTO COMPRA VALUES ('R732','C0026');
INSERT INTO COMPRA VALUES ('R735','C0027');
INSERT INTO COMPRA VALUES ('R707','C0028');
INSERT INTO COMPRA VALUES ('R746','C0029');
INSERT INTO COMPRA VALUES ('R746','C0030');
INSERT INTO COMPRA VALUES ('R724','C0031');
INSERT INTO COMPRA VALUES ('R704','C0032');
INSERT INTO COMPRA VALUES ('R711','C0033');
INSERT INTO COMPRA VALUES ('R741','C0034');
INSERT INTO COMPRA VALUES ('R728','C0035');
INSERT INTO COMPRA VALUES ('R730','C0036');
INSERT INTO COMPRA VALUES ('R751','C0037');
INSERT INTO COMPRA VALUES ('R705','C0038');
INSERT INTO COMPRA VALUES ('R722','C0039');
INSERT INTO COMPRA VALUES ('R741','C0040');
INSERT INTO COMPRA VALUES ('R703','C0041');
INSERT INTO COMPRA VALUES ('R713','C0042');
INSERT INTO COMPRA VALUES ('R741','C0043');
INSERT INTO COMPRA VALUES ('R717','C0044');
INSERT INTO COMPRA VALUES ('R736','C0045');
INSERT INTO COMPRA VALUES ('R709','C0046');
INSERT INTO COMPRA VALUES ('R742','C0047');
INSERT INTO COMPRA VALUES ('R710','C0048');
INSERT INTO COMPRA VALUES ('R710','C0049');
INSERT INTO COMPRA VALUES ('R746','C0050');

-- ------------------------
-- DATOS MONTA
-- -----------------------
INSERT INTO MONTA VALUES ('M3699','C0001');
INSERT INTO MONTA VALUES ('M3709','C0002');
INSERT INTO MONTA VALUES ('M3682','C0003');
INSERT INTO MONTA VALUES ('M3702','C0004');
INSERT INTO MONTA VALUES ('M3699','C0005');
INSERT INTO MONTA VALUES ('M3688','C0006');
INSERT INTO MONTA VALUES ('M3710','C0007');
INSERT INTO MONTA VALUES ('M3699','C0008');
INSERT INTO MONTA VALUES ('M3703','C0009');
INSERT INTO MONTA VALUES ('M3695','C0010');
INSERT INTO MONTA VALUES ('M3699','C0011');
INSERT INTO MONTA VALUES ('M3701','C0012');
INSERT INTO MONTA VALUES ('M3689','C0013');
INSERT INTO MONTA VALUES ('M3715','C0014');
INSERT INTO MONTA VALUES ('M3677','C0015');
INSERT INTO MONTA VALUES ('M3681','C0016');
INSERT INTO MONTA VALUES ('M3707','C0017');
INSERT INTO MONTA VALUES ('M3682','C0018');
INSERT INTO MONTA VALUES ('M3680','C0019');
INSERT INTO MONTA VALUES ('M3707','C0020');
INSERT INTO MONTA VALUES ('M3710','C0021');
INSERT INTO MONTA VALUES ('M3700','C0022');
INSERT INTO MONTA VALUES ('M3674','C0023');
INSERT INTO MONTA VALUES ('M3713','C0024');
INSERT INTO MONTA VALUES ('M3705','C0025');
INSERT INTO MONTA VALUES ('M3705','C0026');
INSERT INTO MONTA VALUES ('M3720','C0027');
INSERT INTO MONTA VALUES ('M3704','C0028');
INSERT INTO MONTA VALUES ('M3704','C0029');
INSERT INTO MONTA VALUES ('M3699','C0030');
INSERT INTO MONTA VALUES ('M3681','C0031');
INSERT INTO MONTA VALUES ('M3705','C0032');
INSERT INTO MONTA VALUES ('M3691','C0033');
INSERT INTO MONTA VALUES ('M3681','C0034');
INSERT INTO MONTA VALUES ('M3685','C0035');
INSERT INTO MONTA VALUES ('M3688','C0036');
INSERT INTO MONTA VALUES ('M3715','C0037');
INSERT INTO MONTA VALUES ('M3682','C0038');
INSERT INTO MONTA VALUES ('M3687','C0039');
INSERT INTO MONTA VALUES ('M3682','C0040');
INSERT INTO MONTA VALUES ('M3714','C0041');
INSERT INTO MONTA VALUES ('M3676','C0042');
INSERT INTO MONTA VALUES ('M3673','C0043');
INSERT INTO MONTA VALUES ('M3712','C0044');
INSERT INTO MONTA VALUES ('M3704','C0045');
INSERT INTO MONTA VALUES ('M3712','C0046');
INSERT INTO MONTA VALUES ('M3681','C0047');
INSERT INTO MONTA VALUES ('M3705','C0048');
INSERT INTO MONTA VALUES ('M3682','C0049');
INSERT INTO MONTA VALUES ('M3710','C0050');

-- ------------------
-- DATOS VENDE
-- ----------------------
INSERT INTO VENDE VALUES ('2025-01-27','Proveedora Sierra','C0037');
INSERT INTO VENDE VALUES ('2025-05-18','Distribuciones del Valle','C0014');
INSERT INTO VENDE VALUES ('2025-02-14','Apple home','C0008');
INSERT INTO VENDE VALUES ('2025-07-28','Comercializadora Norteña','C0029');
INSERT INTO VENDE VALUES ('2025-05-17','Salva','C0046');
INSERT INTO VENDE VALUES ('2025-02-25','Almacenes del Desierto','C0019');
INSERT INTO VENDE VALUES ('2025-01-20','Proveedora Sierra','C0031');
INSERT INTO VENDE VALUES ('2025-07-14','Amazon Home','C0003');
INSERT INTO VENDE VALUES ('2025-10-02','Comercial Centro Bajío','C0041');
INSERT INTO VENDE VALUES ('2025-10-15','Proveedora Sierra','C0027');
INSERT INTO VENDE VALUES ('2025-06-20','Distribuidora Santa Fe','C0034');
INSERT INTO VENDE VALUES ('2025-06-24','Rock Cocina','C0002');
INSERT INTO VENDE VALUES ('2025-01-27','Mabe','C0016');
INSERT INTO VENDE VALUES ('2025-03-23','Distribuciones Laguneras','C0045');
INSERT INTO VENDE VALUES ('2025-03-11','Proveedora Sierra','C0022');
INSERT INTO VENDE VALUES ('2025-06-22','Cocinas Daniel','C0006');
INSERT INTO VENDE VALUES ('2025-10-15','Comercializadora dorada','C0039');
INSERT INTO VENDE VALUES ('2025-06-20','Red Comercial del Istmo','C0049');
INSERT INTO VENDE VALUES ('2025-12-26','Proveedora Sierra','C0011');
INSERT INTO VENDE VALUES ('2025-05-06','Kitchen Ross','C0026');
INSERT INTO VENDE VALUES ('2025-03-25','Grupo Andina','C0030');
INSERT INTO VENDE VALUES ('2025-01-01','Proveedora Sierra','C0023');
INSERT INTO VENDE VALUES ('2025-08-12','Mommy Kitchen','C0007');
INSERT INTO VENDE VALUES ('2025-02-14','Abastecedora Golfo','C0013');
INSERT INTO VENDE VALUES ('2025-11-02','Salva','C0042');
INSERT INTO VENDE VALUES ('2025-07-13','Proveedora Sierra','C0001');
INSERT INTO VENDE VALUES ('2025-02-05','WorkHome','C0036');
INSERT INTO VENDE VALUES ('2025-01-04','Proveedora Metropolitana','C0044');
INSERT INTO VENDE VALUES ('2025-06-11','Proveedora Sierra','C0018');
INSERT INTO VENDE VALUES ('2025-08-18','Distribuidor Viva','C0028');
INSERT INTO VENDE VALUES ('2025-02-22','Audi Home','C0047');
INSERT INTO VENDE VALUES ('2025-01-23','Proveedora Sierra','C0032');
INSERT INTO VENDE VALUES ('2025-02-17','Cocinas S.A. de C.V.','C0050');
INSERT INTO VENDE VALUES ('2025-12-08','El Pariente','C0009');
INSERT INTO VENDE VALUES ('2025-03-14','Proveedora Sierra','C0021');
INSERT INTO VENDE VALUES ('2025-03-06','Sky Kitchen','C0040');
INSERT INTO VENDE VALUES ('2025-01-11','Samsung Home','C0017');
INSERT INTO VENDE VALUES ('2025-05-30','Proveedora Sierra','C0038');
INSERT INTO VENDE VALUES ('2025-08-09','Dos hermanos','C0010');
INSERT INTO VENDE VALUES ('2025-10-21','Fabrica de cocinas S.A. de C.V.','C0025');
INSERT INTO VENDE VALUES ('2025-09-02','Proveedora Sierra','C0035');
INSERT INTO VENDE VALUES ('2025-05-16','Distribuidora del Altiplano','C0005');
INSERT INTO VENDE VALUES ('2025-08-29','Simi Cocina','C0043');
INSERT INTO VENDE VALUES ('2025-01-19','Proveedora Sierra','C0012');
INSERT INTO VENDE VALUES ('2025-06-06','Redmi Cook','C0033');
INSERT INTO VENDE VALUES ('2025-06-25','Modern Family','C0024');
INSERT INTO VENDE VALUES ('2025-09-25','Proveedora Sierra','C0048');
INSERT INTO VENDE VALUES ('2025-09-05','Belanova','C0015');
INSERT INTO VENDE VALUES ('2025-04-16','Proveedora Sierra','C0004');
INSERT INTO VENDE VALUES ('2025-11-08','Proveedora Sierra','C0020');

-- ----------------
-- DATOS CEDE
-- ----------------

INSERT INTO CEDE VALUES ('Distribuciones del Valle','Comercializadora Norteña','C0034');
INSERT INTO CEDE VALUES ('Comercializadora Norteña','Abastecedora del Pacífico','C0016');
INSERT INTO CEDE VALUES ('Abastecedora del Pacífico','Grupo Andina','C0042');
INSERT INTO CEDE VALUES ('Grupo Andina','Distribuidora Santa Fe','C0003');
INSERT INTO CEDE VALUES ('Distribuidora Santa Fe','Comercializadora del Centro','C0028');
INSERT INTO CEDE VALUES ('Comercializadora del Centro','Suministros del Sureste','C0009');
INSERT INTO CEDE VALUES ('Suministros del Sureste','Distribuciones Bajío','C0039');
INSERT INTO CEDE VALUES ('Distribuciones Bajío','Logística Riviera','C0021');
INSERT INTO CEDE VALUES ('Logística Riviera','Alianza Comercial del Norte','C0006');
INSERT INTO CEDE VALUES ('Alianza Comercial del Norte','Abastecedora Sierra Madre','C0044');
INSERT INTO CEDE VALUES ('Comercializadora Peninsular','Proveedora Metropolitana','C0019');
INSERT INTO CEDE VALUES ('Distribuciones Laguneras','Distribuidora del Altiplano','C0036');
INSERT INTO CEDE VALUES ('Proveedora Sureña','Suministros Frontera','C0024');
INSERT INTO CEDE VALUES ('Kitchen Ross','Grupo Occidente','C0012');
INSERT INTO CEDE VALUES ('El Pariente','Abastecedora Golfo','C0049');
INSERT INTO CEDE VALUES ('Rock Cocina','Distribuciones Laguneras','C0002');
INSERT INTO CEDE VALUES ('Cocinas Daniel','Proveedora Sureña','C0030');
INSERT INTO CEDE VALUES ('Sky Kitchen','Comercial Centro Bajío','C0027');
INSERT INTO CEDE VALUES ('Mabe','Suministros Capitalinos','C0015');
INSERT INTO CEDE VALUES ('Proveedora Metropolitana','Almacenes del Desierto','C0007');
INSERT INTO CEDE VALUES ('Distribuidora del Altiplano','Distribuidora Costa del Pacífico','C0020');
INSERT INTO CEDE VALUES ('Distribuciones Bajío','Proveedora Sierra','C0041');
INSERT INTO CEDE VALUES ('Red Comercial del Istmo','Cocinas S.A. de C.V.','C0035');
INSERT INTO CEDE VALUES ('Cocinas S.A. de C.V.','Mabe','C0001');
INSERT INTO CEDE VALUES ('Belanova','Kitchen Ross','C0029');
INSERT INTO CEDE VALUES ('Cocinas Daniel','Mommy Kitchen','C0011');
INSERT INTO CEDE VALUES ('Amazon Home','Dinner','C0043');
INSERT INTO CEDE VALUES ('Proveedora Sierra','Comercializadora Dorada','C0005');
INSERT INTO CEDE VALUES ('Sky Kitchen','El Dorado','C0048');
INSERT INTO CEDE VALUES ('Fabrica de Cocinas S.A. de C.V.','El Pariente','C0033');
INSERT INTO CEDE VALUES ('Samsung Home','Dos Hermanos','C0017');
INSERT INTO CEDE VALUES ('Simi Cocina','Cocinas Daniel','C0026');
INSERT INTO CEDE VALUES ('Comercial Centro Bajío','Samsung Home','C0032');
INSERT INTO CEDE VALUES ('Mommy Kitchen','WorkHome','C0045');
INSERT INTO CEDE VALUES ('Proveedora Sierra','Belanova','C0014');
INSERT INTO CEDE VALUES ('El Dorado','Distribuidora Agnes','C0008');
INSERT INTO CEDE VALUES ('Suministros Capitalinos','Apple Home','C0031');
INSERT INTO CEDE VALUES ('Rock Cocina','Distribuidor Viva','C0022');
INSERT INTO CEDE VALUES ('Distribuidora Agnes','Salva','C0046');
INSERT INTO CEDE VALUES ('Abastecedora Golfo','Modern Family','C0013');
INSERT INTO CEDE VALUES ('Sky Kitchen','Rock Cocina','C0023');
INSERT INTO CEDE VALUES ('WorkHome','Fabrica de Cocinas S.A. de C.V.','C0037');
INSERT INTO CEDE VALUES ('Dinner','Simi Cocina','C0050');
INSERT INTO CEDE VALUES ('Redmi Cook','Audi Home','C0010');
INSERT INTO CEDE VALUES ('Distribuidor Viva','Sky Kitchen','C0025');
INSERT INTO CEDE VALUES ('Audi Home','Amazon Home','C0040');
INSERT INTO CEDE VALUES ('Dinner','Simi Cocina','C0047');
INSERT INTO CEDE VALUES ('Redmi Cook','Redmi Cook','C0038');
INSERT INTO CEDE VALUES ('Distribuidor Viva','Audi Home','C0004');
INSERT INTO CEDE VALUES ('Audi Home','Sky Kitchen','C0049');




SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
