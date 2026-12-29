-- AQUI VOU GUARDAR OS SCRIPTS DO PROJETO

-- SCRIPTS CLIENTES
CREATE DATABASE icomprasclientes;

CREATE TABLE clientes(
                         codigo serial not null primary key,
                         nome varchar(150) not null,
                         cpf varchar(11) not null unique,
                         logradouro varchar(150),
                         numero varchar(10),
                         bairro varchar(150),
                         email varchar(150),
                         telefone varchar(11)
);


-- SCRIPTS PEDIDOS
CREATE DATABASE icompraspedidos;

CREATE TABLE pedido(
                       codigo serial not null primary key ,
                       codigo_cliente bigint not null,
                       data_pedido timestamp not null default now(),
                       chave_pagamento text,
                       observacoes text, --TEXT RECEBE TEXTOS MAIORES QUE O VARCHAR,
                       status varchar(20) check ( status in ('REALIZADO', 'PAGO', 'FATURADO', 'ENVIADO', 'ERRO_PAGAMENTO', 'PREPARANDO_ENVIO', 'CANCELADO') ),
                       total decimal(16,2) not null,
                       codigo_rastreio varchar(255),
                       url_nf text
);

CREATE TABLE item_pedido( -- RELACAO DO PEDIDO COM OS PRODUTOS(ITEM)
                            codigo serial not null primary key,
                            codigo_pedido bigint not null references pedido(codigo) on delete cascade,
    -- on delete cascade faz com que, ao excluir um pedido, todos os itens associados sejam excluídos automaticamente.
                            codigo_produto bigint not null,
                            quantidade int not null,
                            valor_unitario decimal(16,2) not null
);

-- SCRIPTS PRODUTOS
CREATE DATABASE icomprasprodutos;

CREATE TABLE produtos(
                         codigo serial not null primary key,
                         nome varchar(150) not null,
                         valor_unitario decimal(16,2) not null,
                         descricao varchar(150),
                         quantidade int not null
);
