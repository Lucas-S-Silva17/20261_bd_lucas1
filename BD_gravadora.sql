create database gravadora;

use gravadora;

create table tb_gravadora(
cd_gravadora int primary key,
nm_gravadora varchar(60),
ds_endereço varchar(60),
ds_telefone varchar(20),
nm_contato varchar(20),
ds_url varchar(60)
);

create table tb_categoria(
cd_categoria int primary key,
vl_menor_preco decimal(14,2),
vl_maior_preco decimal(14,2)
);

create table tb_autor(
cd_autor int primary key,
nm_autor varchar(60)
);

create table tb_musica(
cd_musica int primary key,
nm_musica varchar(60),
hr_duracao decimal (6,3)
);

create table tb_cd(
cd_cd int primary key,
id_gravadora int,
nm_cd varchar(60),
vl_preco_venda decimal(14,2),
dt_lancamento date,
cd_indicado int,
foreign key (id_gravadora) references tb_gravadora (cd_gravadora),
foreign key (cd_indicado) references tb_cd (cd_cd)
);

create table tb_faixa(
id_cd int,
id_musica int,
nr_numero_faixa int,
primary key (id_cd, id_musica),
foreign key (id_cd) references tb_cd (cd_cd),
foreign key (id_musica) references tb_musica (cd_musica)
);

create table tb_musica_autor(
id_musica int,
id_autor int,
primary key (id_autor, id_musica),
foreign key (id_autor) references tb_autor (cd_autor),
foreign key (id_musica) references tb_musica (cd_musica)
);

