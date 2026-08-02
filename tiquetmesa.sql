CREATE DATABASE tiquetmesa;

create Table usuario (
    id primary key auto_increment int,
    nombre varchar(50) not null,
    correo varchar(50) not null unique,
    password_hash varchar(255) not null
    rol enum("solicitante","administrador", "nivel2"),
    activo boolean default true,
    fecha_creacion datetime default current_timestamp
)

create Table ticket (
    id primary key auto_increment int,
    titulo varchar(100) not null,
    descripcion text not null,
    categoria_id fk int not null,
    prioridad enum("baja","media","alta","critica") default "media",
    estado enum("abierto","en_proceso","cerrado") default "abierto",
    solicitante_id fk int not null,
    asignado_id fk int,
    fecha_creacion datetime default current_timestamp,
    fecha_actualizacion datetime default current_timestamp on update current_timestamp,
    usuario_id int not null,
    foreign key (usuario_id) references usuario(id)
)

create Table categoria (
    id primary key auto_increment int,
    nombre varchar(50) not null unique,
    descripcion text
)

create table HistorialTicket (
    id primary key auto_increment int,
    ticket_id fk int not null,
    usuario_id fk int not null,
    accion enum("creado","actualizado","comentado","cerrado") not null,
    comentario text,
    fecha datetime default current_timestamp,
    foreign key (ticket_id) references ticket(id),
    foreign key (usuario_id) references usuario(id)
)

create Table Adjunto (
    id primary key auto_increment int,
    ticket_id fk int not null,
    nombre_archivo varchar(255) not null,
    ruta_archivo varchar(255) not null,
    fecha_subida datetime default current_timestamp,
    foreign key (ticket_id) references ticket(id)
)

create Table Calificacion (
    id primary key auto_increment int,
    ticket_id fk int not null,
    usuario_id fk int not null,
    calificacion enum("1","2","3","4","5") not null,
    comentario text,
    fecha datetime default current_timestamp,
    foreign key (ticket_id) references ticket(id),
    foreign key (usuario_id) references usuario(id)
)