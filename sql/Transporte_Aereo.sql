CREATE DATABASE transporte_aereo;


CREATE TABLE IF NOT EXISTS dim_aerolinea(
	aerolinea_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	sigla_empresa VARCHAR(20) NOT NULL UNIQUE,
	nombre VARCHAR(200) NOT NULL 
);


CREATE TABLE IF NOT EXISTS dim_aeropuerto(
	aeropuerto_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	codigo VARCHAR(20) NOT NULL UNIQUE,
	nombre VARCHAR(200) NOT NULL,
	ciudad VARCHAR(150) NOT NULL,
	pais VARCHAR(150) NOT NULL
);



CREATE TABLE IF NOT EXISTS dim_tiempo(
	tiempo_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	anio SMALLINT NOT NULL,
	mes SMALLINT NOT NULL CHECK (mes BETWEEN 1 AND 12),
	CONSTRAINT uq_tiempo UNIQUE (anio, mes)
);


CREATE TABLE IF NOT EXISTS dim_clasificacion_vuelo(
	clasificacion_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	trafico_ni CHAR(1) NOT NULL,
	tipo_vuelo CHAR(1) NOT NULL,
	CONSTRAINT uq_clasificacion_vuelo UNIQUE (trafico_ni, tipo_vuelo)
);



CREATE TABLE IF NOT EXISTS fact_trafico_aereo(
	trafico_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	pasajeros BIGINT CHECK( pasajeros >= 0 ),
	carga_correo_kg DECIMAL(18,2) NOT NULL CHECK( carga_correo_kg >= 0 ),
	id_aerolinea INTEGER NOT NULL,
		CONSTRAINT fk_aerolinea
			FOREIGN KEY (id_aerolinea)
			REFERENCES dim_Aerolinea (aerolinea_id),
	id_aeropuerto_origen INTEGER NOT NULL,
		CONSTRAINT fk_aeropuerto_origen
			FOREIGN KEY (id_aeropuerto_origen)
			REFERENCES dim_Aeropuerto (aeropuerto_id),
	id_aeropuerto_destino INTEGER NOT NULL,
		CONSTRAINT fk_aeropuerto_destino
			FOREIGN KEY (id_aeropuerto_destino)
			REFERENCES dim_Aeropuerto (aeropuerto_id),
	id_tiempo INTEGER NOT NULL,
		CONSTRAINT fk_tiempo
			FOREIGN KEY (id_tiempo)
			REFERENCES dim_Tiempo (tiempo_id),
	id_clasificacion INTEGER NOT NULL,
		CONSTRAINT fk_clasificacion
			FOREIGN KEY (id_clasificacion)
			REFERENCES dim_Clasificacion_Vuelo (clasificacion_id)
);