-- ============================================================
-- PRÁCTICA: SINÓNIMOS EN SQL SERVER
-- Base de Datos II
-- ============================================================

-- ============================================================
-- 1. CREAR BASE DE DATOS
-- ============================================================

CREATE DATABASE GestionEmpresarial;
GO

USE GestionEmpresarial;
GO

-- ============================================================
-- 2. CREACIÓN DE TABLAS
-- ============================================================

CREATE TABLE dbo.Departamentos(
    DepartamentoID INT IDENTITY(1,1) NOT NULL,
    Nombre VARCHAR(100) NOT NULL,
    Ubicacion VARCHAR(150) NOT NULL,
    Presupuesto DECIMAL(15,2) NOT NULL DEFAULT 0,

    CONSTRAINT PK_Departamentos
    PRIMARY KEY(DepartamentoID)
);

CREATE TABLE dbo.Empleados(
    EmpleadoID INT IDENTITY(1,1) NOT NULL,
    DepartamentoID INT NOT NULL,
    Nombres VARCHAR(100) NOT NULL,
    Apellidos VARCHAR(100) NOT NULL,
    Cargo VARCHAR(80) NOT NULL,
    Salario DECIMAL(12,2) NOT NULL,
    FechaIngreso DATE NOT NULL,
    Email VARCHAR(150) NOT NULL,

    CONSTRAINT PK_Empleados
    PRIMARY KEY(EmpleadoID),

    CONSTRAINT FK_Emp_Dep
    FOREIGN KEY(DepartamentoID)
    REFERENCES dbo.Departamentos(DepartamentoID)
);

CREATE TABLE dbo.Proyectos(
    ProyectoID INT IDENTITY(1,1) NOT NULL,
    DepartamentoID INT NOT NULL,
    Nombre VARCHAR(150) NOT NULL,
    FechaInicio DATE NOT NULL,
    FechaFin DATE NULL,
    Presupuesto DECIMAL(15,2) NOT NULL,

    Estado VARCHAR(20) NOT NULL
    CHECK(Estado IN ('Activo','Finalizado','Suspendido')),

    CONSTRAINT PK_Proyectos
    PRIMARY KEY(ProyectoID),

    CONSTRAINT FK_Proy_Dep
    FOREIGN KEY(DepartamentoID)
    REFERENCES dbo.Departamentos(DepartamentoID)
);

CREATE TABLE dbo.Asignaciones(
    AsignacionID INT IDENTITY(1,1) NOT NULL,
    EmpleadoID INT NOT NULL,
    ProyectoID INT NOT NULL,
    HorasAsignadas INT NOT NULL DEFAULT 0,
    RolEnProyecto VARCHAR(80) NOT NULL,

    CONSTRAINT PK_Asignaciones
    PRIMARY KEY(AsignacionID),

    CONSTRAINT FK_Asig_Emp
    FOREIGN KEY(EmpleadoID)
    REFERENCES dbo.Empleados(EmpleadoID),

    CONSTRAINT FK_Asig_Proy
    FOREIGN KEY(ProyectoID)
    REFERENCES dbo.Proyectos(ProyectoID)
);

GO

-- ============================================================
-- 3. INSERTAR DATOS
-- ============================================================

INSERT INTO dbo.Departamentos(Nombre,Ubicacion,Presupuesto)
VALUES
('Tecnología','Edificio A - Piso 3',850000),
('Recursos Humanos','Edificio B - Piso 1',320000),
('Finanzas','Edificio A - Piso 2',620000),
('Operaciones','Edificio C - Piso 1',480000),
('Marketing','Edificio B - Piso 2',290000);

INSERT INTO dbo.Empleados
(
DepartamentoID,
Nombres,
Apellidos,
Cargo,
Salario,
FechaIngreso,
Email
)
VALUES
(1,'Carlos','Medina','DBA Senior',4500,'2019-03-15','c.medina@empresa.com'),
(1,'Lucía','Ferreiro','Desarrolladora Full Stack',4200,'2020-07-01','l.ferreiro@empresa.com'),
(1,'Roberto','Solano','DevOps Engineer',3900,'2021-02-20','r.solano@empresa.com'),
(2,'Ana','Gutiérrez','Jefa de RRHH',3800,'2018-09-10','a.gutierrez@empresa.com'),
(2,'Miguel','Torres','Analista de RRHH',2900,'2022-01-15','m.torres@empresa.com'),
(3,'Patricia','Lara','Contadora General',3600,'2017-06-05','p.lara@empresa.com'),
(3,'Fernando','Castillo','Analista Financiero',3100,'2020-11-30','f.castillo@empresa.com'),
(4,'Daniela','Ríos','Gerente Operaciones',4800,'2016-04-01','d.rios@empresa.com'),
(4,'Jorge','Mendoza','Coordinador Logístico',3200,'2021-08-22','j.mendoza@empresa.com'),
(5,'Valentina','Cruz','Directora de Marketing',4300,'2019-05-18','v.cruz@empresa.com');

INSERT INTO dbo.Proyectos
(
DepartamentoID,
Nombre,
FechaInicio,
FechaFin,
Presupuesto,
Estado
)
VALUES
(1,'Migración a la Nube','2023-01-10','2024-06-30',250000,'Finalizado'),
(1,'Sistema ERP Corporativo','2023-07-01',NULL,380000,'Activo'),
(3,'Auditoría Financiera Q4','2023-10-01','2023-12-31',45000,'Finalizado'),
(4,'Optimización de Rutas','2024-01-15',NULL,120000,'Activo'),
(5,'Campaña Digital 2024','2024-02-01','2024-11-30',80000,'Finalizado'),
(1,'Portal de Autoservicio','2024-03-01',NULL,150000,'Activo');

INSERT INTO dbo.Asignaciones
(
EmpleadoID,
ProyectoID,
HorasAsignadas,
RolEnProyecto
)
VALUES
(1,1,320,'Arquitecto de BD'),
(2,1,280,'Desarrolladora Backend'),
(3,1,200,'Ingeniero de Infraestructura'),
(1,2,400,'DBA Principal'),
(2,2,360,'Desarrolladora Frontend'),
(3,2,300,'Responsable CI/CD'),
(6,3,160,'Analista Contable'),
(7,3,120,'Revisor Financiero'),
(8,4,240,'Líder de Proyecto'),
(9,4,220,'Analista de Rutas'),
(10,5,180,'Directora de Campaña'),
(2,6,200,'Desarrolladora Full Stack'),
(1,6,120,'Consultor BD');

GO

-- ============================================================
-- 4. CREACIÓN DE SINÓNIMOS
-- ============================================================

CREATE SYNONYM dbo.DEP FOR dbo.Departamentos;
CREATE SYNONYM dbo.EMP FOR dbo.Empleados;
CREATE SYNONYM dbo.PRO FOR dbo.Proyectos;
CREATE SYNONYM dbo.ASG FOR dbo.Asignaciones;

GO

-- ============================================================
-- 5. CREAR VISTA
-- ============================================================

CREATE VIEW dbo.vw_EmpleadoDetalle
AS

SELECT

E.EmpleadoID,

E.Nombres+' '+E.Apellidos AS NombreCompleto,

E.Cargo,

E.Salario,

E.FechaIngreso,

D.Nombre AS Departamento,

D.Ubicacion

FROM dbo.Empleados E

INNER JOIN dbo.Departamentos D

ON E.DepartamentoID=D.DepartamentoID;

GO

CREATE SYNONYM dbo.VED
FOR dbo.vw_EmpleadoDetalle;

GO

-- ============================================================
-- VER SINÓNIMOS EXISTENTES
-- ============================================================

SELECT
name AS Sinonimo,
base_object_name,
schema_id,
create_date

FROM sys.synonyms

ORDER BY name;

GO




--TRiggers =====================================================================================
CREATE TRIGGER trg_proyectoUpdate
ON dbo.Proyectos
AFTER UPDATE
AS
BEGIN 
UPDATE Proyectos SET updated_at = GETDATE()
FROM Proyectos p
INNER JOIN inserted i ON p.ProyectoID = i.ProyectoID
END

SELECT * FROM Proyectos

UPDATE proyectos SET presupuesto = 200000 WHERE ProyectoID = 1

UPDATE Proyectos set is_active = 1

CREATE TABLE tblAuditoria(

    id INT IDENTITY(1,1) PRIMARY KEY,

    usuario VARCHAR(100),

    accion VARCHAR(200),

    hora DATETIME DEFAULT GETDATE()

);
GO

--CREAR UN TRIGGER POR CADA OPERACION DEL CRUD QUE SE REALIZA EN TODAS LAS TABLAS
CREATE TRIGGER  TRG_Departamento_afterUpdate
on dbo.Departamentos
after update
as
begin

	update Departamentos set updated_at	= GETDATE()
	from Departamentos d
	inner join inserted i on d.DepartamentoID = i.DepartamentoID
end

