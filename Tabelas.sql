CREATE DATABASE hotel_db;
use hotel_db;
create table hospede(
id_hospede int AUTO_INCREMENT PRIMARY key ,
nome varchar(30) not null,
email varchar(50),
cpf char (14) not null,
telefone char(20),
endereco varchar(100),
data_nascimento date
);
use hotel_db;
CREATE TABLE quarto (
    id_quarto INT AUTO_INCREMENT PRIMARY KEY,
    numero INT NOT NULL,
    capacidade INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    valor_diaria DECIMAL(10,2) NOT NULL,
    tipo VARCHAR(30) NOT NULL
);

use hotel_db;
 CREATE TABLE reserva (
    id_reserva INT AUTO_INCREMENT PRIMARY KEY,
    id_hospede INT NOT NULL,
    id_quarto INT NOT NULL,
    data_entrada DATE NOT NULL,
    data_saida DATE NOT NULL,
    status VARCHAR(20) NOT NULL,

    FOREIGN KEY (id_hospede) REFERENCES hospede(id_hospede),
    FOREIGN KEY (id_quarto) REFERENCES quarto(id_quarto)
);
// Grupo: Otávio Augusto, Jorge Guilherme, Wyllians Emanuel, Elienai Ferreira, Luana Gomes e Felipe Gabriel.
