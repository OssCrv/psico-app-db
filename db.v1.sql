DROP SCHEMA IF EXISTS psico_app;

CREATE SCHEMA IF NOT EXISTS psico_app;

USE psico_app;

CREATE TABLE IF NOT EXISTS users(
    id_user INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR (50) NOT NULL,
    pass VARCHAR (255) NOT NULL,
    first_name VARCHAR (100),
    last_name VARCHAR (100),
    doc_type ENUM('CC', 'TI', 'CE') NOT NULL DEFAULT 'CC',
    document VARCHAR(100),
    professional_card BOOLEAN DEFAULT false,
    email VARCHAR (100),
    telephone VARCHAR(100),
    is_active BOOLEAN DEFAULT true,
    rol ENUM('ADMIN', 'USUARIO', 'TERAPEUTA', 'PACIENTE') NOT NULL DEFAULT 'USUARIO'
);

CREATE TABLE IF NOT EXISTS buildings(
    id_building INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    owners_name VARCHAR(100),
    buildings_address VARCHAR(200),
    buildings_name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS facilities(
    id_facility INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    room_number VARCHAR(100),
    fk_building INT,
    FOREIGN KEY (fk_building) REFERENCES buildings (id_building)
);

CREATE TABLE IF NOT EXISTS reservations(
    id_reservation INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    reservation_date DATETIME,
    date_creation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_update TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    fk_facility INT NOT NULL,
    fk_therapist INT NOT NULL,
    FOREIGN KEY (fk_facility) REFERENCES facilities (id_facility),
    FOREIGN KEY (fk_therapist) REFERENCES users (id_user)
);


-- Datos de prueba
INSERT INTO users (username, pass, first_name, last_name, doc_type, document,
                    professional_card, email, telephone, rol)
                    VALUES  ("Admin", "$2a$08$PFTKXuVahN/xFyuPVJ48lu7tiUk/l.zpsWMaAR/ykjSLdVGSyT88a", "Admin", " X", "CC", "1010100100", 0, "admin@prueba.com", " (4) 589 93 84" ,"ADMIN"),
                            ("Maira", "$2a$08$PFTKXuVahN/xFyuPVJ48lu7tiUk/l.zpsWMaAR/ykjSLdVGSyT88a", "Maira Alejandra", "González", "CC", "1010100101", 1, "maira@prueba.com", " " ,"TERAPEUTA");

INSERT INTO buildings (owners_name, buildings_address, buildings_name) VALUES ("Ricardo Escobar", "Cl. 49b #64b - 96 int 202, Medellín, Antioquia","El Psicotaller");

INSERT INTO facilities (room_number, fk_building) VALUES    ("Consultorio 1", 1),
                                                            ("Consultorio 2", 1),
                                                            ("Consultorio 3", 1),
                                                            ("Consultorio 4", 1);

INSERT INTO reservations (reservation_date, fk_facility, fk_therapist) VALUES   ("2022-04-25 08:00:00", 1, 2),
                                                                                ("2022-04-25 10:00:00", 1, 2),
                                                                                ("2022-04-25 12:00:00", 3, 2),
                                                                                ("2022-04-25 14:00:00", 4, 2),
                                                                                ("2022-04-26 14:00:00", 1, 2),
                                                                                ("2022-04-26 16:00:00", 2, 2);

-- Consultas
SELECT * FROM users;
SELECT * FROM buildings;
SELECT * FROM facilities;
SELECT * FROM reservations;

DESCRIBE users;
DESCRIBE buildings;
DESCRIBE facilities;
DESCRIBE reservations;