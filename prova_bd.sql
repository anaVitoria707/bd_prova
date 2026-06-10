create table cliente (
	cpf bigint(11) primary key,
    nome varchar(45) not null,
    telefone bigint(11) not null,
    email varchar(60),
    cidade varchar(60)
);

create table endereco (
	id_Endereco int auto_increment primary key,
    bairro varchar(45) not null,
    rua varchar(60) not null,
    numero int not null,
    referencia text,
    cpf_Cliente bigint(11),
    foreign key (cpf_Cliente) references cliente(cpf)
);

create table categoria (
	id_Categoria int auto_increment primary key,
	tipo varchar(45) not null,
    descricao varchar(90)
); 

create table pizza (
	numero_Cardapio int auto_increment primary key,
    nome varchar(45) not null,
    sabor varchar(80) not null,
    tamanho varchar(20) not null,
    preco decimal(8.2) not null,
    id_Categoria int,
    foreign key (id_Categoria) references categoria(id_Categoria)
);

create table pedido (
	cod_Pedido int auto_increment primary key,
    quantidade int not null,
    restricoes_Cliente varchar(60),
    status_Pedido varchar(20) not null,
    data_Pedido date,
    cpf_Cliente bigint(11),
    id_Pizza int,
    foreign key (cpf_Cliente) references cliente(cpf),
    foreign key (id_Pizza) references pizza(numero_Cardapio)
);

drop table pedido;

insert into categoria (tipo, descricao) values
	('Tradicional', 'Pizzas clássicas do cardápio'),
	('Especial', 'Pizzas premium com ingredientes diferenciados'),
    ('Doce', 'Pizzas com recheio doce');
    
select * from categoria;

insert into cliente (cpf, nome, telefone, email, cidade) values
	(12345678911, 'Bruno Lima', 499911224, 'bruno@gmail.com', 'Caçador'),
	(12345678912, 'Carla Melo', 499911225, 'carla@gmail.com', 'Fraiburgo'),
	(12345678913, 'Diego Costa', 499911226, 'diego@gmail.com', 'Videira');

select * from cliente;

insert into endereco (bairro, rua, numero, cpf_Cliente) values
	('São Cristóvão', 'Av. Brasil', 456, 12345678911),
	('Centro', 'Rua XV de Novembro', 789, 12345678912),
	('Vila Nova', 'Rua tiradentes', 321, 12345678913);

select * from endereco;

insert into pizza (nome, sabor, tamanho, preco, id_Categoria) values
	('Portuguesa', 'Presunto e Ovos', 'G', 49.90, 1),
    ('Frango BBQ', 'Frango e Barbecue', 'G', 54.90, 1),
	('Chocolate', 'Nutella e Morango', 'M', 42.00, 2),
    ('Margherita', 'Queijo e Tomate', 'M', 35.90, 3);
    
select * from pizza;

insert into pedido (quantidade, status_Pedido, data_Pedido, cpf_Cliente, id_Pizza) values
	(1, 'Entregue', '2024-10-01', 12345678910, 2);
    
select * from pedido;

select * from cliente where cidade = "Videira";

Select c.nome AS cliente, 
e.rua, e.numero, e.bairro 
FROM cliente c INNER JOIN 
endereco e ON e.cpf_Cliente = c.cpf;


Select count(*) AS total_pedidos from pedido;

update pedido set status_Pedido = 'Entregue' where cod_Pedido=3;

alter table pedido add column desconto decimal(5.2) default 0.00;

drop table livros;







