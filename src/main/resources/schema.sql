create table if not exists writer(
    id int AUTO_INCREMENT primary key, 
    name varchar(255),
    bio varchar(255)
); 

create table if not exists magazine(
    id int AUTO_INCREMENT primary key,
    title varchar(255),
    publicationDate varchar(255)
); 

create table if not exists writer_magazine(
    writerId int,
    magazineId int,
    primary key(writerId, magazineId), 
    foreign key(writerId) references writer(id),
    foreign key(magazineId) references magazine(id)
);