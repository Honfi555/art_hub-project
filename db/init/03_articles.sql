create schema if not exists articles;



-- routines

create or replace function articles.articles_search_vector_update() returns trigger
    language plpgsql
as
$$
BEGIN
    NEW.search_vector :=
            setweight(to_tsvector('russian', coalesce(NEW.title,   '')), 'A') ||
            setweight(to_tsvector('russian', coalesce(NEW.announcement, '')), 'B') ||
            setweight(to_tsvector('russian', coalesce(NEW.article_body, '')), 'C');
    RETURN NEW;
END
$$;

alter function articles.articles_search_vector_update() owner to honfi;

-- tables

-- Table articles

create table if not exists articles.articles
(
    article_id    bigint generated always as identity
        constraint articles_pk
            primary key,
    title         varchar(256) not null,
    user_id       bigint       not null
        constraint articles_user_id_fk
            references users.users,
    article_body  text         not null,
    announcement  text,
    search_vector tsvector
);

alter table articles.articles
    owner to honfi;

create index if not exists idx_articles_fts
    on articles.articles using gin (search_vector);

create trigger trg_articles_search_vector
    before insert or update
    on articles.articles
    for each row
execute procedure articles.articles_search_vector_update();

grant delete, insert, references, select, trigger, truncate, update on articles.articles to honfi;

-- Table images

create table if not exists articles.images
(
    id         bigint generated always as identity
        constraint images_pk
            primary key,
    image      bytea,
    article_id bigint
        constraint images_articles_article_id_fk
            references articles.articles
);

alter table articles.images
    owner to honfi;

grant insert, select, update on articles.images to honfi;


-- sequences

create sequence if not exists articles.article_id_seq;

alter sequence articles.article_id_seq owner to honfi;

grant select, update, usage on sequence articles.article_id_seq to honfi;

create sequence if not exists articles.images_id_seq;

alter sequence articles.images_id_seq owner to honfi;

create sequence if not exists articles.articles_article_id_seq;

alter sequence articles.articles_article_id_seq owner to honfi;
