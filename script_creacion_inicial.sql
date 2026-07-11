/*
----------------------------------------------------------------------------------------------------------
-------------------------------------------CREACION ESQUEMA-----------------------------------------------
----------------------------------------------------------------------------------------------------------
*/

CREATE SCHEMA [MID_ENGINEERS];
GO

/*
----------------------------------------------------------------------------------------------------------
--------------------------------------------CREACION TABLAS-----------------------------------------------
----------------------------------------------------------------------------------------------------------
*/

-------------------------------------------- BLOQUE 1 - SIN DEPENDENCIA -----------------------------------------------

CREATE TABLE [MID_ENGINEERS].Provincia (
    ID_Provincia INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(255) NOT NULL,
    
    CONSTRAINT PK_Provincia PRIMARY KEY (ID_Provincia),
    CONSTRAINT UQ_Provincia_Nombre UNIQUE (Nombre)
);
GO

CREATE TABLE [MID_ENGINEERS].Pais (
    ID_Pais INT  IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(255) NOT NULL,
    
    CONSTRAINT PK_Pais PRIMARY KEY (ID_Pais),
    CONSTRAINT UQ_Pais_Nombre UNIQUE (Nombre)
);
GO

CREATE TABLE [MID_ENGINEERS].Aspecto_Evaluado (
    ID_Aspecto INT IDENTITY(1,1) NOT NULL,
    Descripcion NVARCHAR(255) NOT NULL,

    CONSTRAINT PK_Aspecto PRIMARY KEY (ID_Aspecto),
    CONSTRAINT UQ_Aspecto_Evaluado_Descripcion UNIQUE (Descripcion)
);
GO

CREATE TABLE [MID_ENGINEERS].Estado (
    ID_Estado INT NOT NULL IDENTITY(1,1),
    Descripcion NVARCHAR(255) NOT NULL,

    CONSTRAINT PK_Estado PRIMARY KEY (ID_Estado),
    CONSTRAINT UQ_Descripcion_Estado UNIQUE (Descripcion)
);
GO

CREATE TABLE [MID_ENGINEERS].Canal_Venta(
    ID_Canal INT IDENTITY(1,1) NOT NULL,
    Descripcion NVARCHAR(255) NOT NULL,

    CONSTRAINT PK_Canal_Venta PRIMARY KEY (ID_Canal),
    CONSTRAINT UQ_Canal_Venta_Descripcion UNIQUE (Descripcion)
);
GO

CREATE TABLE [MID_ENGINEERS].Medio_Pago(
    ID_Medio_Pago INT IDENTITY(1,1) NOT NULL,
    Descripcion NVARCHAR(255) NOT NULL,

    CONSTRAINT PK_Medio_Pago PRIMARY KEY (ID_Medio_Pago),
    CONSTRAINT UQ_Medio_Pago_Descripcion UNIQUE (Descripcion)
);
GO

CREATE TABLE [MID_ENGINEERS].Alianza(
    ID_Alianza INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(255) NOT NULL,

    CONSTRAINT PK_ID_Alianza PRIMARY KEY (ID_Alianza),
    CONSTRAINT UQ_Nombre_Alianza UNIQUE (Nombre)
);
GO

CREATE TABLE [MID_ENGINEERS].Tipo_Habitacion(
    ID_Tipo_Habitacion INT IDENTITY(1,1) NOT NULL,
    Descripcion NVARCHAR(255) NOT NULL,

    CONSTRAINT PK_Tipo_Habitacion PRIMARY KEY (ID_Tipo_Habitacion),
    CONSTRAINT UQ_Descripcion_Tipo_Habitacion UNIQUE (Descripcion)
);
GO

CREATE TABLE [MID_ENGINEERS].Proveedor (
    ID_Proveedor INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(255) NOT NULL,
    Telefono NVARCHAR(255) NULL,
    Mail NVARCHAR(255) NULL,

    CONSTRAINT PK_ID_Proveedor PRIMARY KEY (ID_Proveedor),
    CONSTRAINT UQ_Telefono_Proveedor UNIQUE (Telefono),
    CONSTRAINT UQ_Mail_Proveedor UNIQUE (Mail)
);
GO

-------------------------------------------- BLOQUE 2 - DEPENDE DE BLOQUE 1 -----------------------------------------------

CREATE TABLE [MID_ENGINEERS].Localidad (
    ID_Localidad INT IDENTITY(1,1),
    Nombre NVARCHAR(255) NOT NULL,
    ID_Provincia INT NOT NULL,

    CONSTRAINT PK_ID_Localidad PRIMARY KEY (ID_Localidad),
    CONSTRAINT UQ_Nombre_Localidad UNIQUE (Nombre, ID_Provincia),
    CONSTRAINT FK_ID_Provincia FOREIGN KEY (ID_Provincia) REFERENCES [MID_ENGINEERS].Provincia(ID_Provincia)
);
GO

CREATE TABLE [MID_ENGINEERS].Ciudad (
    ID_Ciudad INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(255) NOT NULL,
    ID_Pais INT NOT NULL,

    CONSTRAINT PK_Ciudad PRIMARY KEY (ID_Ciudad),
    CONSTRAINT FK_Ciudad_Pais FOREIGN KEY (ID_Pais) REFERENCES [MID_ENGINEERS].Pais(ID_Pais),
    CONSTRAINT UQ_Ciudad_Nombre_Pais UNIQUE (Nombre, ID_Pais)
);
GO

CREATE TABLE [MID_ENGINEERS].Aerolinea (
    Codigo_Aerolinea NVARCHAR(255) NOT NULL,
    Nombre NVARCHAR(255) NOT NULL,
    ID_Pais INT NOT NULL,
    ID_Alianza INT NULL,

    CONSTRAINT PK_Aerolinea PRIMARY KEY (Codigo_Aerolinea),
    CONSTRAINT FK_Aerolinea_Pais FOREIGN KEY (ID_Pais) REFERENCES [MID_ENGINEERS].Pais(ID_Pais),
    CONSTRAINT FK_Aerolinea_Alianza 
        FOREIGN KEY (ID_Alianza) 
        REFERENCES [MID_ENGINEERS].Alianza(ID_Alianza)
);
GO

-------------------------------------------- BLOQUE 3 - DEPENDE DE BLOQUE 2 -----------------------------------------------

CREATE TABLE [MID_ENGINEERS].Hospedaje (
    ID_Hospedaje INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(255) NOT NULL,
    Direccion NVARCHAR(255) NULL,
    ID_Ciudad INT NOT NULL,
    Incluye_Desayuno BIT NULL,
    Check_In NVARCHAR(50) NULL,
    Check_Out NVARCHAR(50) NULL,

    CONSTRAINT PK_Hospedaje PRIMARY KEY (ID_Hospedaje),

    CONSTRAINT FK_Hospedaje_Ciudad 
        FOREIGN KEY (ID_Ciudad) 
        REFERENCES [MID_ENGINEERS].Ciudad(ID_Ciudad),

    CONSTRAINT UQ_Hospedaje_Datos 
        UNIQUE (Nombre, Direccion, ID_Ciudad, Incluye_Desayuno, Check_In, Check_Out)
);
GO

CREATE TABLE [MID_ENGINEERS].Agencia(
    Nro_Agencia BIGINT NOT NULL,
    ID_Localidad INT NOT NULL,
    Direccion NVARCHAR(255) NOT NULL,
    Telefono NVARCHAR(255) NOT NULL,
    Mail NVARCHAR(255) NOT NULL,

    CONSTRAINT PK_Agencia PRIMARY KEY (Nro_Agencia),
    CONSTRAINT FK_Agencia_Localidad FOREIGN KEY (ID_Localidad) REFERENCES [MID_ENGINEERS].Localidad(ID_Localidad),
    CONSTRAINT UQ_Agencia_Direccion UNIQUE (Direccion),
    CONSTRAINT UQ_Agencia_Telefono UNIQUE (Telefono),
    CONSTRAINT UQ_Agencia_Mail UNIQUE (Mail)
);
GO

CREATE TABLE [MID_ENGINEERS].Aeropuerto (
    Codigo_Aeropuerto NVARCHAR(10) NOT NULL,
    Descripcion NVARCHAR(255) NOT NULL,
    ID_Ciudad INT NOT NULL,
    
    CONSTRAINT PK_Aeropuerto PRIMARY KEY (Codigo_Aeropuerto),
    CONSTRAINT FK_Aeropuerto_Ciudad FOREIGN KEY (ID_Ciudad) REFERENCES [MID_ENGINEERS].Ciudad(ID_Ciudad)
);
GO

-------------------------------------------- BLOQUE 4 - DEPENDE DE BLOQUE 3 -----------------------------------------------

CREATE TABLE [MID_ENGINEERS].Cliente(
    ID_Cliente INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(255) NOT NULL,
    Apellido NVARCHAR(255) NOT NULL,
    DNI NVARCHAR(255) NOT NULL,
    Telefono NVARCHAR(255) NULL,
    Email NVARCHAR(255) NULL,
    Domicilio NVARCHAR(255) NULL,
    Fecha_Nac DATE NULL,
    ID_Localidad INT NOT NULL,

    CONSTRAINT PK_Cliente PRIMARY KEY (ID_Cliente),
    CONSTRAINT FK_Cliente_Localidad FOREIGN KEY (ID_Localidad) REFERENCES [MID_ENGINEERS].Localidad(ID_Localidad)
);
GO

CREATE TABLE [MID_ENGINEERS].Vuelo(
    ID_Vuelo INT IDENTITY(1,1) NOT NULL,
    Codigo_Aerolinea NVARCHAR(255) NOT NULL,
    Codigo_Aeropuerto_Llegada NVARCHAR(10) NOT NULL,
    Codigo_Aeropuerto_Salida NVARCHAR(10) NOT NULL,
    Fecha_Salida DATE NOT NULL,
    Horario_Salida NVARCHAR(50) NOT NULL,
    Fecha_Llegada DATE NOT NULL,
    Horario_Llegada NVARCHAR(50) NOT NULL,
    Duracion INT NOT NULL,
    Precio DECIMAL(18,2) NOT NULL,
    Incluye_Carry BIT NOT NULL,
    Incluye_Valija BIT NOT NULL,
    
    CONSTRAINT PK_Vuelo PRIMARY KEY (ID_Vuelo),
    CONSTRAINT FK_Vuelo_Aerolinea FOREIGN KEY (Codigo_Aerolinea) REFERENCES [MID_ENGINEERS].Aerolinea(Codigo_Aerolinea),
    CONSTRAINT FK_Vuelo_Aeropuerto_Llegada FOREIGN KEY (Codigo_Aeropuerto_Llegada) REFERENCES [MID_ENGINEERS].Aeropuerto(Codigo_Aeropuerto), 
    CONSTRAINT FK_Vuelo_Aeropuerto_Salida FOREIGN KEY (Codigo_Aeropuerto_Salida) REFERENCES [MID_ENGINEERS].Aeropuerto(Codigo_Aeropuerto),
    CONSTRAINT UQ_Vuelo UNIQUE (Codigo_Aerolinea, Codigo_Aeropuerto_Salida, Codigo_Aeropuerto_Llegada, Fecha_Salida, Horario_Salida),
    CONSTRAINT CK_Vuelo_Precio_Duracion CHECK (Precio >= 0 AND Duracion > 0)
);
GO

CREATE TABLE [MID_ENGINEERS].Agente(
    Agente_Legajo BIGINT NOT NULL,
    Nro_Agencia BIGINT NOT NULL,
    Nombre NVARCHAR(255) NOT NULL,
    Apellido NVARCHAR(255) NOT NULL,
    DNI NVARCHAR(255) NOT NULL,
    Direccion NVARCHAR(255) NOT NULL,
    Fecha_Nac DATE,
    Telefono NVARCHAR(255) NULL, 
    Mail NVARCHAR(255),
    ID_Localidad INT NOT NULL,

    CONSTRAINT PK_Agente PRIMARY KEY (Agente_Legajo),
    CONSTRAINT FK_Agente_Agencia FOREIGN KEY (Nro_Agencia) REFERENCES [MID_ENGINEERS].Agencia(Nro_Agencia),
    CONSTRAINT FK_Agente_Localidad FOREIGN KEY (ID_Localidad) REFERENCES [MID_ENGINEERS].Localidad(ID_Localidad)
);
GO

-------------------------------------------- BLOQUE 5 - DEPENDE DE BLOQUE 4 -----------------------------------------------

CREATE TABLE [MID_ENGINEERS].Excursion(
    ID_Excursion INT IDENTITY(1,1) NOT NULL,
    Descripcion NVARCHAR(MAX) NOT NULL,
    Horario NVARCHAR(50) NOT NULL,
    Duracion INT NOT NULL,
    ID_Proveedor INT NOT NULL,
    Nombre NVARCHAR(255) NOT NULL,
    Precio DECIMAL(18,2) NOT NULL,

    CONSTRAINT PK_Excursion PRIMARY KEY(ID_Excursion),
    CONSTRAINT FK_Excursion_Proveedor FOREIGN KEY (ID_Proveedor) REFERENCES [MID_ENGINEERS].Proveedor(ID_Proveedor),
    CONSTRAINT CK_Excursion_Precio_Duracion CHECK (Precio >= 0 AND Duracion > 0)
);
GO

CREATE TABLE [MID_ENGINEERS].Habitacion(
    ID_Habitacion INT IDENTITY(1,1),
    ID_Hospedaje INT NOT NULL,
    ID_Tipo_Habitacion INT NOT NULL,
    Precio_Estandar DECIMAL(18,2),
    Habitacion_Descripcion NVARCHAR(MAX),

    CONSTRAINT PK_Habitacion PRIMARY KEY(ID_Habitacion),
    CONSTRAINT FK_Habitacion_Hospedaje FOREIGN KEY(ID_Hospedaje) REFERENCES [MID_ENGINEERS].Hospedaje(ID_Hospedaje),
    CONSTRAINT FK_Habitacion_Tipo_Habitacion FOREIGN KEY(ID_Tipo_Habitacion) REFERENCES [MID_ENGINEERS].Tipo_Habitacion(ID_Tipo_Habitacion),
    CONSTRAINT CK_Habitacion_Precio CHECK (Precio_Estandar >= 0)
);
GO

CREATE TABLE [MID_ENGINEERS].Solicitud(
    Nro_Solicitud BIGINT NOT NULL,
    ID_Cliente INT NOT NULL,
    Fecha DATE,
    Fecha_Inicio_Tentativa DATE,
    Fecha_Fin_Tentativa DATE,
    Cantidad_Pasajeros INT NOT NULL,
    Observaciones NVARCHAR(MAX),
    Presupuesto_Estimado DECIMAL(18,2),
    Agente_Legajo BIGINT NOT NULL,

    CONSTRAINT PK_Solicitud PRIMARY KEY (Nro_Solicitud),
    CONSTRAINT FK_Solicitud_Cliente FOREIGN KEY(ID_Cliente) REFERENCES [MID_ENGINEERS].Cliente(ID_Cliente),
    CONSTRAINT FK_Solicitud_Agente FOREIGN KEY(Agente_Legajo) REFERENCES [MID_ENGINEERS].Agente(Agente_Legajo),
    CONSTRAINT CK_Solicitud_Pasajeros CHECK (Cantidad_Pasajeros > 0),
    CONSTRAINT CK_SolicitudPresupuesto CHECK (Presupuesto_Estimado >= 0)
);
GO

-------------------------------------------- BLOQUE 6 - DEPENDE DE BLOQUE 5 -----------------------------------------------

CREATE TABLE [MID_ENGINEERS].Encuesta_Satisfaccion(
    Codigo_Encuesta BIGINT NOT NULL,
    Agente_Legajo BIGINT NOT NULL,
    ID_Cliente INT NOT NULL,
    Comentario NVARCHAR(MAX), 
    Fecha_Realizacion DATE,
    
    CONSTRAINT PK_Encuesta_Satisfaccion PRIMARY KEY (Codigo_Encuesta),
    CONSTRAINT FK_Encuesta_Agente FOREIGN KEY (Agente_Legajo) REFERENCES [MID_ENGINEERS].Agente(Agente_Legajo),
    CONSTRAINT FK_Encuesta_Cliente FOREIGN KEY (ID_Cliente) REFERENCES [MID_ENGINEERS].Cliente(ID_Cliente)
);
GO


CREATE TABLE [MID_ENGINEERS].Venta(
    Nro_Venta BIGINT NOT NULL,
    Fecha_Venta DATE NOT NULL,
    Subtotal DECIMAL(18,2) NOT NULL,
    Descuento DECIMAL(18,2) NOT NULL,
    Importe_Total DECIMAL(18,2) NOT NULL,
    ID_Cliente INT NOT NULL,
    Agente_Legajo BIGINT NOT NULL,
    ID_Canal INT NOT NULL,
    ID_Medio_Pago INT NOT NULL,

    CONSTRAINT PK_Venta PRIMARY KEY (Nro_Venta),
    CONSTRAINT FK_Venta_Cliente FOREIGN KEY (ID_Cliente) REFERENCES [MID_ENGINEERS].Cliente(ID_Cliente),
    CONSTRAINT FK_Venta_Agente FOREIGN KEY (Agente_Legajo) REFERENCES [MID_ENGINEERS].Agente(Agente_Legajo),
    CONSTRAINT FK_Canal_Venta FOREIGN KEY (ID_Canal) REFERENCES [MID_ENGINEERS].Canal_Venta(ID_Canal),
    CONSTRAINT FK_Venta_Medio_Pago FOREIGN KEY (ID_Medio_Pago) REFERENCES [MID_ENGINEERS].Medio_Pago(ID_Medio_Pago),
    CONSTRAINT CK_Venta_Importes CHECK (Subtotal >= 0 AND Descuento >= 0 AND Importe_Total >= 0)
);
GO

CREATE TABLE [MID_ENGINEERS].Propuesta(
    Nro_Propuesta BIGINT NOT NULL,
    Nro_Solicitud BIGINT NOT NULL,
    Agente_Legajo BIGINT NOT NULL,
    Fecha DATE,
    Vigencia DATE,
    Fecha_Desde DATE,
    Fecha_Hasta DATE,
    Subtotal DECIMAL(18,2),
    Descuento DECIMAL(18,2),
    Importe_Total DECIMAL(18,2),
    ID_Estado INT NOT NULL,

    CONSTRAINT PK_Propuesta PRIMARY KEY (Nro_Propuesta),
    CONSTRAINT FK_Propuesta_Solicitud FOREIGN KEY (Nro_Solicitud) REFERENCES [MID_ENGINEERS].Solicitud(Nro_Solicitud),
    CONSTRAINT FK_Propuesta_Agente FOREIGN KEY (Agente_Legajo) REFERENCES [MID_ENGINEERS].Agente(Agente_Legajo),
    CONSTRAINT FK_Propuesta_Estado FOREIGN KEY (ID_Estado) REFERENCES [MID_ENGINEERS].Estado(ID_Estado),
    CONSTRAINT CK_Propuesta_Importes CHECK (Subtotal >= 0 AND Descuento >= 0 AND Importe_Total >= 0)
);
GO

CREATE TABLE [MID_ENGINEERS].Venta_Propuesta(
    Nro_Propuesta BIGINT NOT NULL,
    Nro_Venta BIGINT NOT NULL,
    
    CONSTRAINT PK_Venta_Propuesta PRIMARY KEY (Nro_Propuesta),
    CONSTRAINT UQ_Venta_Propuesta_Venta UNIQUE (Nro_Venta),
    CONSTRAINT FK_Venta_Propuesta_Propuesta FOREIGN KEY (Nro_Propuesta) REFERENCES [MID_ENGINEERS].Propuesta(Nro_Propuesta),
    CONSTRAINT FK_Venta_Propuesta_Venta FOREIGN KEY (Nro_Venta) REFERENCES [MID_ENGINEERS].Venta(Nro_Venta)
);
GO


-------------------------------------------- BLOQUE 7 - DEPENDE DE BLOQUE 6 -----------------------------------------------

CREATE TABLE [MID_ENGINEERS].Detalle_Encuesta(
    Codigo_Encuesta BIGINT NOT NULL,
    ID_Aspecto INT NOT NULL,
    Puntaje INT NOT NULL,

    CONSTRAINT PK_Detalle_Encuesta PRIMARY KEY (Codigo_Encuesta, ID_Aspecto),
    CONSTRAINT FK_Detalle_Encuesta_Encuesta FOREIGN KEY (Codigo_Encuesta) REFERENCES [MID_ENGINEERS].Encuesta_Satisfaccion(Codigo_Encuesta),
    CONSTRAINT FK_Detalle_Encuesta_Aspecto FOREIGN KEY (ID_Aspecto) REFERENCES [MID_ENGINEERS].Aspecto_Evaluado(ID_Aspecto),
    CONSTRAINT CK_Detalle_Encuesta_Puntaje CHECK (Puntaje BETWEEN 1 AND 5)
);
GO

CREATE TABLE [MID_ENGINEERS].Detalle_Propuesta_Vuelo(
    ID_Vuelo INT NOT NULL,
    Nro_Propuesta BIGINT NOT NULL,
    Precio_Unitario DECIMAL(18,2),
    Subtotal DECIMAL (18,2),
    Cantidad INT NOT NULL,

    CONSTRAINT PK_Detalle_Propuesta_Vuelo PRIMARY KEY (ID_Vuelo, Nro_Propuesta),
    CONSTRAINT FK_Detalle_Propuesta_Vuelo_Vuelo FOREIGN KEY (ID_Vuelo) REFERENCES [MID_ENGINEERS].Vuelo(ID_Vuelo),
    CONSTRAINT FK_Detalle_Propuesta_Vuelo_Propuesta FOREIGN KEY (Nro_Propuesta) REFERENCES [MID_ENGINEERS].Propuesta(Nro_Propuesta),
    CONSTRAINT CK_Detalle_Propuesta_Vuelo_Cantidad CHECK (Cantidad > 0),
    CONSTRAINT CK_Detalle_Propuesta_Vuelo_Importes CHECK (Precio_Unitario >= 0 AND Subtotal >= 0)
);
GO

CREATE TABLE [MID_ENGINEERS].Detalle_Propuesta_Hospedaje(
    Nro_Propuesta BIGINT NOT NULL,
    ID_Habitacion INT NOT NULL,
    Fecha_Desde DATE,
    Fecha_Hasta DATE,
    Cantidad INT NOT NULL,
    Precio_Unitario DECIMAL(18,2),
    Subtotal DECIMAL(18,2),

    CONSTRAINT PK_Detalle_Propuesta_Hospedaje PRIMARY KEY (Nro_Propuesta, ID_Habitacion),
    CONSTRAINT FK_Detalle_Propuesta_Hospedaje_Propuesta FOREIGN KEY (Nro_Propuesta) REFERENCES [MID_ENGINEERS].Propuesta(Nro_Propuesta),
    CONSTRAINT FK_Detalle_Propuesta_Hospedaje_Habitacion FOREIGN KEY (ID_Habitacion) REFERENCES [MID_ENGINEERS].Habitacion(ID_Habitacion),
    CONSTRAINT CK_Detalle_Propuesta_Hospedaje_Cantidad CHECK (Cantidad > 0),
    CONSTRAINT CK_Detalle_Propuesta_Hospedaje_Importes CHECK (Precio_Unitario >= 0 AND Subtotal >= 0)

);
GO

CREATE TABLE [MID_ENGINEERS].Detalle_Venta_Vuelo(
    Nro_Venta BIGINT NOT NULL,
    ID_Vuelo INT NOT NULL,
    Cantidad_Pasajes INT NOT NULL,
    Precio_Unitario DECIMAL(18,2),
    Subtotal DECIMAL(18,2),
    Cod_Reserva NVARCHAR(255),
    
    CONSTRAINT PK_Detalle_Venta_Vuelo PRIMARY KEY (Nro_Venta, ID_Vuelo),
    CONSTRAINT FK_Detalle_Vuelo_Venta FOREIGN KEY (Nro_Venta) REFERENCES [MID_ENGINEERS].Venta(Nro_Venta),
    CONSTRAINT FK_Detalle_Vuelo_Vuelo FOREIGN KEY (ID_Vuelo) REFERENCES [MID_ENGINEERS].Vuelo(ID_Vuelo),
    CONSTRAINT CK_Detalle_Venta_Vuelo_Cantidad CHECK (Cantidad_Pasajes > 0),
    CONSTRAINT CK_Detalle_Venta_Vuelo_Importes CHECK (Precio_Unitario >= 0 AND Subtotal >= 0)
);
GO

CREATE TABLE [MID_ENGINEERS].Detalle_Venta_Hospedaje(
    ID_Detalle_Venta_Hospedaje INT IDENTITY(1,1) NOT NULL,
    Nro_Venta BIGINT NOT NULL,
    ID_Habitacion INT NOT NULL,
    Fecha_Desde DATE,
    Fecha_Hasta DATE,
    Cantidad INT NOT NULL,
    Precio_Unitario DECIMAL(18,2),
    Subtotal DECIMAL(18,2),
    Cod_Reserva NVARCHAR(255),
    
    CONSTRAINT PK_Detalle_Venta_Hospedaje PRIMARY KEY (ID_Detalle_Venta_Hospedaje),
    CONSTRAINT FK_Venta_Detalle_Venta_Hospedaje FOREIGN KEY (Nro_Venta) REFERENCES [MID_ENGINEERS].Venta(Nro_Venta),
    CONSTRAINT FK_Habitacion_Detalle_Venta_Hospedaje FOREIGN KEY (ID_Habitacion) REFERENCES [MID_ENGINEERS].Habitacion(ID_Habitacion),
    CONSTRAINT CK_Detalle_Venta_Hospedaje_Cantidad CHECK (Cantidad > 0),
    CONSTRAINT CK_Detalle_Venta_Hospedaje_Importes CHECK (Precio_Unitario >= 0 AND Subtotal >= 0)
);
GO

CREATE TABLE [MID_ENGINEERS].Detalle_Venta_Excursion(
    ID_Detalle_Venta_Excursion INT IDENTITY(1,1) NOT NULL,
    Nro_Venta BIGINT NOT NULL,
    ID_Excursion INT NOT NULL,
    Fecha_Reserva DATE,
    Cantidad INT NOT NULL,
    Precio_Unitario DECIMAL(18,2),
    Subtotal DECIMAL(18,2),
    Cod_Reserva NVARCHAR(255),
    
    CONSTRAINT PK_Detalle_Venta_Excursion PRIMARY KEY (ID_Detalle_Venta_Excursion),
    CONSTRAINT FK_Detalle_Excursion_Venta FOREIGN KEY (Nro_Venta) REFERENCES [MID_ENGINEERS].Venta(Nro_Venta),
    CONSTRAINT FK_Detalle_Excursion_Excursion FOREIGN KEY (ID_Excursion) REFERENCES [MID_ENGINEERS].Excursion(ID_Excursion),
    CONSTRAINT CK_Detalle_Venta_Excursion_Cantidad CHECK (Cantidad > 0),
    CONSTRAINT CK_Detalle_Venta_Excursion_Importes CHECK (Precio_Unitario >= 0 AND Subtotal >= 0)
);
GO

CREATE TABLE [MID_ENGINEERS].Detalle_Solicitud(
    Nro_Solicitud BIGINT NOT NULL,
    ID_Ciudad INT NOT NULL,
    Cantidad_Dias  INT NOT NULL,
    Observaciones NVARCHAR(MAX),

    CONSTRAINT PK_Detalle_Solicitud PRIMARY KEY (Nro_Solicitud, ID_Ciudad),
    CONSTRAINT FK_Detalle_Solicitud_Solicitud FOREIGN KEY(Nro_Solicitud) REFERENCES [MID_ENGINEERS].Solicitud(Nro_Solicitud),
    CONSTRAINT FK_Detalle_Solicitud_Ciudad FOREIGN KEY(ID_Ciudad) REFERENCES [MID_ENGINEERS].Ciudad(ID_Ciudad),
    CONSTRAINT CK_Detalle_Solicitud_Dias CHECK (Cantidad_Dias > 0)
);
GO

/*
----------------------------------------------------------------------------------------------------------
--------------------------------------------------INDICES-------------------------------------------------
----------------------------------------------------------------------------------------------------------
*/

CREATE INDEX IX_Cliente_ID_Localidad ON [MID_ENGINEERS].Cliente(ID_Localidad);
CREATE INDEX IX_Agente_Nro_Agencia ON [MID_ENGINEERS].Agente(Nro_Agencia);
CREATE INDEX IX_Agente_ID_Localidad ON [MID_ENGINEERS].Agente(ID_Localidad);
CREATE INDEX IX_Agencia_ID_Localidad ON [MID_ENGINEERS].Agencia(ID_Localidad);
CREATE INDEX IX_Aerolinea_ID_Pais ON [MID_ENGINEERS].Aerolinea(ID_Pais);
CREATE INDEX IX_Aerolinea_ID_Alianza ON [MID_ENGINEERS].Aerolinea(ID_Alianza);
CREATE INDEX IX_Aeropuerto_ID_Ciudad ON [MID_ENGINEERS].Aeropuerto(ID_Ciudad);
CREATE INDEX IX_Vuelo_Codigo_Aerolinea ON [MID_ENGINEERS].Vuelo(Codigo_Aerolinea);
CREATE INDEX IX_Vuelo_Aeropuerto_Salida ON [MID_ENGINEERS].Vuelo(Codigo_Aeropuerto_Salida);
CREATE INDEX IX_Vuelo_Aeropuerto_Llegada ON [MID_ENGINEERS].Vuelo(Codigo_Aeropuerto_Llegada);
CREATE INDEX IX_Hospedaje_ID_Ciudad ON [MID_ENGINEERS].Hospedaje(ID_Ciudad);
CREATE INDEX IX_Habitacion_ID_Hospedaje ON [MID_ENGINEERS].Habitacion(ID_Hospedaje);
CREATE INDEX IX_Habitacion_ID_Tipo ON [MID_ENGINEERS].Habitacion(ID_Tipo_Habitacion);
CREATE INDEX IX_Excursion_ID_Proveedor ON [MID_ENGINEERS].Excursion(ID_Proveedor);
CREATE INDEX IX_Solicitud_ID_Cliente ON [MID_ENGINEERS].Solicitud(ID_Cliente);
CREATE INDEX IX_Solicitud_Agente_Legajo ON [MID_ENGINEERS].Solicitud(Agente_Legajo);
CREATE INDEX IX_Solicitud_Fecha ON [MID_ENGINEERS].Solicitud(Fecha);
CREATE INDEX IX_Propuesta_Nro_Solicitud ON [MID_ENGINEERS].Propuesta(Nro_Solicitud);
CREATE INDEX IX_Propuesta_Agente_Legajo ON [MID_ENGINEERS].Propuesta(Agente_Legajo);
CREATE INDEX IX_Propuesta_ID_Estado ON [MID_ENGINEERS].Propuesta(ID_Estado);
CREATE INDEX IX_Propuesta_Fecha ON [MID_ENGINEERS].Propuesta(Fecha);
CREATE INDEX IX_Venta_ID_Cliente ON [MID_ENGINEERS].Venta(ID_Cliente);
CREATE INDEX IX_Venta_Agente_Legajo ON [MID_ENGINEERS].Venta(Agente_Legajo);
CREATE INDEX IX_Venta_ID_Canal ON [MID_ENGINEERS].Venta(ID_Canal);
CREATE INDEX IX_Venta_ID_Medio_Pago ON [MID_ENGINEERS].Venta(ID_Medio_Pago);
CREATE INDEX IX_Venta_Fecha ON [MID_ENGINEERS].Venta(Fecha_Venta);
CREATE INDEX IX_Encuesta_Agente_Legajo ON [MID_ENGINEERS].Encuesta_Satisfaccion(Agente_Legajo);
CREATE INDEX IX_Encuesta_ID_Cliente ON [MID_ENGINEERS].Encuesta_Satisfaccion(ID_Cliente);
CREATE INDEX IX_Encuesta_Fecha ON [MID_ENGINEERS].Encuesta_Satisfaccion(Fecha_Realizacion);
CREATE INDEX IX_Detalle_Venta_Vuelo_Vuelo ON [MID_ENGINEERS].Detalle_Venta_Vuelo(ID_Vuelo);
CREATE INDEX IX_Detalle_Venta_Hospedaje_Habitacion ON [MID_ENGINEERS].Detalle_Venta_Hospedaje(ID_Habitacion);
CREATE INDEX IX_Detalle_Venta_Excursion_Excursion ON [MID_ENGINEERS].Detalle_Venta_Excursion(ID_Excursion);
CREATE INDEX IX_Detalle_Venta_Excursion_Venta ON [MID_ENGINEERS].Detalle_Venta_Excursion(Nro_Venta);
CREATE INDEX IX_Detalle_Venta_Hospedaje_Venta ON [MID_ENGINEERS].Detalle_Venta_Hospedaje(Nro_Venta);
CREATE INDEX IX_Detalle_Propuesta_Vuelo_Propuesta ON [MID_ENGINEERS].Detalle_Propuesta_Vuelo(Nro_Propuesta);
CREATE INDEX IX_Detalle_Propuesta_Hospedaje_Habitacion ON [MID_ENGINEERS].Detalle_Propuesta_Hospedaje(ID_Habitacion);
CREATE INDEX IX_Detalle_Solicitud_Ciudad ON [MID_ENGINEERS].Detalle_Solicitud(ID_Ciudad);
CREATE INDEX IX_Detalle_Encuesta_Aspecto ON [MID_ENGINEERS].Detalle_Encuesta(ID_Aspecto);
GO

/*
----------------------------------------------------------------------------------------------------------
------------------------------------------------MIGRACIONES-----------------------------------------------
----------------------------------------------------------------------------------------------------------
*/

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Provincia
AS 
BEGIN
    SET NOCOUNT ON;
    INSERT INTO [MID_ENGINEERS].Provincia (Nombre)
    SELECT DISTINCT DatosProvincia.Nombre
    FROM (
        SELECT NULLIF(LTRIM(RTRIM(Agencia_Provincia)), '') AS Nombre
        FROM gd_esquema.Maestra
        
        UNION
        
        SELECT NULLIF(LTRIM(RTRIM(Agente_Provincia)), '') AS Nombre
        FROM gd_esquema.Maestra
        
        UNION
        
        SELECT NULLIF(LTRIM(RTRIM(Cliente_Provincia)), '') AS Nombre
        FROM gd_esquema.Maestra       
    ) AS DatosProvincia
    WHERE DatosProvincia.Nombre IS NOT NULL
        AND NOT EXISTS (
            SELECT 1
            FROM [MID_ENGINEERS].Provincia P
            WHERE P.nombre = DatosProvincia.Nombre
        );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Canal_Venta
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Canal_Venta (Descripcion)
    SELECT DISTINCT DatosCanalVenta.Descripcion
    FROM (
        SELECT NULLIF(LTRIM(RTRIM(Venta_Canal_Venta)), '') AS Descripcion
        FROM gd_esquema.Maestra
    ) AS DatosCanalVenta
    WHERE DatosCanalVenta.Descripcion IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Canal_Venta CV
          WHERE CV.Descripcion = DatosCanalVenta.Descripcion
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Estado
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Estado (Descripcion)
    SELECT DISTINCT DatosEstado.Descripcion
    FROM (
        SELECT NULLIF(LTRIM(RTRIM(Propuesta_Estado)), '') AS Descripcion
        FROM gd_esquema.Maestra
    ) AS DatosEstado
    WHERE DatosEstado.Descripcion IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Estado E
          WHERE E.Descripcion = DatosEstado.Descripcion
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Aspecto_Evaluado
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Aspecto_Evaluado (Descripcion)
    SELECT DISTINCT DatosAspecto.Descripcion
    FROM (
        SELECT NULLIF(LTRIM(RTRIM(Aspecto_Aspecto)), '') AS Descripcion
        FROM gd_esquema.Maestra
    ) AS DatosAspecto
    WHERE DatosAspecto.Descripcion IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Aspecto_Evaluado AE
          WHERE AE.Descripcion = DatosAspecto.Descripcion
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Pais
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Pais (Nombre)
    SELECT DISTINCT DatosPais.Nombre
    FROM (
        SELECT NULLIF(LTRIM(RTRIM(Aeropuerto_Salida_Pais)), '') AS Nombre
        FROM gd_esquema.Maestra

        UNION

        SELECT NULLIF(LTRIM(RTRIM(Aeropuerto_Llegada_Pais)), '') AS Nombre
        FROM gd_esquema.Maestra

        UNION

        SELECT NULLIF(LTRIM(RTRIM(Aerolinea_Pais)), '') AS Nombre
        FROM gd_esquema.Maestra

        UNION

        SELECT NULLIF(LTRIM(RTRIM(Hospedaje_Pais)), '') AS Nombre
        FROM gd_esquema.Maestra
    ) AS DatosPais
    WHERE DatosPais.Nombre IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Pais P
          WHERE P.Nombre = DatosPais.Nombre
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Alianza
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Alianza (Nombre)
    SELECT DISTINCT DatosAlianza.Nombre
    FROM (
        SELECT NULLIF(LTRIM(RTRIM(Aerolinea_Alianza)), '') AS Nombre
        FROM gd_esquema.Maestra
    ) AS DatosAlianza
    WHERE DatosAlianza.Nombre IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Alianza A
          WHERE A.Nombre = DatosAlianza.Nombre
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Tipo_Habitacion
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Tipo_Habitacion (Descripcion)
    SELECT DISTINCT DatosTipoHabitacion.Descripcion
    FROM (
        SELECT NULLIF(LTRIM(RTRIM(Habitacion_Nombre)), '') AS Descripcion
        FROM gd_esquema.Maestra
    ) AS DatosTipoHabitacion
    WHERE DatosTipoHabitacion.Descripcion IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Tipo_Habitacion TH
          WHERE TH.Descripcion = DatosTipoHabitacion.Descripcion
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Proveedor
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Proveedor (
        Nombre,
        Telefono,
        Mail
    )
    SELECT DISTINCT
        DatosProveedor.Nombre,
        DatosProveedor.Telefono,
        DatosProveedor.Mail
    FROM (
        SELECT
            NULLIF(LTRIM(RTRIM(Proveedor_Nombre)), '') AS Nombre,
            NULLIF(LTRIM(RTRIM(Proveedor_Telefono)), '') AS Telefono,
            NULLIF(LTRIM(RTRIM(Proveedor_Mail)), '') AS Mail
        FROM gd_esquema.Maestra
    ) AS DatosProveedor
    WHERE DatosProveedor.Nombre IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Proveedor P
          WHERE P.Nombre = DatosProveedor.Nombre
            AND ISNULL(P.Telefono, '') = ISNULL(DatosProveedor.Telefono, '')
            AND ISNULL(P.Mail, '') = ISNULL(DatosProveedor.Mail, '')
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Hospedaje
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Hospedaje (
        Nombre,
        Direccion,
        ID_Ciudad,
        Incluye_Desayuno,
        Check_In,
        Check_Out
    )
    SELECT DISTINCT
        DatosHospedaje.Nombre,
        DatosHospedaje.Direccion,
        C.ID_Ciudad,
        DatosHospedaje.Incluye_Desayuno,
        DatosHospedaje.Check_In,
        DatosHospedaje.Check_Out
    FROM (
        SELECT
            NULLIF(LTRIM(RTRIM(Hospedaje_Nombre)), '') AS Nombre,
            NULLIF(LTRIM(RTRIM(Hospedaje_Direccion)), '') AS Direccion,
            NULLIF(LTRIM(RTRIM(Hospedaje_Ciudad)), '') AS Ciudad,
            NULLIF(LTRIM(RTRIM(Hospedaje_Pais)), '') AS Pais,
            Hospedaje_Incluye_Desayuno AS Incluye_Desayuno,
            NULLIF(LTRIM(RTRIM(Hospedaje_Check_In)), '') AS Check_In,
            NULLIF(LTRIM(RTRIM(Hospedaje_Check_Out)), '') AS Check_Out
        FROM gd_esquema.Maestra
    ) AS DatosHospedaje
    INNER JOIN [MID_ENGINEERS].Pais P
        ON P.Nombre = DatosHospedaje.Pais
    INNER JOIN [MID_ENGINEERS].Ciudad C
        ON C.Nombre = DatosHospedaje.Ciudad
       AND C.ID_Pais = P.ID_Pais
    WHERE DatosHospedaje.Nombre IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Hospedaje H
          WHERE H.Nombre = DatosHospedaje.Nombre
            AND ISNULL(H.Direccion, '') = ISNULL(DatosHospedaje.Direccion, '')
            AND H.ID_Ciudad = C.ID_Ciudad
            AND ISNULL(CAST(H.Incluye_Desayuno AS INT), -1) = ISNULL(CAST(DatosHospedaje.Incluye_Desayuno AS INT), -1)
            AND ISNULL(H.Check_In, '') = ISNULL(DatosHospedaje.Check_In, '')
            AND ISNULL(H.Check_Out, '') = ISNULL(DatosHospedaje.Check_Out, '')
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Medio_Pago
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Medio_Pago(Descripcion)
    SELECT DISTINCT DatosMedioPago.Descripcion
    FROM (
        SELECT NULLIF(LTRIM(RTRIM(Venta_Medio_Pago)), '') AS Descripcion
        FROM gd_esquema.Maestra
    ) AS DatosMedioPago
    WHERE DatosMedioPago.Descripcion IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Medio_Pago MP
          WHERE MP.Descripcion = DatosMedioPago.Descripcion
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Localidad
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Localidad (
        Nombre,
        ID_Provincia
    )
    SELECT DISTINCT
        DatosLocalidad.Nombre,
        P.ID_Provincia
    FROM (
        SELECT
            NULLIF(LTRIM(RTRIM(Agencia_Localidad)), '') AS Nombre,
            NULLIF(LTRIM(RTRIM(Agencia_Provincia)), '') AS Provincia
        FROM gd_esquema.Maestra

        UNION

        SELECT
            NULLIF(LTRIM(RTRIM(Agente_Localidad)), '') AS Nombre,
            NULLIF(LTRIM(RTRIM(Agente_Provincia)), '') AS Provincia
        FROM gd_esquema.Maestra

        UNION

        SELECT
            NULLIF(LTRIM(RTRIM(Cliente_Localidad)), '') AS Nombre,
            NULLIF(LTRIM(RTRIM(Cliente_Provincia)), '') AS Provincia
        FROM gd_esquema.Maestra
    ) AS DatosLocalidad
    INNER JOIN [MID_ENGINEERS].Provincia P
        ON P.Nombre = DatosLocalidad.Provincia
    WHERE DatosLocalidad.Nombre IS NOT NULL
    AND NOT EXISTS (
        SELECT 1
        FROM [MID_ENGINEERS].Localidad L
        WHERE L.Nombre = DatosLocalidad.Nombre
          AND L.ID_Provincia = P.ID_Provincia
    );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Ciudad
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Ciudad (
        Nombre,
        ID_Pais
    )
    SELECT DISTINCT
        DatosCiudad.Nombre,
        P.ID_Pais
    FROM (
        SELECT
            NULLIF(LTRIM(RTRIM(Aeropuerto_Salida_Ciudad)), '') AS Nombre,
            NULLIF(LTRIM(RTRIM(Aeropuerto_Salida_Pais)), '') AS Pais
        FROM gd_esquema.Maestra

        UNION

        SELECT
            NULLIF(LTRIM(RTRIM(Aeropuerto_Llegada_Ciudad)), '') AS Nombre,
            NULLIF(LTRIM(RTRIM(Aeropuerto_Llegada_Pais)), '') AS Pais
        FROM gd_esquema.Maestra

        UNION

        SELECT
            NULLIF(LTRIM(RTRIM(Hospedaje_Ciudad)), '') AS Nombre,
            NULLIF(LTRIM(RTRIM(Hospedaje_Pais)), '') AS Pais
        FROM gd_esquema.Maestra
    ) AS DatosCiudad
    INNER JOIN [MID_ENGINEERS].Pais P
        ON P.Nombre = DatosCiudad.Pais
    WHERE DatosCiudad.Nombre IS NOT NULL
      AND DatosCiudad.Pais IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Ciudad C
          WHERE C.Nombre = DatosCiudad.Nombre
            AND C.ID_Pais = P.ID_Pais
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Aerolinea
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Aerolinea (
        Codigo_Aerolinea,
        Nombre,
        ID_Pais,
        ID_Alianza
    )
    SELECT DISTINCT
        DatosAerolinea.Codigo_Aerolinea,
        DatosAerolinea.Nombre,
        P.ID_Pais,
        A.ID_Alianza
    FROM (
        SELECT
            NULLIF(LTRIM(RTRIM(Aerolinea_Codigo)), '') AS Codigo_Aerolinea,
            NULLIF(LTRIM(RTRIM(Aerolinea_Nombre)), '') AS Nombre,
            NULLIF(LTRIM(RTRIM(Aerolinea_Pais)), '') AS Pais,
            NULLIF(LTRIM(RTRIM(Aerolinea_Alianza)), '') AS Alianza
        FROM gd_esquema.Maestra
    ) AS DatosAerolinea
    INNER JOIN [MID_ENGINEERS].Pais P
        ON P.Nombre = DatosAerolinea.Pais
    LEFT JOIN [MID_ENGINEERS].Alianza A
        ON A.Nombre = DatosAerolinea.Alianza
    WHERE DatosAerolinea.Codigo_Aerolinea IS NOT NULL
      AND DatosAerolinea.Nombre IS NOT NULL
      AND DatosAerolinea.Pais IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Aerolinea AR
          WHERE AR.Codigo_Aerolinea = DatosAerolinea.Codigo_Aerolinea
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Agencia
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Agencia (
        Nro_Agencia,
        ID_Localidad,
        Direccion,
        Telefono,
        Mail
    )
    SELECT DISTINCT
        DatosAgencia.Nro_Agencia,
        L.ID_Localidad,
        DatosAgencia.Direccion,
        DatosAgencia.Telefono,
        DatosAgencia.Mail
    FROM (
        SELECT
            Agencia_Nro_Agencia AS Nro_Agencia,
            NULLIF(LTRIM(RTRIM(Agencia_Localidad)), '') AS Localidad,
            NULLIF(LTRIM(RTRIM(Agencia_Provincia)), '') AS Provincia,
            NULLIF(LTRIM(RTRIM(Agencia_Direccion)), '') AS Direccion,
            NULLIF(LTRIM(RTRIM(Agencia_Telefono)), '') AS Telefono,
            NULLIF(LTRIM(RTRIM(Agencia_Mail)), '') AS Mail
        FROM gd_esquema.Maestra
    ) AS DatosAgencia
    INNER JOIN [MID_ENGINEERS].Provincia PR
        ON PR.Nombre = DatosAgencia.Provincia
    
    INNER JOIN [MID_ENGINEERS].Localidad L
        ON L.Nombre = DatosAgencia.Localidad
       AND L.ID_Provincia = PR.ID_Provincia
    WHERE DatosAgencia.Nro_Agencia IS NOT NULL                          
      AND DatosAgencia.Localidad IS NOT NULL
      AND DatosAgencia.Provincia IS NOT NULL
      AND DatosAgencia.Direccion IS NOT NULL
      AND DatosAgencia.Telefono IS NOT NULL
      AND DatosAgencia.Mail IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Agencia A
          WHERE A.Nro_Agencia = DatosAgencia.Nro_Agencia
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Aeropuerto
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Aeropuerto (
        Codigo_Aeropuerto,
        Descripcion,
        ID_Ciudad
    )
    SELECT
        DatosFinales.Codigo_Aeropuerto,
        DatosFinales.Descripcion,
        DatosFinales.ID_Ciudad
    FROM (
        SELECT
            DatosAeropuerto.Codigo_Aeropuerto,
            DatosAeropuerto.Descripcion,
            C.ID_Ciudad,
            ROW_NUMBER() OVER (
                PARTITION BY DatosAeropuerto.Codigo_Aeropuerto
                ORDER BY DatosAeropuerto.Codigo_Aeropuerto
            ) AS Fila
        FROM (
            SELECT
                NULLIF(LTRIM(RTRIM(Aeropuerto_Salida_Codigo)), '') AS Codigo_Aeropuerto,
                NULLIF(LTRIM(RTRIM(Aeropuerto_Salida_Descripcion)), '') AS Descripcion,
                NULLIF(LTRIM(RTRIM(Aeropuerto_Salida_Ciudad)), '') AS Ciudad,
                NULLIF(LTRIM(RTRIM(Aeropuerto_Salida_Pais)), '') AS Pais
            FROM gd_esquema.Maestra

            UNION

            SELECT
                NULLIF(LTRIM(RTRIM(Aeropuerto_Llegada_Codigo)), '') AS Codigo_Aeropuerto,
                NULLIF(LTRIM(RTRIM(Aeropuerto_Llegada_Descripcion)), '') AS Descripcion,
                NULLIF(LTRIM(RTRIM(Aeropuerto_Llegada_Ciudad)), '') AS Ciudad,
                NULLIF(LTRIM(RTRIM(Aeropuerto_Llegada_Pais)), '') AS Pais
            FROM gd_esquema.Maestra
        ) AS DatosAeropuerto
        INNER JOIN [MID_ENGINEERS].Pais P
            ON P.Nombre = DatosAeropuerto.Pais
        INNER JOIN [MID_ENGINEERS].Ciudad C
            ON C.Nombre = DatosAeropuerto.Ciudad
           AND C.ID_Pais = P.ID_Pais
        WHERE DatosAeropuerto.Codigo_Aeropuerto IS NOT NULL
          AND DatosAeropuerto.Descripcion IS NOT NULL
    ) AS DatosFinales
    WHERE DatosFinales.Fila = 1
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Aeropuerto A
          WHERE A.Codigo_Aeropuerto = DatosFinales.Codigo_Aeropuerto
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Cliente
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Cliente (
        Nombre,
        Apellido,
        DNI,
        Telefono,
        Email,
        Domicilio,
        Fecha_Nac,
        ID_Localidad
    )
    SELECT DISTINCT
        DatosCliente.Nombre,
        DatosCliente.Apellido,
        DatosCliente.DNI,
        DatosCliente.Telefono,
        DatosCliente.Email,
        DatosCliente.Domicilio,
        DatosCliente.Fecha_Nac,
        L.ID_Localidad
    FROM (
        SELECT
            NULLIF(LTRIM(RTRIM(Cliente_Nombre)), '') AS Nombre,
            NULLIF(LTRIM(RTRIM(Cliente_Apellido)), '') AS Apellido,
            NULLIF(LTRIM(RTRIM(Cliente_Dni)), '') AS DNI,
            NULLIF(LTRIM(RTRIM(Cliente_Tel)), '') AS Telefono,
            NULLIF(LTRIM(RTRIM(Cliente_Mail)), '') AS Email,
            NULLIF(LTRIM(RTRIM(Cliente_Direccion)), '') AS Domicilio,
            Cliente_Fecha_Nac AS Fecha_Nac,
            NULLIF(LTRIM(RTRIM(Cliente_Localidad)), '') AS Localidad,
            NULLIF(LTRIM(RTRIM(Cliente_Provincia)), '') AS Provincia
        FROM gd_esquema.Maestra
    ) AS DatosCliente
    INNER JOIN [MID_ENGINEERS].Provincia PR
        ON PR.Nombre = DatosCliente.Provincia
    
    INNER JOIN [MID_ENGINEERS].Localidad L
        ON L.Nombre = DatosCliente.Localidad
       AND L.ID_Provincia = PR.ID_Provincia
    WHERE DatosCliente.Nombre IS NOT NULL
        AND DatosCliente.Apellido IS NOT NULL
        AND DatosCliente.DNI IS NOT NULL
        AND DatosCliente.Localidad IS NOT NULL
        AND DatosCliente.Provincia IS NOT NULL
        AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Cliente C
          WHERE C.Nombre = DatosCliente.Nombre
            AND C.Apellido = DatosCliente.Apellido
            AND C.DNI = DatosCliente.DNI
            AND ISNULL(C.Telefono, '') = ISNULL(DatosCliente.Telefono, '')
            AND ISNULL(C.Email, '') = ISNULL(DatosCliente.Email, '')
            AND ISNULL(C.Domicilio, '') = ISNULL(DatosCliente.Domicilio, '')
            AND ISNULL(C.Fecha_Nac, '19000101') = ISNULL(DatosCliente.Fecha_Nac, '19000101')
            AND C.ID_Localidad = L.ID_Localidad
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Agente
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Agente (
        Agente_Legajo,
        Nro_Agencia,
        Nombre,
        Apellido,
        DNI,
        Direccion,
        Fecha_Nac,
        Telefono,
        Mail,
        ID_Localidad
    )
    SELECT DISTINCT
        DatosAgente.Agente_Legajo,
        A.Nro_Agencia,
        DatosAgente.Nombre,
        DatosAgente.Apellido,
        DatosAgente.DNI,
        DatosAgente.Direccion,
        DatosAgente.Fecha_Nac,
        DatosAgente.Telefono,
        DatosAgente.Mail,
        L.ID_Localidad
    FROM (
        SELECT
            Agente_Legajo,
            NULLIF(LTRIM(RTRIM(Agente_Nombre)), '') AS Nombre,
            NULLIF(LTRIM(RTRIM(Agente_Apellido)), '') AS Apellido,
            NULLIF(LTRIM(RTRIM(Agente_Dni)), '') AS DNI,
            NULLIF(LTRIM(RTRIM(Agente_Direccion)), '') AS Direccion,
            Agente_Fecha_Nac AS Fecha_Nac,
            NULLIF(LTRIM(RTRIM(Agente_Telefono)), '') AS Telefono,
            NULLIF(LTRIM(RTRIM(Agente_Mail)), '') AS Mail,
            NULLIF(LTRIM(RTRIM(Agente_Localidad)), '') AS Localidad,
            NULLIF(LTRIM(RTRIM(Agente_Provincia)), '') AS Provincia,

            NULLIF(LTRIM(RTRIM(Agencia_Direccion)), '') AS Agencia_Direccion,
            NULLIF(LTRIM(RTRIM(Agencia_Telefono)), '') AS Agencia_Telefono,
            NULLIF(LTRIM(RTRIM(Agencia_Mail)), '') AS Agencia_Mail
        FROM gd_esquema.Maestra
    ) AS DatosAgente
    INNER JOIN [MID_ENGINEERS].Provincia PR
        ON PR.Nombre = DatosAgente.Provincia
    
    INNER JOIN [MID_ENGINEERS].Localidad L
        ON L.Nombre = DatosAgente.Localidad
       AND L.ID_Provincia = PR.ID_Provincia
    INNER JOIN [MID_ENGINEERS].Agencia A
        ON A.Direccion = DatosAgente.Agencia_Direccion
       AND A.Telefono = DatosAgente.Agencia_Telefono
       AND A.Mail = DatosAgente.Agencia_Mail
    WHERE DatosAgente.Agente_Legajo IS NOT NULL
      AND DatosAgente.Nombre IS NOT NULL
      AND DatosAgente.Apellido IS NOT NULL
      AND DatosAgente.DNI IS NOT NULL
      AND DatosAgente.Direccion IS NOT NULL
      AND DatosAgente.Localidad IS NOT NULL
        AND DatosAgente.Provincia IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Agente AG
          WHERE AG.Agente_Legajo = DatosAgente.Agente_Legajo
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Vuelo
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Vuelo (
        Codigo_Aerolinea,
        Codigo_Aeropuerto_Llegada,
        Codigo_Aeropuerto_Salida,
        Fecha_Salida,
        Horario_Salida,
        Fecha_Llegada,
        Horario_Llegada,
        Duracion,
        Precio,
        Incluye_Carry,
        Incluye_Valija
    )
    SELECT
        DatosFinales.Codigo_Aerolinea,
        DatosFinales.Codigo_Aeropuerto_Llegada,
        DatosFinales.Codigo_Aeropuerto_Salida,
        DatosFinales.Fecha_Salida,
        DatosFinales.Horario_Salida,
        DatosFinales.Fecha_Llegada,
        DatosFinales.Horario_Llegada,
        DatosFinales.Duracion,
        DatosFinales.Precio,
        DatosFinales.Incluye_Carry,
        DatosFinales.Incluye_Valija
    FROM (
        SELECT
            DatosVuelo.Codigo_Aerolinea,
            DatosVuelo.Codigo_Aeropuerto_Llegada,
            DatosVuelo.Codigo_Aeropuerto_Salida,
            DatosVuelo.Fecha_Salida,
            DatosVuelo.Horario_Salida,
            DatosVuelo.Fecha_Llegada,
            DatosVuelo.Horario_Llegada,
            DatosVuelo.Duracion,
            DatosVuelo.Precio,
            DatosVuelo.Incluye_Carry,
            DatosVuelo.Incluye_Valija,
            ROW_NUMBER() OVER (
                PARTITION BY 
                    DatosVuelo.Codigo_Aerolinea,
                    DatosVuelo.Codigo_Aeropuerto_Salida,
                    DatosVuelo.Codigo_Aeropuerto_Llegada,
                    DatosVuelo.Fecha_Salida,
                    DatosVuelo.Horario_Salida
                ORDER BY 
                    DatosVuelo.Codigo_Aerolinea
            ) AS Fila
        FROM (
            SELECT
                NULLIF(LTRIM(RTRIM(Aerolinea_Codigo)), '') AS Codigo_Aerolinea,
                NULLIF(LTRIM(RTRIM(Aeropuerto_Llegada_Codigo)), '') AS Codigo_Aeropuerto_Llegada,
                NULLIF(LTRIM(RTRIM(Aeropuerto_Salida_Codigo)), '') AS Codigo_Aeropuerto_Salida,
                Vuelo_Fecha_Salida AS Fecha_Salida,
                NULLIF(LTRIM(RTRIM(Vuelo_Horario_Salida)), '') AS Horario_Salida,
                Vuelo_Fecha_Llegada AS Fecha_Llegada,
                NULLIF(LTRIM(RTRIM(Vuelo_Horario_Llegada)), '') AS Horario_Llegada,
                Vuelo_Duracion AS Duracion,
                Vuelo_Precio AS Precio,
                Vuelo_Incluye_Carry AS Incluye_Carry,
                Vuelo_Incluye_Valija AS Incluye_Valija
            FROM gd_esquema.Maestra
        ) AS DatosVuelo
        INNER JOIN [MID_ENGINEERS].Aerolinea A
            ON A.Codigo_Aerolinea = DatosVuelo.Codigo_Aerolinea
        INNER JOIN [MID_ENGINEERS].Aeropuerto AP_Salida
            ON AP_Salida.Codigo_Aeropuerto = DatosVuelo.Codigo_Aeropuerto_Salida
        INNER JOIN [MID_ENGINEERS].Aeropuerto AP_Llegada
            ON AP_Llegada.Codigo_Aeropuerto = DatosVuelo.Codigo_Aeropuerto_Llegada
        WHERE DatosVuelo.Codigo_Aerolinea IS NOT NULL
          AND DatosVuelo.Codigo_Aeropuerto_Salida IS NOT NULL
          AND DatosVuelo.Codigo_Aeropuerto_Llegada IS NOT NULL
          AND DatosVuelo.Fecha_Salida IS NOT NULL
          AND DatosVuelo.Horario_Salida IS NOT NULL
          AND DatosVuelo.Fecha_Llegada IS NOT NULL
          AND DatosVuelo.Horario_Llegada IS NOT NULL
          AND DatosVuelo.Duracion IS NOT NULL
          AND DatosVuelo.Precio IS NOT NULL
          AND DatosVuelo.Incluye_Carry IS NOT NULL
          AND DatosVuelo.Incluye_Valija IS NOT NULL
    ) AS DatosFinales
    WHERE DatosFinales.Fila = 1
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Vuelo V
          WHERE V.Codigo_Aerolinea = DatosFinales.Codigo_Aerolinea
            AND V.Codigo_Aeropuerto_Salida = DatosFinales.Codigo_Aeropuerto_Salida
            AND V.Codigo_Aeropuerto_Llegada = DatosFinales.Codigo_Aeropuerto_Llegada
            AND V.Fecha_Salida = DatosFinales.Fecha_Salida
            AND V.Horario_Salida = DatosFinales.Horario_Salida
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Excursion
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Excursion (
        Descripcion,
        Horario,
        Duracion,
        ID_Proveedor,
        Nombre,
        Precio
    )
    SELECT DISTINCT
        DatosExcursion.Descripcion,
        DatosExcursion.Horario,
        DatosExcursion.Duracion,
        P.ID_Proveedor,
        DatosExcursion.Nombre,
        DatosExcursion.Precio
    FROM (
        SELECT
            NULLIF(LTRIM(RTRIM(Excursion_Descripcion)), '') AS Descripcion,
            NULLIF(LTRIM(RTRIM(Excursion_Horario)), '') AS Horario,
            Excursion_Duracion AS Duracion,
            NULLIF(LTRIM(RTRIM(Excursion_Nombre)), '') AS Nombre,
            Excursion_Precio AS Precio,

            NULLIF(LTRIM(RTRIM(Proveedor_Nombre)), '') AS Proveedor_Nombre,
            NULLIF(LTRIM(RTRIM(Proveedor_Telefono)), '') AS Proveedor_Telefono,
            NULLIF(LTRIM(RTRIM(Proveedor_Mail)), '') AS Proveedor_Mail
        FROM gd_esquema.Maestra
    ) AS DatosExcursion
    INNER JOIN [MID_ENGINEERS].Proveedor P
        ON P.Nombre = DatosExcursion.Proveedor_Nombre
       AND ISNULL(P.Telefono, '') = ISNULL(DatosExcursion.Proveedor_Telefono, '')
       AND ISNULL(P.Mail, '') = ISNULL(DatosExcursion.Proveedor_Mail, '')
    WHERE DatosExcursion.Descripcion IS NOT NULL
      AND DatosExcursion.Horario IS NOT NULL
      AND DatosExcursion.Duracion IS NOT NULL
      AND DatosExcursion.Nombre IS NOT NULL
      AND DatosExcursion.Precio IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Excursion E
          WHERE E.Nombre = DatosExcursion.Nombre
            AND E.Horario = DatosExcursion.Horario
            AND E.Duracion = DatosExcursion.Duracion
            AND E.ID_Proveedor = P.ID_Proveedor
            AND E.Precio = DatosExcursion.Precio
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Habitacion
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Habitacion (
        ID_Hospedaje,
        ID_Tipo_Habitacion,
        Precio_Estandar,
        Habitacion_Descripcion
    )
    SELECT DISTINCT
        H.ID_Hospedaje,
        TH.ID_Tipo_Habitacion,
        DatosHabitacion.Precio_Estandar,
        DatosHabitacion.Habitacion_Descripcion
    FROM (
        SELECT
            NULLIF(LTRIM(RTRIM(Hospedaje_Nombre)), '') AS Hospedaje_Nombre,
            NULLIF(LTRIM(RTRIM(Hospedaje_Direccion)), '') AS Hospedaje_Direccion,
            NULLIF(LTRIM(RTRIM(Hospedaje_Ciudad)), '') AS Hospedaje_Ciudad,
            NULLIF(LTRIM(RTRIM(Hospedaje_Pais)), '') AS Hospedaje_Pais,
            Hospedaje_Incluye_Desayuno AS Hospedaje_Incluye_Desayuno,
            NULLIF(LTRIM(RTRIM(Hospedaje_Check_In)), '') AS Hospedaje_Check_In,
            NULLIF(LTRIM(RTRIM(Hospedaje_Check_Out)), '') AS Hospedaje_Check_Out,
            NULLIF(LTRIM(RTRIM(Habitacion_Nombre)), '') AS Habitacion_Nombre,
            NULLIF(LTRIM(RTRIM(Habitacion_Descripcion)), '') AS Habitacion_Descripcion,
            Habitacion_Precio_Noche AS Precio_Estandar
        FROM gd_esquema.Maestra
    ) AS DatosHabitacion
    INNER JOIN [MID_ENGINEERS].Pais P
    ON P.Nombre = DatosHabitacion.Hospedaje_Pais

    INNER JOIN [MID_ENGINEERS].Ciudad C
        ON C.Nombre = DatosHabitacion.Hospedaje_Ciudad
       AND C.ID_Pais = P.ID_Pais
    
    INNER JOIN [MID_ENGINEERS].Hospedaje H
        ON H.Nombre = DatosHabitacion.Hospedaje_Nombre
        AND ISNULL(H.Direccion, '') = ISNULL(DatosHabitacion.Hospedaje_Direccion, '')
        AND H.ID_Ciudad = C.ID_Ciudad
        AND ISNULL(CAST(H.Incluye_Desayuno AS INT), -1) = ISNULL(CAST(DatosHabitacion.Hospedaje_Incluye_Desayuno AS INT), -1)
        AND ISNULL(H.Check_In, '') = ISNULL(DatosHabitacion.Hospedaje_Check_In, '')
        AND ISNULL(H.Check_Out, '') = ISNULL(DatosHabitacion.Hospedaje_Check_Out, '')
        
        INNER JOIN [MID_ENGINEERS].Tipo_Habitacion TH
            ON TH.Descripcion = DatosHabitacion.Habitacion_Nombre
    WHERE DatosHabitacion.Hospedaje_Nombre IS NOT NULL
      AND DatosHabitacion.Habitacion_Nombre IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Habitacion HA
          WHERE HA.ID_Hospedaje = H.ID_Hospedaje
            AND HA.ID_Tipo_Habitacion = TH.ID_Tipo_Habitacion
            AND ISNULL(HA.Precio_Estandar, -1) = ISNULL(DatosHabitacion.Precio_Estandar, -1)
            AND ISNULL(HA.Habitacion_Descripcion, '') = ISNULL(DatosHabitacion.Habitacion_Descripcion, '')
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Solicitud
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Solicitud (
        Nro_Solicitud,
        ID_Cliente,
        Fecha,
        Fecha_Inicio_Tentativa,
        Fecha_Fin_Tentativa,
        Cantidad_Pasajeros,
        Observaciones,
        Presupuesto_Estimado,
        Agente_Legajo
    )
    SELECT DISTINCT
        DatosSolicitud.Nro_Solicitud,
        C.ID_Cliente,
        DatosSolicitud.Fecha,
        DatosSolicitud.Fecha_Inicio_Tentativa,
        DatosSolicitud.Fecha_Fin_Tentativa,
        DatosSolicitud.Cantidad_Pasajeros,
        DatosSolicitud.Observaciones,
        DatosSolicitud.Presupuesto_Estimado,
        AG.Agente_Legajo
    FROM (
        SELECT
            Solicitud_Nro_Solicitud AS Nro_Solicitud,
            Solicitud_Fecha_Solicitud AS Fecha,
            Solicitud_Fecha_Inicio_Tentativa AS Fecha_Inicio_Tentativa,
            Solicitud_Fecha_Fin_Tentativa AS Fecha_Fin_Tentativa,
            Solicitud_Cant_Pax AS Cantidad_Pasajeros,
            NULLIF(LTRIM(RTRIM(Solicitud_Observaciones)), '') AS Observaciones,
            Solicitud_Presupuesto_Estimado AS Presupuesto_Estimado,

            NULLIF(LTRIM(RTRIM(Cliente_Nombre)), '') AS Cliente_Nombre,
            NULLIF(LTRIM(RTRIM(Cliente_Apellido)), '') AS Cliente_Apellido,
            NULLIF(LTRIM(RTRIM(Cliente_Dni)), '') AS Cliente_DNI,
            NULLIF(LTRIM(RTRIM(Cliente_Tel)), '') AS Cliente_Telefono,
            NULLIF(LTRIM(RTRIM(Cliente_Mail)), '') AS Cliente_Email,
            NULLIF(LTRIM(RTRIM(Cliente_Direccion)), '') AS Cliente_Domicilio,
            Cliente_Fecha_Nac AS Cliente_Fecha_Nac,
            NULLIF(LTRIM(RTRIM(Cliente_Localidad)), '') AS Cliente_Localidad,
            NULLIF(LTRIM(RTRIM(Cliente_Provincia)), '') AS Cliente_Provincia,
            
            Agente_Legajo AS Agente_Legajo
        FROM gd_esquema.Maestra
    ) AS DatosSolicitud
    INNER JOIN [MID_ENGINEERS].Provincia PR
        ON PR.Nombre = DatosSolicitud.Cliente_Provincia
    
    INNER JOIN [MID_ENGINEERS].Localidad L
        ON L.Nombre = DatosSolicitud.Cliente_Localidad
       AND L.ID_Provincia = PR.ID_Provincia
    INNER JOIN [MID_ENGINEERS].Cliente C
        ON C.Nombre = DatosSolicitud.Cliente_Nombre
       AND C.Apellido = DatosSolicitud.Cliente_Apellido
       AND C.DNI = DatosSolicitud.Cliente_DNI
       AND ISNULL(C.Telefono, '') = ISNULL(DatosSolicitud.Cliente_Telefono, '')
       AND ISNULL(C.Email, '') = ISNULL(DatosSolicitud.Cliente_Email, '')
       AND ISNULL(C.Domicilio, '') = ISNULL(DatosSolicitud.Cliente_Domicilio, '')
       AND ISNULL(C.Fecha_Nac, '19000101') = ISNULL(DatosSolicitud.Cliente_Fecha_Nac, '19000101')
       AND C.ID_Localidad = L.ID_Localidad
    INNER JOIN [MID_ENGINEERS].Agente AG
        ON AG.Agente_Legajo = DatosSolicitud.Agente_Legajo
    WHERE DatosSolicitud.Nro_Solicitud IS NOT NULL    
      AND DatosSolicitud.Cantidad_Pasajeros IS NOT NULL
      AND DatosSolicitud.Agente_Legajo IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Solicitud S
          WHERE S.ID_Cliente = C.ID_Cliente
            AND ISNULL(S.Fecha, '19000101') = ISNULL(DatosSolicitud.Fecha, '19000101')
            AND ISNULL(S.Fecha_Inicio_Tentativa, '19000101') = ISNULL(DatosSolicitud.Fecha_Inicio_Tentativa, '19000101')
            AND ISNULL(S.Fecha_Fin_Tentativa, '19000101') = ISNULL(DatosSolicitud.Fecha_Fin_Tentativa, '19000101')
            AND S.Cantidad_Pasajeros = DatosSolicitud.Cantidad_Pasajeros
            AND ISNULL(S.Observaciones, '') = ISNULL(DatosSolicitud.Observaciones, '')
            AND ISNULL(S.Presupuesto_Estimado, -1) = ISNULL(DatosSolicitud.Presupuesto_Estimado, -1)
            AND S.Agente_Legajo = AG.Agente_Legajo
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Encuesta_Satisfaccion
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Encuesta_Satisfaccion (
        Codigo_Encuesta,
        Agente_Legajo,
        ID_Cliente,
        Comentario,
        Fecha_Realizacion
    )
    SELECT
        DatosFinales.Codigo_Encuesta,
        DatosFinales.Agente_Legajo,
        DatosFinales.ID_Cliente,
        DatosFinales.Comentario,
        DatosFinales.Fecha_Realizacion
    FROM (
        SELECT
            DatosEncuesta.Codigo_Encuesta,
            AG.Agente_Legajo,
            C.ID_Cliente,
            DatosEncuesta.Comentario,
            DatosEncuesta.Fecha_Realizacion,
            ROW_NUMBER() OVER (
                PARTITION BY DatosEncuesta.Codigo_Encuesta
                ORDER BY DatosEncuesta.Codigo_Encuesta
            ) AS Fila
        FROM (
            SELECT
                Encuesta_Codigo_Encuesta AS Codigo_Encuesta,
                Encuesta_Fecha_Encuesta AS Fecha_Realizacion,
                NULLIF(LTRIM(RTRIM(Encuesta_Comentarios)), '') AS Comentario,

                Agente_Legajo AS Agente_Legajo,

                NULLIF(LTRIM(RTRIM(Cliente_Nombre)), '') AS Cliente_Nombre,
                NULLIF(LTRIM(RTRIM(Cliente_Apellido)), '') AS Cliente_Apellido,
                NULLIF(LTRIM(RTRIM(Cliente_Dni)), '') AS Cliente_DNI,
                NULLIF(LTRIM(RTRIM(Cliente_Tel)), '') AS Cliente_Telefono,
                NULLIF(LTRIM(RTRIM(Cliente_Mail)), '') AS Cliente_Email,
                NULLIF(LTRIM(RTRIM(Cliente_Direccion)), '') AS Cliente_Domicilio,
                Cliente_Fecha_Nac AS Cliente_Fecha_Nac,
                NULLIF(LTRIM(RTRIM(Cliente_Localidad)), '') AS Cliente_Localidad,
                NULLIF(LTRIM(RTRIM(Cliente_Provincia)), '') AS Cliente_Provincia
            FROM gd_esquema.Maestra
        ) AS DatosEncuesta
        INNER JOIN [MID_ENGINEERS].Provincia PR
            ON PR.Nombre = DatosEncuesta.Cliente_Provincia
        
        INNER JOIN [MID_ENGINEERS].Localidad L
            ON L.Nombre = DatosEncuesta.Cliente_Localidad
           AND L.ID_Provincia = PR.ID_Provincia
        INNER JOIN [MID_ENGINEERS].Cliente C
            ON C.Nombre = DatosEncuesta.Cliente_Nombre
           AND C.Apellido = DatosEncuesta.Cliente_Apellido
           AND C.DNI = DatosEncuesta.Cliente_DNI
           AND ISNULL(C.Telefono, '') = ISNULL(DatosEncuesta.Cliente_Telefono, '')
           AND ISNULL(C.Email, '') = ISNULL(DatosEncuesta.Cliente_Email, '')
           AND ISNULL(C.Domicilio, '') = ISNULL(DatosEncuesta.Cliente_Domicilio, '')
           AND ISNULL(C.Fecha_Nac, '19000101') = ISNULL(DatosEncuesta.Cliente_Fecha_Nac, '19000101')
           AND C.ID_Localidad = L.ID_Localidad
        INNER JOIN [MID_ENGINEERS].Agente AG
            ON AG.Agente_Legajo = DatosEncuesta.Agente_Legajo
        WHERE DatosEncuesta.Codigo_Encuesta IS NOT NULL
          AND DatosEncuesta.Agente_Legajo IS NOT NULL
    ) AS DatosFinales
    WHERE DatosFinales.Fila = 1
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Encuesta_Satisfaccion ES
          WHERE ES.Agente_Legajo = DatosFinales.Agente_Legajo
            AND ES.ID_Cliente = DatosFinales.ID_Cliente
            AND ISNULL(ES.Comentario, '') = ISNULL(DatosFinales.Comentario, '')
            AND ISNULL(ES.Fecha_Realizacion, '19000101') = ISNULL(DatosFinales.Fecha_Realizacion, '19000101')
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Venta
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Venta (
        Nro_Venta,
        Fecha_Venta,
        Subtotal,
        Descuento,
        Importe_Total,
        ID_Cliente,
        Agente_Legajo,
        ID_Canal,
        ID_Medio_Pago
    )
    SELECT
        DatosFinales.Nro_Venta,
        DatosFinales.Fecha_Venta,
        DatosFinales.Subtotal,
        DatosFinales.Descuento,
        DatosFinales.Importe_Total,
        DatosFinales.ID_Cliente,
        DatosFinales.Agente_Legajo,
        DatosFinales.ID_Canal,
        DatosFinales.ID_Medio_Pago
    FROM (
        SELECT
            DatosVenta.Nro_Venta,
            DatosVenta.Fecha_Venta,
            DatosVenta.Subtotal,
            DatosVenta.Descuento,
            DatosVenta.Importe_Total,
            C.ID_Cliente,
            AG.Agente_Legajo,
            CV.ID_Canal,
            MP.ID_Medio_Pago,

            ROW_NUMBER() OVER (
                PARTITION BY DatosVenta.Nro_Venta
                ORDER BY DatosVenta.Nro_Venta
            ) AS Fila
        FROM (
            SELECT
                Venta_Nro_Venta AS Nro_Venta,
                Venta_Fecha_Venta AS Fecha_Venta,
                Venta_Subtotal AS Subtotal,
                Venta_Descuento AS Descuento,
                Venta_Importe_Total AS Importe_Total,

                NULLIF(LTRIM(RTRIM(Venta_Canal_Venta)), '') AS Canal_Venta,
                NULLIF(LTRIM(RTRIM(Venta_Medio_Pago)), '') AS Medio_Pago,

                Agente_Legajo AS Agente_Legajo,

                NULLIF(LTRIM(RTRIM(Cliente_Nombre)), '') AS Cliente_Nombre,
                NULLIF(LTRIM(RTRIM(Cliente_Apellido)), '') AS Cliente_Apellido,
                NULLIF(LTRIM(RTRIM(Cliente_Dni)), '') AS Cliente_DNI,
                NULLIF(LTRIM(RTRIM(Cliente_Tel)), '') AS Cliente_Telefono,
                NULLIF(LTRIM(RTRIM(Cliente_Mail)), '') AS Cliente_Email,
                NULLIF(LTRIM(RTRIM(Cliente_Direccion)), '') AS Cliente_Domicilio,
                Cliente_Fecha_Nac AS Cliente_Fecha_Nac,
                NULLIF(LTRIM(RTRIM(Cliente_Localidad)), '') AS Cliente_Localidad,
                NULLIF(LTRIM(RTRIM(Cliente_Provincia)), '') AS Cliente_Provincia
            FROM gd_esquema.Maestra
        ) AS DatosVenta
        INNER JOIN [MID_ENGINEERS].Provincia PR
            ON PR.Nombre = DatosVenta.Cliente_Provincia
        
        INNER JOIN [MID_ENGINEERS].Localidad L
            ON L.Nombre = DatosVenta.Cliente_Localidad
           AND L.ID_Provincia = PR.ID_Provincia

        INNER JOIN [MID_ENGINEERS].Cliente C
            ON C.Nombre = DatosVenta.Cliente_Nombre
           AND C.Apellido = DatosVenta.Cliente_Apellido
           AND C.DNI = DatosVenta.Cliente_DNI
           AND ISNULL(C.Telefono, '') = ISNULL(DatosVenta.Cliente_Telefono, '')
           AND ISNULL(C.Email, '') = ISNULL(DatosVenta.Cliente_Email, '')
           AND ISNULL(C.Domicilio, '') = ISNULL(DatosVenta.Cliente_Domicilio, '')
           AND ISNULL(C.Fecha_Nac, '19000101') = ISNULL(DatosVenta.Cliente_Fecha_Nac, '19000101')
           AND C.ID_Localidad = L.ID_Localidad

        INNER JOIN [MID_ENGINEERS].Agente AG
            ON AG.Agente_Legajo = DatosVenta.Agente_Legajo

        INNER JOIN [MID_ENGINEERS].Canal_Venta CV
            ON CV.Descripcion = DatosVenta.Canal_Venta

        INNER JOIN [MID_ENGINEERS].Medio_Pago MP
            ON MP.Descripcion = DatosVenta.Medio_Pago

        WHERE DatosVenta.Nro_Venta IS NOT NULL
          AND DatosVenta.Fecha_Venta IS NOT NULL
          AND DatosVenta.Subtotal IS NOT NULL
          AND DatosVenta.Descuento IS NOT NULL
          AND DatosVenta.Importe_Total IS NOT NULL
          AND DatosVenta.Agente_Legajo IS NOT NULL
          AND DatosVenta.Canal_Venta IS NOT NULL
          AND DatosVenta.Medio_Pago IS NOT NULL
    ) AS DatosFinales
    WHERE DatosFinales.Fila = 1
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Venta V
          WHERE V.Nro_Venta = DatosFinales.Nro_Venta
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Propuesta
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Propuesta (
        Nro_Propuesta, Nro_Solicitud, Agente_Legajo, Fecha, Vigencia, Fecha_Desde,
        Fecha_Hasta, Subtotal, Descuento, Importe_Total, ID_Estado
    )
    SELECT
        DatosFinales.Nro_Propuesta, DatosFinales.Nro_Solicitud, DatosFinales.Agente_Legajo,
        DatosFinales.Fecha, DatosFinales.Vigencia, DatosFinales.Fecha_Desde, DatosFinales.Fecha_Hasta,
        DatosFinales.Subtotal, DatosFinales.Descuento, DatosFinales.Importe_Total,
        DatosFinales.ID_Estado
    FROM (
        SELECT
            DatosPropuesta.Nro_Propuesta, S.Nro_Solicitud, AG.Agente_Legajo,
            DatosPropuesta.Fecha, DatosPropuesta.Vigencia, DatosPropuesta.Fecha_Desde, DatosPropuesta.Fecha_Hasta,
            DatosPropuesta.Subtotal, DatosPropuesta.Descuento, DatosPropuesta.Importe_Total,
            E.ID_Estado,
            ROW_NUMBER() OVER (PARTITION BY DatosPropuesta.Nro_Propuesta ORDER BY (SELECT 1)) AS Fila
        FROM (
            SELECT
                Propuesta_Nro_Propuesta AS Nro_Propuesta,
                Solicitud_Nro_Solicitud AS Nro_Solicitud,
                Propuesta_Fecha_Emision AS Fecha,
                Propuesta_Vigencia_Hasta AS Vigencia,
                Propuesta_Fecha_Desde AS Fecha_Desde,
                Propuesta_Fecha_Hasta AS Fecha_Hasta,
                Propuesta_Subtotal AS Subtotal,
                Propuesta_Descuento AS Descuento,
                Propuesta_Importe_Total AS Importe_Total,
                NULLIF(LTRIM(RTRIM(Propuesta_Estado)), '') AS Estado,
                Agente_Legajo AS Agente_Legajo
            FROM gd_esquema.Maestra
        ) AS DatosPropuesta
        INNER JOIN [MID_ENGINEERS].Solicitud S
            ON S.Nro_Solicitud = DatosPropuesta.Nro_Solicitud
        INNER JOIN [MID_ENGINEERS].Agente AG
            ON AG.Agente_Legajo = DatosPropuesta.Agente_Legajo
        INNER JOIN [MID_ENGINEERS].Estado E
            ON E.Descripcion = DatosPropuesta.Estado
        WHERE DatosPropuesta.Nro_Propuesta IS NOT NULL
          AND DatosPropuesta.Nro_Solicitud IS NOT NULL
          AND DatosPropuesta.Agente_Legajo IS NOT NULL
          AND DatosPropuesta.Estado IS NOT NULL
    ) AS DatosFinales
    WHERE DatosFinales.Fila = 1
      AND NOT EXISTS (
          SELECT 1 FROM [MID_ENGINEERS].Propuesta P WHERE P.Nro_Propuesta = DatosFinales.Nro_Propuesta
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Venta_Propuesta
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO [MID_ENGINEERS].Venta_Propuesta (Nro_Propuesta, Nro_Venta)
    SELECT DISTINCT
        M.Propuesta_Nro_Propuesta,
        M.Venta_Nro_Venta
    FROM gd_esquema.Maestra M
    INNER JOIN [MID_ENGINEERS].Propuesta P ON P.Nro_Propuesta = M.Propuesta_Nro_Propuesta
    INNER JOIN [MID_ENGINEERS].Venta V ON V.Nro_Venta = M.Venta_Nro_Venta
    WHERE M.Propuesta_Nro_Propuesta IS NOT NULL
        AND M.Venta_Nro_Venta IS NOT NULL
        AND NOT EXISTS (
            SELECT 1 FROM [MID_ENGINEERS].Venta_Propuesta VP
            WHERE VP.Nro_Propuesta = M.Propuesta_Nro_Propuesta
        );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Detalle_Encuesta
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Detalle_Encuesta (
        Codigo_Encuesta,
        ID_Aspecto,
        Puntaje
    )
    SELECT
        DatosFinales.Codigo_Encuesta,
        DatosFinales.ID_Aspecto,
        DatosFinales.Puntaje
    FROM (
        SELECT
            ES.Codigo_Encuesta,
            AE.ID_Aspecto,
            DatosDetalleEncuesta.Puntaje,

            ROW_NUMBER() OVER (
                PARTITION BY ES.Codigo_Encuesta, AE.ID_Aspecto
                ORDER BY (SELECT 1)
            ) AS Fila
        FROM (
            SELECT
                Encuesta_Codigo_Encuesta AS Codigo_Encuesta,
                NULLIF(LTRIM(RTRIM(Aspecto_Aspecto)), '') AS Aspecto,
                Detalle_Encuesta_Puntaje AS Puntaje
            FROM gd_esquema.Maestra
        ) AS DatosDetalleEncuesta

        INNER JOIN [MID_ENGINEERS].Encuesta_Satisfaccion ES
            ON ES.Codigo_Encuesta = DatosDetalleEncuesta.Codigo_Encuesta

        INNER JOIN [MID_ENGINEERS].Aspecto_Evaluado AE
            ON AE.Descripcion = DatosDetalleEncuesta.Aspecto

        WHERE DatosDetalleEncuesta.Codigo_Encuesta IS NOT NULL
          AND DatosDetalleEncuesta.Aspecto IS NOT NULL
          AND DatosDetalleEncuesta.Puntaje IS NOT NULL
    ) AS DatosFinales
    WHERE DatosFinales.Fila = 1
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Detalle_Encuesta DE
          WHERE DE.Codigo_Encuesta = DatosFinales.Codigo_Encuesta
            AND DE.ID_Aspecto = DatosFinales.ID_Aspecto
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Detalle_Propuesta_Vuelo
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO [MID_ENGINEERS].Detalle_Propuesta_Vuelo (
        ID_Vuelo, Nro_Propuesta, Precio_Unitario, Subtotal, Cantidad
    )
    SELECT
        DatosFinales.ID_Vuelo, DatosFinales.Nro_Propuesta,
        DatosFinales.Precio_Unitario, DatosFinales.Subtotal, DatosFinales.Cantidad
    FROM (
        SELECT
            V.ID_Vuelo, P.Nro_Propuesta, Datos.Precio_Unitario, Datos.Subtotal, Datos.Cantidad,
            ROW_NUMBER() OVER (PARTITION BY V.ID_Vuelo, P.Nro_Propuesta ORDER BY (SELECT 1)) AS Fila
        FROM (
            SELECT
                NULLIF(LTRIM(RTRIM(Aerolinea_Codigo)), '') AS Codigo_Aerolinea,
                NULLIF(LTRIM(RTRIM(Aeropuerto_Salida_Codigo)), '') AS Codigo_Aeropuerto_Salida,
                NULLIF(LTRIM(RTRIM(Aeropuerto_Llegada_Codigo)), '') AS Codigo_Aeropuerto_Llegada,
                Vuelo_Fecha_Salida AS Fecha_Salida,
                NULLIF(LTRIM(RTRIM(Vuelo_Horario_Salida)), '') AS Horario_Salida,
                Propuesta_Nro_Propuesta AS Nro_Propuesta,
                Detalle_Propuesta_Vuelo_Precio AS Precio_Unitario,
                Detalle_Propuesta_Vuelo_Subtotal AS Subtotal,
                Detalle_Propuesta_Vuelo_Cant_Pasajes AS Cantidad
            FROM gd_esquema.Maestra
        ) AS Datos
        INNER JOIN [MID_ENGINEERS].Vuelo V
            ON V.Codigo_Aerolinea = Datos.Codigo_Aerolinea
           AND V.Codigo_Aeropuerto_Salida = Datos.Codigo_Aeropuerto_Salida
           AND V.Codigo_Aeropuerto_Llegada = Datos.Codigo_Aeropuerto_Llegada
           AND V.Fecha_Salida = Datos.Fecha_Salida
           AND V.Horario_Salida = Datos.Horario_Salida
        INNER JOIN [MID_ENGINEERS].Propuesta P
            ON P.Nro_Propuesta = Datos.Nro_Propuesta
        WHERE Datos.Cantidad IS NOT NULL AND Datos.Nro_Propuesta IS NOT NULL
    ) AS DatosFinales
    WHERE DatosFinales.Fila = 1
      AND NOT EXISTS (
          SELECT 1 FROM [MID_ENGINEERS].Detalle_Propuesta_Vuelo DPV
          WHERE DPV.ID_Vuelo = DatosFinales.ID_Vuelo AND DPV.Nro_Propuesta = DatosFinales.Nro_Propuesta
      );
END
GO



CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Detalle_Propuesta_Hospedaje
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO [MID_ENGINEERS].Detalle_Propuesta_Hospedaje (
        Nro_Propuesta, ID_Habitacion, Fecha_Desde, Fecha_Hasta, Cantidad, Precio_Unitario, Subtotal
    )
    SELECT
        DatosFinales.Nro_Propuesta, DatosFinales.ID_Habitacion, DatosFinales.Fecha_Desde,
        DatosFinales.Fecha_Hasta, DatosFinales.Cantidad, DatosFinales.Precio_Unitario, DatosFinales.Subtotal
    FROM (
        SELECT
            P.Nro_Propuesta, HA.ID_Habitacion, Datos.Fecha_Desde, Datos.Fecha_Hasta,
            Datos.Cantidad, Datos.Precio_Unitario, Datos.Subtotal,
            ROW_NUMBER() OVER (PARTITION BY P.Nro_Propuesta, HA.ID_Habitacion ORDER BY (SELECT 1)) AS Fila
        FROM (
            SELECT
                Propuesta_Nro_Propuesta AS Nro_Propuesta,
                NULLIF(LTRIM(RTRIM(Hospedaje_Nombre)), '') AS Hospedaje_Nombre,
                NULLIF(LTRIM(RTRIM(Hospedaje_Direccion)), '') AS Hospedaje_Direccion,
                NULLIF(LTRIM(RTRIM(Hospedaje_Ciudad)), '') AS Hospedaje_Ciudad,
                NULLIF(LTRIM(RTRIM(Hospedaje_Pais)), '') AS Hospedaje_Pais,
                Hospedaje_Incluye_Desayuno AS Hospedaje_Incluye_Desayuno,
                NULLIF(LTRIM(RTRIM(Hospedaje_Check_In)), '') AS Hospedaje_Check_In,
                NULLIF(LTRIM(RTRIM(Hospedaje_Check_Out)), '') AS Hospedaje_Check_Out,
                NULLIF(LTRIM(RTRIM(Habitacion_Nombre)), '') AS Habitacion_Nombre,
                NULLIF(LTRIM(RTRIM(Habitacion_Descripcion)), '') AS Habitacion_Descripcion,
                Habitacion_Precio_Noche AS Habitacion_Precio,
                Detalle_Propuesta_Hospedaje_Fecha_Desde AS Fecha_Desde,
                Detalle_Propuesta_Hospedaje_Fecha_Hasta AS Fecha_Hasta,
                Detalle_Propuesta_Hospedaje_Cant AS Cantidad,
                Detalle_Propuesta_Hospedaje_Precio AS Precio_Unitario,
                Detalle_Propuesta_Hospedaje_Subtotal AS Subtotal
            FROM gd_esquema.Maestra
        ) AS Datos
        INNER JOIN [MID_ENGINEERS].Propuesta P
            ON P.Nro_Propuesta = Datos.Nro_Propuesta
        INNER JOIN [MID_ENGINEERS].Pais PA
            ON PA.Nombre = Datos.Hospedaje_Pais
        INNER JOIN [MID_ENGINEERS].Ciudad C
            ON C.Nombre = Datos.Hospedaje_Ciudad AND C.ID_Pais = PA.ID_Pais
        INNER JOIN [MID_ENGINEERS].Hospedaje H
            ON H.Nombre = Datos.Hospedaje_Nombre
            AND ISNULL(H.Direccion, '') = ISNULL(Datos.Hospedaje_Direccion, '')
            AND H.ID_Ciudad = C.ID_Ciudad
            AND ISNULL(CAST(H.Incluye_Desayuno AS INT), -1) = ISNULL(CAST(Datos.Hospedaje_Incluye_Desayuno AS INT), -1)
            AND ISNULL(H.Check_In, '') = ISNULL(Datos.Hospedaje_Check_In, '')
            AND ISNULL(H.Check_Out, '') = ISNULL(Datos.Hospedaje_Check_Out, '')
        INNER JOIN [MID_ENGINEERS].Tipo_Habitacion TH
            ON TH.Descripcion = Datos.Habitacion_Nombre
        INNER JOIN [MID_ENGINEERS].Habitacion HA
            ON HA.ID_Hospedaje = H.ID_Hospedaje
           AND HA.ID_Tipo_Habitacion = TH.ID_Tipo_Habitacion
           AND ISNULL(HA.Precio_Estandar, -1) = ISNULL(Datos.Habitacion_Precio, -1)
           AND ISNULL(HA.Habitacion_Descripcion, '') = ISNULL(Datos.Habitacion_Descripcion, '')
        WHERE Datos.Cantidad IS NOT NULL AND Datos.Nro_Propuesta IS NOT NULL
    ) AS DatosFinales
    WHERE DatosFinales.Fila = 1
      AND NOT EXISTS (
          SELECT 1 FROM [MID_ENGINEERS].Detalle_Propuesta_Hospedaje DPH
          WHERE DPH.Nro_Propuesta = DatosFinales.Nro_Propuesta AND DPH.ID_Habitacion = DatosFinales.ID_Habitacion
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Detalle_Venta_Vuelo
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [MID_ENGINEERS].Detalle_Venta_Vuelo (
        Nro_Venta,
        ID_Vuelo,
        Cantidad_Pasajes,
        Precio_Unitario,
        Subtotal,
        Cod_Reserva
    )
    SELECT
        DatosFinales.Nro_Venta,
        DatosFinales.ID_Vuelo,
        DatosFinales.Cantidad_Pasajes,
        DatosFinales.Precio_Unitario,
        DatosFinales.Subtotal,
        DatosFinales.Cod_Reserva
    FROM (
        SELECT
            VE.Nro_Venta,
            V.ID_Vuelo,
            Datos.Cantidad_Pasajes,
            Datos.Precio_Unitario,
            Datos.Subtotal,
            Datos.Cod_Reserva,
            ROW_NUMBER() OVER (
                PARTITION BY VE.Nro_Venta, V.ID_Vuelo
                ORDER BY VE.Nro_Venta, V.ID_Vuelo
            ) AS Fila
        FROM (
            SELECT
                Venta_Nro_Venta AS Nro_Venta,

                NULLIF(LTRIM(RTRIM(Aerolinea_Codigo)), '') AS Codigo_Aerolinea,
                NULLIF(LTRIM(RTRIM(Aeropuerto_Salida_Codigo)), '') AS Codigo_Aeropuerto_Salida,
                NULLIF(LTRIM(RTRIM(Aeropuerto_Llegada_Codigo)), '') AS Codigo_Aeropuerto_Llegada,
                Vuelo_Fecha_Salida AS Fecha_Salida,
                NULLIF(LTRIM(RTRIM(Vuelo_Horario_Salida)), '') AS Horario_Salida,

                Detalle_Venta_Vuelo_Cantidad_Pasajes AS Cantidad_Pasajes,
                Detalle_Venta_Vuelo_Precio_Unitario AS Precio_Unitario,
                Detalle_Venta_Vuelo_Subtotal AS Subtotal,
                NULLIF(LTRIM(RTRIM(Detalle_Venta_Vuelo_Cod_Reserva)), '') AS Cod_Reserva
            FROM gd_esquema.Maestra
        ) AS Datos
        INNER JOIN [MID_ENGINEERS].Venta VE
            ON VE.Nro_Venta = Datos.Nro_Venta
        INNER JOIN [MID_ENGINEERS].Vuelo V
            ON V.Codigo_Aerolinea = Datos.Codigo_Aerolinea
           AND V.Codigo_Aeropuerto_Salida = Datos.Codigo_Aeropuerto_Salida
           AND V.Codigo_Aeropuerto_Llegada = Datos.Codigo_Aeropuerto_Llegada
           AND V.Fecha_Salida = Datos.Fecha_Salida
           AND V.Horario_Salida = Datos.Horario_Salida
        WHERE Datos.Cantidad_Pasajes IS NOT NULL
    ) AS DatosFinales
    WHERE DatosFinales.Fila = 1
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Detalle_Venta_Vuelo DVV
          WHERE DVV.Nro_Venta = DatosFinales.Nro_Venta
            AND DVV.ID_Vuelo = DatosFinales.ID_Vuelo
      );
END
GO


CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Detalle_Venta_Hospedaje
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO [MID_ENGINEERS].Detalle_Venta_Hospedaje (
        Nro_Venta,
        ID_Habitacion,
        Fecha_Desde,
        Fecha_Hasta,
        Cantidad,
        Precio_Unitario,
        Subtotal,
        Cod_Reserva
    )
    SELECT DISTINCT
        VE.Nro_Venta,
        HA.ID_Habitacion,
        Datos.Fecha_Desde,
        Datos.Fecha_Hasta,
        Datos.Cantidad,
        Datos.Precio_Unitario,
        Datos.Subtotal,
        Datos.Cod_Reserva
    FROM (
        SELECT
            Venta_Nro_Venta AS Nro_Venta,

            NULLIF(LTRIM(RTRIM(Hospedaje_Nombre)), '') AS Hospedaje_Nombre,
            NULLIF(LTRIM(RTRIM(Hospedaje_Direccion)), '') AS Hospedaje_Direccion,
            NULLIF(LTRIM(RTRIM(Hospedaje_Ciudad)), '') AS Hospedaje_Ciudad,
            NULLIF(LTRIM(RTRIM(Hospedaje_Pais)), '') AS Hospedaje_Pais,
            Hospedaje_Incluye_Desayuno AS Hospedaje_Incluye_Desayuno,
            NULLIF(LTRIM(RTRIM(Hospedaje_Check_In)), '') AS Hospedaje_Check_In,
            NULLIF(LTRIM(RTRIM(Hospedaje_Check_Out)), '') AS Hospedaje_Check_Out,

            NULLIF(LTRIM(RTRIM(Habitacion_Nombre)), '') AS Habitacion_Nombre,
            NULLIF(LTRIM(RTRIM(Habitacion_Descripcion)), '') AS Habitacion_Descripcion,
            Habitacion_Precio_Noche AS Habitacion_Precio,

            Detalle_Venta_Hospedaje_Fecha_Desde AS Fecha_Desde,
            Detalle_Venta_Hospedaje_Fecha_Hasta AS Fecha_Hasta,
            Detalle_Venta_Hospedaje_Cantidad AS Cantidad,
            Detalle_Venta_Hospedaje_Precio_Unitario AS Precio_Unitario,
            Detalle_Venta_Hospedaje_Subtotal AS Subtotal,
            NULLIF(LTRIM(RTRIM(Detalle_Venta_Hospedaje_Cod_Reserva)), '') AS Cod_Reserva
        FROM gd_esquema.Maestra
    ) AS Datos
    INNER JOIN [MID_ENGINEERS].Venta VE
        ON VE.Nro_Venta = Datos.Nro_Venta
    INNER JOIN [MID_ENGINEERS].Pais PA
        ON PA.Nombre = Datos.Hospedaje_Pais
    INNER JOIN [MID_ENGINEERS].Ciudad C
        ON C.Nombre = Datos.Hospedaje_Ciudad
       AND C.ID_Pais = PA.ID_Pais
    INNER JOIN [MID_ENGINEERS].Hospedaje H
        ON H.Nombre = Datos.Hospedaje_Nombre
       AND ISNULL(H.Direccion, '') = ISNULL(Datos.Hospedaje_Direccion, '')
       AND H.ID_Ciudad = C.ID_Ciudad
       AND ISNULL(CAST(H.Incluye_Desayuno AS INT), -1) = ISNULL(CAST(Datos.Hospedaje_Incluye_Desayuno AS INT), -1)
       AND ISNULL(H.Check_In, '') = ISNULL(Datos.Hospedaje_Check_In, '')
       AND ISNULL(H.Check_Out, '') = ISNULL(Datos.Hospedaje_Check_Out, '')
    INNER JOIN [MID_ENGINEERS].Tipo_Habitacion TH
        ON TH.Descripcion = Datos.Habitacion_Nombre
    INNER JOIN [MID_ENGINEERS].Habitacion HA
        ON HA.ID_Hospedaje = H.ID_Hospedaje
       AND HA.ID_Tipo_Habitacion = TH.ID_Tipo_Habitacion
       AND ISNULL(HA.Precio_Estandar, -1) = ISNULL(Datos.Habitacion_Precio, -1)
       AND ISNULL(HA.Habitacion_Descripcion, '') = ISNULL(Datos.Habitacion_Descripcion, '')
    WHERE Datos.Cantidad IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Detalle_Venta_Hospedaje DVH
          WHERE DVH.Nro_Venta = VE.Nro_Venta
            AND DVH.ID_Habitacion = HA.ID_Habitacion
            AND ISNULL(DVH.Fecha_Desde, '19000101') = ISNULL(Datos.Fecha_Desde, '19000101')
            AND ISNULL(DVH.Fecha_Hasta, '19000101') = ISNULL(Datos.Fecha_Hasta, '19000101')
            AND DVH.Cantidad = Datos.Cantidad
            AND ISNULL(DVH.Precio_Unitario, -1) = ISNULL(Datos.Precio_Unitario, -1)
            AND ISNULL(DVH.Subtotal, -1) = ISNULL(Datos.Subtotal, -1)
            AND ISNULL(DVH.Cod_Reserva, '') = ISNULL(Datos.Cod_Reserva, '')
      );
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Detalle_Venta_Excursion
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO [MID_ENGINEERS].Detalle_Venta_Excursion (
        Nro_Venta,
        ID_Excursion,
        Fecha_Reserva,
        Cantidad,
        Precio_Unitario,
        Subtotal,
        Cod_Reserva
    )
    SELECT DISTINCT
        VE.Nro_Venta,
        E.ID_Excursion,
        Datos.Fecha_Reserva,
        Datos.Cantidad,
        Datos.Precio_Unitario,
        Datos.Subtotal,
        Datos.Cod_Reserva
    FROM (
        SELECT
            Venta_Nro_Venta AS Nro_Venta,

            NULLIF(LTRIM(RTRIM(Excursion_Nombre)), '') AS Excursion_Nombre,
            NULLIF(LTRIM(RTRIM(Excursion_Descripcion)), '') AS Excursion_Descripcion,
            NULLIF(LTRIM(RTRIM(Excursion_Horario)), '') AS Excursion_Horario,
            Excursion_Duracion AS Excursion_Duracion,
            Excursion_Precio AS Excursion_Precio,

            NULLIF(LTRIM(RTRIM(Proveedor_Nombre)), '') AS Proveedor_Nombre,
            NULLIF(LTRIM(RTRIM(Proveedor_Telefono)), '') AS Proveedor_Telefono,
            NULLIF(LTRIM(RTRIM(Proveedor_Mail)), '') AS Proveedor_Mail,

            Detalle_Venta_Excursion_Fecha_Reserva AS Fecha_Reserva,
            Detalle_Venta_Excursion_Cant AS Cantidad,
            Detalle_Venta_Excursion_Precio_Unitario AS Precio_Unitario,
            Detalle_Venta_Excursion_Subtotal AS Subtotal,
            NULLIF(LTRIM(RTRIM(Detalle_Venta_Excursion_Cod_Reserva)), '') AS Cod_Reserva
        FROM gd_esquema.Maestra
    ) AS Datos
    INNER JOIN [MID_ENGINEERS].Venta VE
        ON VE.Nro_Venta = Datos.Nro_Venta
    INNER JOIN [MID_ENGINEERS].Proveedor P
        ON P.Nombre = Datos.Proveedor_Nombre
       AND ISNULL(P.Telefono, '') = ISNULL(Datos.Proveedor_Telefono, '')
       AND ISNULL(P.Mail, '') = ISNULL(Datos.Proveedor_Mail, '')
    INNER JOIN [MID_ENGINEERS].Excursion E
        ON E.Nombre = Datos.Excursion_Nombre
       AND E.Horario = Datos.Excursion_Horario
       AND E.Duracion = Datos.Excursion_Duracion
       AND E.ID_Proveedor = P.ID_Proveedor
       AND E.Precio = Datos.Excursion_Precio
    WHERE Datos.Cantidad IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM [MID_ENGINEERS].Detalle_Venta_Excursion DVE
          WHERE DVE.Nro_Venta = VE.Nro_Venta
            AND DVE.ID_Excursion = E.ID_Excursion
            AND ISNULL(DVE.Fecha_Reserva, '19000101') = ISNULL(Datos.Fecha_Reserva, '19000101')
            AND DVE.Cantidad = Datos.Cantidad
            AND ISNULL(DVE.Precio_Unitario, -1) = ISNULL(Datos.Precio_Unitario, -1)
            AND ISNULL(DVE.Subtotal, -1) = ISNULL(Datos.Subtotal, -1)
            AND ISNULL(DVE.Cod_Reserva, '') = ISNULL(Datos.Cod_Reserva, '')
      );
END
GO


CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_Detalle_Solicitud
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO [MID_ENGINEERS].Detalle_Solicitud (
        Nro_Solicitud, ID_Ciudad, Cantidad_Dias, Observaciones
    )
    SELECT
        DatosFinales.Nro_Solicitud, DatosFinales.ID_Ciudad,
        DatosFinales.Cantidad_Dias, DatosFinales.Observaciones
    FROM (
        SELECT
            S.Nro_Solicitud, CI.ID_Ciudad, Datos.Cantidad_Dias, Datos.Observaciones,
            ROW_NUMBER() OVER (PARTITION BY S.Nro_Solicitud, CI.ID_Ciudad ORDER BY (SELECT 1)) AS Fila
        FROM (
            SELECT
                Solicitud_Nro_Solicitud AS Nro_Solicitud,
                NULLIF(LTRIM(RTRIM(Detalle_Solicitud_Ciudad)), '') AS Ciudad,
                Detalle_Solicitud_Cant_Dias_Aprox AS Cantidad_Dias,
                NULLIF(LTRIM(RTRIM(Detalle_Solicitud_Observaciones)), '') AS Observaciones
            FROM gd_esquema.Maestra
        ) AS Datos
        INNER JOIN [MID_ENGINEERS].Solicitud S
            ON S.Nro_Solicitud = Datos.Nro_Solicitud
        INNER JOIN [MID_ENGINEERS].Ciudad CI
            ON CI.Nombre = Datos.Ciudad
        WHERE Datos.Nro_Solicitud IS NOT NULL
          AND Datos.Ciudad IS NOT NULL
          AND Datos.Cantidad_Dias IS NOT NULL
    ) AS DatosFinales
    WHERE DatosFinales.Fila = 1
      AND NOT EXISTS (
          SELECT 1 FROM [MID_ENGINEERS].Detalle_Solicitud DS
          WHERE DS.Nro_Solicitud = DatosFinales.Nro_Solicitud AND DS.ID_Ciudad = DatosFinales.ID_Ciudad
      );
END
GO


/*
----------------------------------------------------------------------------------------------------------
------------------------------------------ EJECUCION MIGRACIONES ------------------------------------------
----------------------------------------------------------------------------------------------------------
*/

EXEC [MID_ENGINEERS].Migrar_Provincia;
GO

EXEC [MID_ENGINEERS].Migrar_Canal_Venta;
GO

EXEC [MID_ENGINEERS].Migrar_Estado;
GO

EXEC [MID_ENGINEERS].Migrar_Aspecto_Evaluado;
GO

EXEC [MID_ENGINEERS].Migrar_Pais;
GO

EXEC [MID_ENGINEERS].Migrar_Alianza;
GO

EXEC [MID_ENGINEERS].Migrar_Tipo_Habitacion;
GO

EXEC [MID_ENGINEERS].Migrar_Proveedor;
GO

EXEC [MID_ENGINEERS].Migrar_Medio_Pago;
GO

EXEC [MID_ENGINEERS].Migrar_Localidad;
GO

EXEC [MID_ENGINEERS].Migrar_Ciudad;
GO

EXEC [MID_ENGINEERS].Migrar_Aerolinea;
GO

EXEC [MID_ENGINEERS].Migrar_Hospedaje;
GO

EXEC [MID_ENGINEERS].Migrar_Agencia;
GO

EXEC [MID_ENGINEERS].Migrar_Aeropuerto;
GO

EXEC [MID_ENGINEERS].Migrar_Cliente;
GO

EXEC [MID_ENGINEERS].Migrar_Agente;
GO

EXEC [MID_ENGINEERS].Migrar_Vuelo;
GO

EXEC [MID_ENGINEERS].Migrar_Excursion;
GO

EXEC [MID_ENGINEERS].Migrar_Habitacion;
GO

EXEC [MID_ENGINEERS].Migrar_Solicitud;
GO

EXEC [MID_ENGINEERS].Migrar_Encuesta_Satisfaccion;
GO

EXEC [MID_ENGINEERS].Migrar_Venta;
GO

EXEC [MID_ENGINEERS].Migrar_Propuesta;
GO

EXEC [MID_ENGINEERS].Migrar_Venta_Propuesta;
GO

EXEC [MID_ENGINEERS].Migrar_Detalle_Encuesta;
GO

EXEC [MID_ENGINEERS].Migrar_Detalle_Propuesta_Vuelo;
GO

EXEC [MID_ENGINEERS].Migrar_Detalle_Propuesta_Hospedaje;
GO

EXEC [MID_ENGINEERS].Migrar_Detalle_Venta_Vuelo;
GO

EXEC [MID_ENGINEERS].Migrar_Detalle_Venta_Hospedaje;
GO

EXEC [MID_ENGINEERS].Migrar_Detalle_Venta_Excursion;
GO

EXEC [MID_ENGINEERS].Migrar_Detalle_Solicitud;
GO
