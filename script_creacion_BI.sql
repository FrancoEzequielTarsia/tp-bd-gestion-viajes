/*
----------------------------------------------------------------------------------------------------------
------------------------------------------- CREACION DE LAS TABLAS BI ------------------------------------
----------------------------------------------------------------------------------------------------------
*/

CREATE TABLE [MID_ENGINEERS].BI_DIM_TIEMPO (
    ID INT IDENTITY(1,1) NOT NULL,
    Anio INT NOT NULL,
    Cuatrimestre INT NOT NULL,
    Mes INT NOT NULL,
    Temporada NVARCHAR(255) NOT NULL,

    CONSTRAINT PK_BI_DIM_TIEMPO PRIMARY KEY (ID),
    CONSTRAINT UQ_BI_DIM_TIEMPO UNIQUE (Anio, Mes)
);
GO

CREATE TABLE [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_CLIENTES (
    ID INT IDENTITY(1,1) NOT NULL,
    Descripcion NVARCHAR(255) NOT NULL,
    Edad_minima INT NOT NULL,
    Edad_maxima INT NOT NULL,

    CONSTRAINT PK_BI_DIM_RANGO_ETARIO_CLIENTES PRIMARY KEY (ID)
);
GO

CREATE TABLE [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_AGENTES (
    ID INT IDENTITY(1,1) NOT NULL,
    Descripcion NVARCHAR(255) NOT NULL,
    Edad_minima INT NOT NULL,
    Edad_maxima INT NOT NULL,

    CONSTRAINT PK_BI_DIM_RANGO_ETARIO_AGENTES PRIMARY KEY (ID)
);
GO

CREATE TABLE [MID_ENGINEERS].BI_DIM_CANAL_VENTA (
    ID INT IDENTITY(1,1) NOT NULL,
    Descripcion NVARCHAR(255) NOT NULL,
    
    CONSTRAINT PK_BI_DIM_CANAL_VENTA PRIMARY KEY (ID),
    CONSTRAINT UQ_BI_DIM_CANAL_VENTA UNIQUE (Descripcion)
);
GO

CREATE TABLE [MID_ENGINEERS].BI_DIM_TIPO_SERVICIO (
    ID INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(255) NOT NULL,

    CONSTRAINT PK_BI_DIM_TIPO_SERVICIO PRIMARY KEY (ID),
    CONSTRAINT UQ_BI_DIM_TIPO_SERVICIO UNIQUE (Nombre)
);
GO

CREATE TABLE [MID_ENGINEERS].BI_DIM_ESTADO_PROPUESTA (
    ID INT IDENTITY(1,1) NOT NULL,
    Descripcion NVARCHAR(255) NOT NULL,

    CONSTRAINT PK_BI_DIM_ESTADO_PROPUESTA PRIMARY KEY (ID),
    CONSTRAINT UQ_BI_DIM_ESTADO_PROPUESTA UNIQUE (Descripcion)
);
GO

CREATE TABLE [MID_ENGINEERS].BI_DIM_ASPECTO_EVALUADO (
    ID INT IDENTITY(1,1) NOT NULL,
    Descripcion NVARCHAR(255) NOT NULL,

    CONSTRAINT PK_BI_DIM_ASPECTO_EVALUADO PRIMARY KEY (ID),
    CONSTRAINT UQ_BI_DIM_ASPECTO_EVALUADO UNIQUE (Descripcion)
);
GO

-- HECHO VENTAS: grano = Tiempo(mes) x Rango etario cliente x Canal x Tipo de servicio.
-- Todas las ventas que comparten esa combinacion colapsan en una fila con medidas sumarizadas.
CREATE TABLE [MID_ENGINEERS].BI_FACT_VENTAS (
    ID INT IDENTITY(1,1) NOT NULL,
    Periodo_tiempo_ID INT NOT NULL,
    Rango_etario_cliente_ID INT NULL,
    Canal_venta_ID INT NOT NULL,
    Tipo_Servicio_ID INT NOT NULL,
    -- Campos precalculados (aditivos): la vista arma el ticket como SUM(Importe_Total)/SUM(Cantidad_Ventas)
    Cantidad_Ventas INT NOT NULL,
    Importe_Total DECIMAL(18,2) NOT NULL,
    CONSTRAINT PK_BI_FACT_VENTAS PRIMARY KEY (ID),
    CONSTRAINT FK_BI_FACT_VENTAS_Tiempo FOREIGN KEY (Periodo_tiempo_ID) REFERENCES [MID_ENGINEERS].BI_DIM_TIEMPO(ID),
    CONSTRAINT FK_BI_FACT_VENTAS_Rango FOREIGN KEY (Rango_etario_cliente_ID) REFERENCES [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_CLIENTES(ID),
    CONSTRAINT FK_BI_FACT_VENTAS_Canal FOREIGN KEY (Canal_venta_ID) REFERENCES [MID_ENGINEERS].BI_DIM_CANAL_VENTA(ID),
    CONSTRAINT FK_BI_FACT_VENTAS_Tipo FOREIGN KEY (Tipo_Servicio_ID) REFERENCES [MID_ENGINEERS].BI_DIM_TIPO_SERVICIO(ID)
);
GO

-- HECHO SOLICITUDES: grano = Tiempo(mes de la solicitud) x Rango etario cliente.
-- Se guarda la cantidad total y, por separado, la suma de dias de anticipacion y cuantas
-- solicitudes tenian anticipacion valida (para promediar sin sesgo con SUM/SUM).
CREATE TABLE [MID_ENGINEERS].BI_FACT_SOLICITUDES (
    ID INT IDENTITY(1,1) NOT NULL,
    Fecha_Solicitud_ID INT NULL,
    Rango_etario_cliente_ID INT NULL,
    Cantidad_Solicitudes INT NOT NULL,
    Cantidad_Con_Anticipacion INT NOT NULL,
    Suma_Dias_Anticipacion BIGINT NOT NULL,
    CONSTRAINT PK_BI_FACT_SOLICITUDES PRIMARY KEY (ID),
    CONSTRAINT FK_BI_FACT_SOLICITUDES_Tiempo FOREIGN KEY (Fecha_Solicitud_ID) REFERENCES [MID_ENGINEERS].BI_DIM_TIEMPO(ID),
    CONSTRAINT FK_BI_FACT_SOLICITUDES_Rango  FOREIGN KEY (Rango_etario_cliente_ID) REFERENCES [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_CLIENTES(ID)
);
GO

-- HECHO PROPUESTAS: grano = Estado x Tiempo_Emision x Tiempo_InicioViaje x Tiempo_Solicitud x Rango etario agente.
-- Tres dimensiones de tiempo con rol distinto (role-playing) porque las vistas 5/6/7 usan referencias
-- temporales diferentes. Cada medida promediable guarda su Suma + su Cantidad_Con_* (para SUM/SUM).
CREATE TABLE [MID_ENGINEERS].BI_FACT_PROPUESTAS (
    ID INT IDENTITY(1,1) NOT NULL,
    Estado_Propuesta_ID INT NOT NULL,
    Fecha_Emision_ID INT NULL,
    Fecha_Inicio_Viaje_ID INT NULL,
    Fecha_Solicitud_ID INT NULL,
    Rango_Etario_Agente_ID INT NULL,
    Cantidad_Propuestas INT NOT NULL,
    Suma_Monto DECIMAL(18,2) NOT NULL,
    Cantidad_Con_Monto INT NOT NULL,
    Suma_Dias_Respuesta BIGINT NOT NULL,
    Cantidad_Con_Respuesta INT NOT NULL,
    Suma_Desvio DECIMAL(18,2) NOT NULL,
    Cantidad_Con_Desvio INT NOT NULL,
    CONSTRAINT PK_BI_FACT_PROPUESTAS PRIMARY KEY (ID),
    CONSTRAINT FK_BI_FACT_PROPUESTAS_Estado FOREIGN KEY (Estado_Propuesta_ID) REFERENCES [MID_ENGINEERS].BI_DIM_ESTADO_PROPUESTA(ID),
    CONSTRAINT FK_BI_FACT_PROPUESTAS_Emision FOREIGN KEY (Fecha_Emision_ID) REFERENCES [MID_ENGINEERS].BI_DIM_TIEMPO(ID),
    CONSTRAINT FK_BI_FACT_PROPUESTAS_InicioViaje FOREIGN KEY (Fecha_Inicio_Viaje_ID) REFERENCES [MID_ENGINEERS].BI_DIM_TIEMPO(ID),
    CONSTRAINT FK_BI_FACT_PROPUESTAS_Solicitud FOREIGN KEY (Fecha_Solicitud_ID) REFERENCES [MID_ENGINEERS].BI_DIM_TIEMPO(ID),
    CONSTRAINT FK_BI_FACT_PROPUESTAS_Rango FOREIGN KEY (Rango_Etario_Agente_ID) REFERENCES [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_AGENTES(ID)
);
GO

-- HECHO ENCUESTAS: grano = Tiempo(mes de la encuesta) x Aspecto evaluado x Rango etario agente.
-- Suma_Puntaje + Cantidad_Valoraciones permiten el promedio como SUM/SUM en las vistas 9 y 10.
CREATE TABLE [MID_ENGINEERS].BI_FACT_ENCUESTAS (
    ID INT IDENTITY(1,1) NOT NULL,
    Aspecto_evaluado_ID INT NOT NULL,
    Fecha_Encuesta_ID INT NULL,
    Rango_Etario_Agente_ID INT NULL,
    Cantidad_Valoraciones INT NOT NULL,
    Suma_Puntaje BIGINT NOT NULL,
    CONSTRAINT PK_BI_FACT_ENCUESTAS PRIMARY KEY (ID),
    CONSTRAINT FK_BI_FACT_ENCUESTAS_Aspecto FOREIGN KEY (Aspecto_evaluado_ID) REFERENCES [MID_ENGINEERS].BI_DIM_ASPECTO_EVALUADO(ID),
    CONSTRAINT FK_BI_FACT_ENCUESTAS_Tiempo FOREIGN KEY (Fecha_Encuesta_ID) REFERENCES [MID_ENGINEERS].BI_DIM_TIEMPO(ID),
    CONSTRAINT FK_BI_FACT_ENCUESTAS_Rango FOREIGN KEY (Rango_Etario_Agente_ID) REFERENCES [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_AGENTES(ID)
);
GO

/*
----------------------------------------------------------------------------------------------------------
------------------------------------------- SPs BI -------------------------------------------------------
----------------------------------------------------------------------------------------------------------
*/
    
CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_BI_Dimensiones
AS
BEGIN
    SET NOCOUNT ON;

    
    INSERT INTO [MID_ENGINEERS].BI_DIM_TIEMPO (Anio, Mes, Cuatrimestre, Temporada)
    SELECT
        Fechas.Anio,
        Fechas.Mes,
        
        CASE WHEN Fechas.Mes BETWEEN 1 AND 4 THEN 1
             WHEN Fechas.Mes BETWEEN 5 AND 8 THEN 2
             ELSE 3 END,
        
        CASE WHEN Fechas.Mes BETWEEN 1 AND 3 THEN N'Verano'
             WHEN Fechas.Mes BETWEEN 4 AND 6 THEN N'Otoño'
             WHEN Fechas.Mes BETWEEN 7 AND 9 THEN N'Invierno'
             ELSE N'Primavera' END
    FROM (
        SELECT YEAR(Fecha_Venta) AS Anio, MONTH(Fecha_Venta) AS Mes FROM [MID_ENGINEERS].Venta WHERE Fecha_Venta IS NOT NULL
        UNION
        SELECT YEAR(Fecha), MONTH(Fecha) FROM [MID_ENGINEERS].Solicitud WHERE Fecha IS NOT NULL
        UNION
        SELECT YEAR(Fecha), MONTH(Fecha) FROM [MID_ENGINEERS].Propuesta WHERE Fecha IS NOT NULL
        UNION
        SELECT YEAR(Fecha_Desde), MONTH(Fecha_Desde) FROM [MID_ENGINEERS].Propuesta WHERE Fecha_Desde IS NOT NULL
        UNION
        SELECT YEAR(Fecha_Realizacion), MONTH(Fecha_Realizacion) FROM [MID_ENGINEERS].Encuesta_Satisfaccion WHERE Fecha_Realizacion IS NOT NULL
    ) AS Fechas;

    INSERT INTO [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_CLIENTES (Descripcion, Edad_minima, Edad_maxima)
    VALUES
        (N'Menores de 25 años',  0,  25),
        (N'Entre 25 y 35 años', 26,  35),
        (N'Entre 35 y 50 años', 36,  50),
        (N'Mayores de 50 años', 51, 150);

  
    INSERT INTO [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_AGENTES (Descripcion, Edad_minima, Edad_maxima)
    VALUES
        (N'Entre 25 y 35 años', 25,  35),
        (N'Entre 35 y 50 años', 36,  50),
        (N'Mayores de 50 años', 51, 150);

    
    INSERT INTO [MID_ENGINEERS].BI_DIM_TIPO_SERVICIO (Nombre)
    VALUES (N'Venta Directa'), (N'Propuesta a Medida');

    
    INSERT INTO [MID_ENGINEERS].BI_DIM_CANAL_VENTA (Descripcion) SELECT Descripcion FROM [MID_ENGINEERS].Canal_Venta;
    INSERT INTO [MID_ENGINEERS].BI_DIM_ESTADO_PROPUESTA (Descripcion) SELECT Descripcion FROM [MID_ENGINEERS].Estado;
    INSERT INTO [MID_ENGINEERS].BI_DIM_ASPECTO_EVALUADO (Descripcion) SELECT Descripcion FROM [MID_ENGINEERS].Aspecto_Evaluado;
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_BI_Fact_Ventas
AS
BEGIN
    SET NOCOUNT ON;
    -- Sumariza las ventas por combinacion de dimensiones: una fila por (Tiempo, Rango, Canal, Tipo).
    INSERT INTO [MID_ENGINEERS].BI_FACT_VENTAS (Periodo_tiempo_ID, Rango_etario_cliente_ID, Canal_venta_ID, Tipo_Servicio_ID, Cantidad_Ventas, Importe_Total)
    SELECT
        t.ID,
        rec.ID,
        dcv.ID,
        ts.ID,
        COUNT(*),                 -- Cantidad de ventas del grupo
        SUM(v.Importe_Total)      -- Importe total sumarizado del grupo
    FROM [MID_ENGINEERS].Venta v
    INNER JOIN [MID_ENGINEERS].Cliente c ON c.ID_Cliente = v.ID_Cliente
    INNER JOIN [MID_ENGINEERS].Canal_Venta cv ON cv.ID_Canal  = v.ID_Canal
    INNER JOIN [MID_ENGINEERS].BI_DIM_CANAL_VENTA dcv ON dcv.Descripcion = cv.Descripcion
    INNER JOIN [MID_ENGINEERS].BI_DIM_TIEMPO t ON t.Anio = YEAR(v.Fecha_Venta) AND t.Mes = MONTH(v.Fecha_Venta)
    LEFT  JOIN [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_CLIENTES rec
           ON DATEDIFF(YEAR, c.Fecha_Nac, v.Fecha_Venta) BETWEEN rec.Edad_minima AND rec.Edad_maxima
    INNER JOIN [MID_ENGINEERS].BI_DIM_TIPO_SERVICIO ts
           ON ts.Nombre = CASE WHEN EXISTS (SELECT 1 FROM [MID_ENGINEERS].Venta_Propuesta vp WHERE vp.Nro_Venta = v.Nro_Venta)
                               THEN N'Propuesta a Medida' ELSE N'Venta Directa' END
    GROUP BY t.ID, rec.ID, dcv.ID, ts.ID;
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_BI_Fact_Solicitudes
AS
BEGIN
    SET NOCOUNT ON;
    -- Sumariza las solicitudes por (Tiempo de la solicitud, Rango etario cliente).
    -- La anticipacion solo se acumula cuando ambas fechas existen; se cuenta aparte para promediar sin sesgo.
    INSERT INTO [MID_ENGINEERS].BI_FACT_SOLICITUDES (Fecha_Solicitud_ID, Rango_etario_cliente_ID, Cantidad_Solicitudes, Cantidad_Con_Anticipacion, Suma_Dias_Anticipacion)
    SELECT
        t.ID,
        rec.ID,
        COUNT(*),                                                                                              -- Cantidad total de solicitudes
        SUM(CASE WHEN s.Fecha IS NOT NULL AND s.Fecha_Inicio_Tentativa IS NOT NULL THEN 1 ELSE 0 END),         -- Solicitudes con anticipacion calculable
        ISNULL(SUM(DATEDIFF(DAY, s.Fecha, s.Fecha_Inicio_Tentativa)), 0)                                       -- Suma de dias de anticipacion (DATEDIFF nulo se ignora)
    FROM [MID_ENGINEERS].Solicitud s
    INNER JOIN [MID_ENGINEERS].Cliente c ON c.ID_Cliente = s.ID_Cliente
    LEFT JOIN [MID_ENGINEERS].BI_DIM_TIEMPO t ON t.Anio = YEAR(s.Fecha) AND t.Mes = MONTH(s.Fecha)
    LEFT JOIN [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_CLIENTES rec
           ON DATEDIFF(YEAR, c.Fecha_Nac, s.Fecha) BETWEEN rec.Edad_minima AND rec.Edad_maxima
    GROUP BY t.ID, rec.ID;
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_BI_Fact_Propuestas
AS
BEGIN
    SET NOCOUNT ON;
    -- Sumariza las propuestas por (Estado, Tiempo_Emision, Tiempo_InicioViaje, Tiempo_Solicitud, Rango agente).
    -- Cada metrica promediable guarda Suma_* y su Cantidad_Con_* (solo filas donde la metrica es calculable).
    INSERT INTO [MID_ENGINEERS].BI_FACT_PROPUESTAS (Estado_Propuesta_ID, Fecha_Emision_ID, Fecha_Inicio_Viaje_ID, Fecha_Solicitud_ID, Rango_Etario_Agente_ID, Cantidad_Propuestas, Suma_Monto, Cantidad_Con_Monto, Suma_Dias_Respuesta, Cantidad_Con_Respuesta, Suma_Desvio, Cantidad_Con_Desvio)
    SELECT
        dep.ID,
        te.ID,
        tiv.ID,
        tsol.ID,
        rea.ID,
        COUNT(*),                                                                                                       -- Cantidad de propuestas del grupo
        ISNULL(SUM(p.Importe_Total), 0),                                                                                -- Suma de importes (para cotizacion promedio)
        SUM(CASE WHEN p.Importe_Total IS NOT NULL THEN 1 ELSE 0 END),                                                   -- Propuestas con importe
        ISNULL(SUM(DATEDIFF(DAY, s.Fecha, p.Fecha)), 0),                                                                -- Suma de dias de respuesta
        SUM(CASE WHEN s.Fecha IS NOT NULL AND p.Fecha IS NOT NULL THEN 1 ELSE 0 END),                                   -- Propuestas con dias de respuesta calculables
        ISNULL(SUM(p.Importe_Total - s.Presupuesto_Estimado), 0),                                                       -- Suma de desvios (importe - presupuesto)
        SUM(CASE WHEN p.Importe_Total IS NOT NULL AND s.Presupuesto_Estimado IS NOT NULL THEN 1 ELSE 0 END)            -- Propuestas con desvio calculable
    FROM [MID_ENGINEERS].Propuesta p
    INNER JOIN [MID_ENGINEERS].Solicitud s ON s.Nro_Solicitud = p.Nro_Solicitud
    INNER JOIN [MID_ENGINEERS].Agente a ON a.Agente_Legajo = p.Agente_Legajo
    INNER JOIN [MID_ENGINEERS].Estado e ON e.ID_Estado = p.ID_Estado
    INNER JOIN [MID_ENGINEERS].BI_DIM_ESTADO_PROPUESTA dep ON dep.Descripcion = e.Descripcion
    LEFT JOIN [MID_ENGINEERS].BI_DIM_TIEMPO te ON te.Anio = YEAR(p.Fecha) AND te.Mes = MONTH(p.Fecha)
    LEFT JOIN [MID_ENGINEERS].BI_DIM_TIEMPO tiv ON tiv.Anio = YEAR(p.Fecha_Desde) AND tiv.Mes = MONTH(p.Fecha_Desde)
    LEFT JOIN [MID_ENGINEERS].BI_DIM_TIEMPO tsol ON tsol.Anio = YEAR(s.Fecha) AND tsol.Mes = MONTH(s.Fecha)
    LEFT JOIN [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_AGENTES rea
           ON DATEDIFF(YEAR, a.Fecha_Nac, p.Fecha) BETWEEN rea.Edad_minima AND rea.Edad_maxima
    GROUP BY dep.ID, te.ID, tiv.ID, tsol.ID, rea.ID;
END
GO

CREATE OR ALTER PROCEDURE [MID_ENGINEERS].Migrar_BI_Fact_Encuestas
AS
BEGIN
    SET NOCOUNT ON;
    -- Sumariza las valoraciones por (Tiempo de la encuesta, Aspecto, Rango etario agente).
    INSERT INTO [MID_ENGINEERS].BI_FACT_ENCUESTAS (Aspecto_evaluado_ID, Fecha_Encuesta_ID, Rango_Etario_Agente_ID, Cantidad_Valoraciones, Suma_Puntaje)
    SELECT
        dae.ID,
        t.ID,
        rea.ID,
        COUNT(*),           -- Cantidad de valoraciones del grupo
        SUM(de.Puntaje)     -- Suma de puntajes (para el promedio SUM/SUM en las vistas)
    FROM [MID_ENGINEERS].Detalle_Encuesta de
    INNER JOIN [MID_ENGINEERS].Encuesta_Satisfaccion enc ON enc.Codigo_Encuesta = de.Codigo_Encuesta
    INNER JOIN [MID_ENGINEERS].Aspecto_Evaluado asp ON asp.ID_Aspecto = de.ID_Aspecto
    INNER JOIN [MID_ENGINEERS].BI_DIM_ASPECTO_EVALUADO dae ON dae.Descripcion = asp.Descripcion
    INNER JOIN [MID_ENGINEERS].Agente a ON a.Agente_Legajo = enc.Agente_Legajo
    LEFT JOIN [MID_ENGINEERS].BI_DIM_TIEMPO t ON t.Anio = YEAR(enc.Fecha_Realizacion) AND t.Mes = MONTH(enc.Fecha_Realizacion)
    LEFT JOIN [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_AGENTES rea
           ON DATEDIFF(YEAR, a.Fecha_Nac, enc.Fecha_Realizacion) BETWEEN rea.Edad_minima AND rea.Edad_maxima
    GROUP BY dae.ID, t.ID, rea.ID;
END
GO

/*
----------------------------------------------------------------------------------------------------------
------------------------------------------- EJECUCION MIGRACION BI ----------------------------------------
----------------------------------------------------------------------------------------------------------
*/

EXEC [MID_ENGINEERS].Migrar_BI_Dimensiones;
EXEC [MID_ENGINEERS].Migrar_BI_Fact_Ventas;
EXEC [MID_ENGINEERS].Migrar_BI_Fact_Solicitudes;
EXEC [MID_ENGINEERS].Migrar_BI_Fact_Propuestas;
EXEC [MID_ENGINEERS].Migrar_BI_Fact_Encuestas;
GO

/*
----------------------------------------------------------------------------------------------------------
-------------------------------------------------- VISTAS BI ----------------------------------------------
----------------------------------------------------------------------------------------------------------
*/
    
/*
----------------------------------------------------------------------------------------------------------
VIEW 1 - TICKET PROMEDIO
Valor promedio de venta mensual según rango etario del cliente y canal de venta.
----------------------------------------------------------------------------------------------------------
*/

CREATE OR ALTER VIEW [MID_ENGINEERS].BI_VW_TICKET_PROMEDIO
AS
SELECT
    T.Anio,
    T.Mes,
    ISNULL(REC.Descripcion, N'Sin rango etario') AS Rango_Etario_Cliente,
    CV.Descripcion AS Canal_Venta,
    -- Ticket = importe total sumarizado / cantidad de ventas (promedio correcto al re-agrupar)
    CAST(SUM(FV.Importe_Total) / NULLIF(SUM(FV.Cantidad_Ventas), 0) AS DECIMAL(18,2)) AS Ticket_Promedio
FROM [MID_ENGINEERS].BI_FACT_VENTAS FV
INNER JOIN [MID_ENGINEERS].BI_DIM_TIEMPO T
    ON T.ID = FV.Periodo_tiempo_ID
LEFT JOIN [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_CLIENTES REC
    ON REC.ID = FV.Rango_etario_cliente_ID
INNER JOIN [MID_ENGINEERS].BI_DIM_CANAL_VENTA CV
    ON CV.ID = FV.Canal_venta_ID
GROUP BY
    T.Anio,
    T.Mes,
    ISNULL(REC.Descripcion, N'Sin rango etario'),
    CV.Descripcion;
GO

/*
----------------------------------------------------------------------------------------------------------
VIEW 2 - DISTRIBUCION DE FACTURACION
Porcentaje de facturacion correspondiente a cada tipo de servicio
para cada cuatrimestre de cada año.
----------------------------------------------------------------------------------------------------------
*/

CREATE OR ALTER VIEW [MID_ENGINEERS].BI_VW_DISTRIBUCION_FACTURACION
AS
SELECT
    T.Anio,
    T.Cuatrimestre,
    TS.Nombre AS Tipo_Servicio,
    SUM(FV.Importe_Total) AS Facturacion_Total,
    CAST(
        SUM(FV.Importe_Total) * 100.0 /
        NULLIF(
            SUM(SUM(FV.Importe_Total)) OVER (
                PARTITION BY T.Anio, T.Cuatrimestre
            ),
            0
        )
        AS DECIMAL(18,2)
    ) AS Porcentaje_Facturacion
FROM [MID_ENGINEERS].BI_FACT_VENTAS FV
INNER JOIN [MID_ENGINEERS].BI_DIM_TIEMPO T
    ON T.ID = FV.Periodo_tiempo_ID
INNER JOIN [MID_ENGINEERS].BI_DIM_TIPO_SERVICIO TS
    ON TS.ID = FV.Tipo_Servicio_ID
GROUP BY
    T.Anio,
    T.Cuatrimestre,
    TS.Nombre;
GO

/*
----------------------------------------------------------------------------------------------------------
VIEW 3 - RANKING DE SOLICITUDES POR TEMPORADA
Cantidad de solicitudes realizadas, agrupadas por temporada de cada año
y rango etario del cliente.
----------------------------------------------------------------------------------------------------------
*/

CREATE OR ALTER VIEW [MID_ENGINEERS].BI_VW_RANKING_SOLICITUDES_TEMPORADA
AS
SELECT
    T.Anio,
    T.Temporada,
    ISNULL(REC.Descripcion, N'Sin rango etario') AS Rango_Etario_Cliente,
    SUM(FS.Cantidad_Solicitudes) AS Cantidad_Solicitudes,
    RANK() OVER (
        PARTITION BY T.Anio, T.Temporada
        ORDER BY SUM(FS.Cantidad_Solicitudes) DESC
    ) AS Ranking
FROM [MID_ENGINEERS].BI_FACT_SOLICITUDES FS
INNER JOIN [MID_ENGINEERS].BI_DIM_TIEMPO T
    ON T.ID = FS.Fecha_Solicitud_ID
LEFT JOIN [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_CLIENTES REC
    ON REC.ID = FS.Rango_etario_cliente_ID
GROUP BY
    T.Anio,
    T.Temporada,
    ISNULL(REC.Descripcion, N'Sin rango etario');
GO

/*
----------------------------------------------------------------------------------------------------------
VIEW 4 - ANTICIPACION PROMEDIO DE SOLICITUDES
Promedio de días de anticipación con los que el cliente realiza la solicitud de viaje,
segmentado por rango etario del cliente y cuatrimestre.
----------------------------------------------------------------------------------------------------------
*/

CREATE OR ALTER VIEW [MID_ENGINEERS].BI_VW_ANTICIPACION_PROMEDIO_SOLICITUDES
AS
SELECT
    T.Anio,
    T.Cuatrimestre,
    ISNULL(REC.Descripcion, N'Sin rango etario') AS Rango_Etario_Cliente,
    -- Promedio = suma de dias / cantidad de solicitudes que tenian anticipacion calculable
    CAST(SUM(FS.Suma_Dias_Anticipacion) * 1.0 / NULLIF(SUM(FS.Cantidad_Con_Anticipacion), 0) AS DECIMAL(18,2)) AS Anticipacion_Promedio_Dias,
    SUM(FS.Cantidad_Con_Anticipacion) AS Cantidad_Solicitudes_Consideradas
FROM [MID_ENGINEERS].BI_FACT_SOLICITUDES FS
INNER JOIN [MID_ENGINEERS].BI_DIM_TIEMPO T
    ON T.ID = FS.Fecha_Solicitud_ID
LEFT JOIN [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_CLIENTES REC
    ON REC.ID = FS.Rango_etario_cliente_ID
GROUP BY
    T.Anio,
    T.Cuatrimestre,
    ISNULL(REC.Descripcion, N'Sin rango etario');
GO

/*
----------------------------------------------------------------------------------------------------------
VIEW 5 - TASA DE ACEPTACION DE PROPUESTAS
Porcentaje de propuestas aceptadas sobre el total de propuestas emitidas,
calculado por cuatrimestre.
----------------------------------------------------------------------------------------------------------
*/

CREATE OR ALTER VIEW [MID_ENGINEERS].BI_VW_TASA_ACEPTACION_PROPUESTAS
AS
SELECT
    T.Anio,
    T.Cuatrimestre,
    SUM(FP.Cantidad_Propuestas) AS Cantidad_Propuestas_Emitidas,
    SUM(
        CASE
            WHEN UPPER(EP.Descripcion) LIKE N'%ACEPT%' THEN FP.Cantidad_Propuestas
            ELSE 0
        END
    ) AS Cantidad_Propuestas_Aceptadas,
    CAST(
        SUM(
            CASE
                WHEN UPPER(EP.Descripcion) LIKE N'%ACEPT%' THEN FP.Cantidad_Propuestas
                ELSE 0
            END
        ) * 100.0 / NULLIF(SUM(FP.Cantidad_Propuestas), 0)
        AS DECIMAL(18,2)
    ) AS Tasa_Aceptacion_Porcentaje
FROM [MID_ENGINEERS].BI_FACT_PROPUESTAS FP
INNER JOIN [MID_ENGINEERS].BI_DIM_TIEMPO T
    ON T.ID = FP.Fecha_Emision_ID
INNER JOIN [MID_ENGINEERS].BI_DIM_ESTADO_PROPUESTA EP
    ON EP.ID = FP.Estado_Propuesta_ID
GROUP BY
    T.Anio,
    T.Cuatrimestre;
GO

/*
----------------------------------------------------------------------------------------------------------
VIEW 6 - COTIZACION PROMEDIO POR TEMPORADA
Importe promedio de las propuestas emitidas, agrupado por temporada y año.
Se considera como referencia temporal la fecha de inicio del viaje.
----------------------------------------------------------------------------------------------------------
*/

CREATE OR ALTER VIEW [MID_ENGINEERS].BI_VW_COTIZACION_PROMEDIO_TEMPORADA
AS
SELECT
    T.Anio,
    T.Temporada,
    CAST(SUM(FP.Suma_Monto) / NULLIF(SUM(FP.Cantidad_Con_Monto), 0) AS DECIMAL(18,2)) AS Cotizacion_Promedio,
    SUM(FP.Cantidad_Con_Monto) AS Cantidad_Propuestas_Consideradas
FROM [MID_ENGINEERS].BI_FACT_PROPUESTAS FP
INNER JOIN [MID_ENGINEERS].BI_DIM_TIEMPO T
    ON T.ID = FP.Fecha_Inicio_Viaje_ID
GROUP BY
    T.Anio,
    T.Temporada;
GO

/*
----------------------------------------------------------------------------------------------------------
VIEW 7 - TIEMPO PROMEDIO DE RESPUESTA
Tiempo promedio en días entre la fecha de solicitud y la fecha de emisión de la propuesta,
segmentado por rango etario del agente y mes.
Se considera como referencia temporal la fecha de solicitud.
----------------------------------------------------------------------------------------------------------
*/

CREATE OR ALTER VIEW [MID_ENGINEERS].BI_VW_TIEMPO_PROMEDIO_RESPUESTA
AS
SELECT
    T.Anio,
    T.Mes,
    ISNULL(REA.Descripcion, N'Sin rango etario') AS Rango_Etario_Agente,
    CAST(SUM(FP.Suma_Dias_Respuesta) * 1.0 / NULLIF(SUM(FP.Cantidad_Con_Respuesta), 0) AS DECIMAL(18,2)) AS Tiempo_Promedio_Respuesta_Dias,
    SUM(FP.Cantidad_Con_Respuesta) AS Cantidad_Propuestas_Consideradas
FROM [MID_ENGINEERS].BI_FACT_PROPUESTAS FP
INNER JOIN [MID_ENGINEERS].BI_DIM_TIEMPO T
    ON T.ID = FP.Fecha_Solicitud_ID
LEFT JOIN [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_AGENTES REA
    ON REA.ID = FP.Rango_Etario_Agente_ID
GROUP BY
    T.Anio,
    T.Mes,
    ISNULL(REA.Descripcion, N'Sin rango etario');
GO

/*
----------------------------------------------------------------------------------------------------------
VIEW 8 - DESVIO DE PRESUPUESTO
Desvio promedio entre el presupuesto estimado informado en la solicitud
y el importe total de la propuesta generada.
----------------------------------------------------------------------------------------------------------
*/

CREATE OR ALTER VIEW [MID_ENGINEERS].BI_VW_DESVIO_PRESUPUESTO
AS
SELECT
    CAST(SUM(FP.Suma_Desvio) / NULLIF(SUM(FP.Cantidad_Con_Desvio), 0) AS DECIMAL(18,2)) AS Desvio_Promedio,
    SUM(FP.Cantidad_Con_Desvio) AS Cantidad_Propuestas_Consideradas
FROM [MID_ENGINEERS].BI_FACT_PROPUESTAS FP;
GO

/*
----------------------------------------------------------------------------------------------------------
VIEW 9 - RANKING DE ASPECTOS MEJOR Y PEOR VALORADOS
Promedio de puntaje por aspecto evaluado, permitiendo identificar los aspectos
con mejor y peor valoración en cada cuatrimestre.
----------------------------------------------------------------------------------------------------------
*/

CREATE OR ALTER VIEW [MID_ENGINEERS].BI_VW_RANKING_ASPECTOS_VALORADOS
AS
WITH Promedios_Aspectos AS (
    SELECT
        T.Anio,
        T.Cuatrimestre,
        AE.Descripcion AS Aspecto_Evaluado,
        CAST(SUM(FE.Suma_Puntaje) * 1.0 / NULLIF(SUM(FE.Cantidad_Valoraciones), 0) AS DECIMAL(18,2)) AS Puntaje_Promedio,
        SUM(FE.Cantidad_Valoraciones) AS Cantidad_Valoraciones
    FROM [MID_ENGINEERS].BI_FACT_ENCUESTAS FE
    INNER JOIN [MID_ENGINEERS].BI_DIM_TIEMPO T
        ON T.ID = FE.Fecha_Encuesta_ID
    INNER JOIN [MID_ENGINEERS].BI_DIM_ASPECTO_EVALUADO AE
        ON AE.ID = FE.Aspecto_evaluado_ID
    GROUP BY
        T.Anio,
        T.Cuatrimestre,
        AE.Descripcion
)
SELECT
    Anio,
    Cuatrimestre,
    Aspecto_Evaluado,
    Puntaje_Promedio,
    Cantidad_Valoraciones,
    RANK() OVER (
        PARTITION BY Anio, Cuatrimestre
        ORDER BY Puntaje_Promedio DESC
    ) AS Ranking_Mejor_Valorado,
    RANK() OVER (
        PARTITION BY Anio, Cuatrimestre
        ORDER BY Puntaje_Promedio ASC
    ) AS Ranking_Peor_Valorado
FROM Promedios_Aspectos;
GO

/*
----------------------------------------------------------------------------------------------------------
VIEW 10 - SATISFACCION PROMEDIO POR AGENTE
Puntaje promedio obtenido en las encuestas,
segmentado por rango etario del agente y mes.
----------------------------------------------------------------------------------------------------------
*/

CREATE OR ALTER VIEW [MID_ENGINEERS].BI_VW_SATISFACCION_PROMEDIO_AGENTE
AS
SELECT
    T.Anio,
    T.Mes,
    ISNULL(REA.Descripcion, N'Sin rango etario') AS Rango_Etario_Agente,
    CAST(SUM(FE.Suma_Puntaje) * 1.0 / NULLIF(SUM(FE.Cantidad_Valoraciones), 0) AS DECIMAL(18,2)) AS Satisfaccion_Promedio,
    SUM(FE.Cantidad_Valoraciones) AS Cantidad_Valoraciones
FROM [MID_ENGINEERS].BI_FACT_ENCUESTAS FE
INNER JOIN [MID_ENGINEERS].BI_DIM_TIEMPO T
    ON T.ID = FE.Fecha_Encuesta_ID
LEFT JOIN [MID_ENGINEERS].BI_DIM_RANGO_ETARIO_AGENTES REA
    ON REA.ID = FE.Rango_Etario_Agente_ID
GROUP BY
    T.Anio,
    T.Mes,
    ISNULL(REA.Descripcion, N'Sin rango etario');
GO
