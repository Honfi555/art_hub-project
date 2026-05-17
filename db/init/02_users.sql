create schema if not exists users;

-- tables

-- Table users

create table if not exists users.users
(
    id          bigserial
        primary key,
    login       varchar(256) not null
        unique,
    password    varchar(256) not null,
    description text,
    created_at  timestamp with time zone default now()
);

alter table users.users
    owner to honfi;

grant select, update, usage on sequence users.users_id_seq to honfi;

create unique index if not exists idx_users_login
    on users.users (login);

grant delete, insert, references, select, trigger, truncate, update on users.users to honfi;

-- sequences

create sequence if not exists users.users_id_seq;

alter sequence users.users_id_seq owner to honfi;

alter sequence users.users_id_seq owned by users.users.id;

grant select, update, usage on sequence users.users_id_seq to honfi;

