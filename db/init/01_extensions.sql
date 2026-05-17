create extension if not exists plpgsql
    schema pg_catalog
    version '1.0';

comment on extension plpgsql is 'PL/pgSQL procedural language';

create extension if not exists pg_trgm
    schema public
    version '1.4';

comment on extension pg_trgm is 'text similarity measurement and index searching based on trigrams';

