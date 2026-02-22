use BD_SECURE
go

-- drop table tb_Usuarios
CREATE TABLE Tb_Usuarios (
    Id_Usuario      INT IDENTITY PRIMARY KEY,
    ds_Usuario      VARCHAR(50) NOT NULL,
    ds_Senha        VARCHAR(100) NOT NULL,
    ds_Perfil       VARCHAR(50),
    fl_Status       char(3),
    dthr_Bloqueio   smalldatetime,
    Dt_Validade_Fim smalldatetime
)

select * from Tb_Usuarios
