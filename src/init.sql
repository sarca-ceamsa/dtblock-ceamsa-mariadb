CREATE TABLE IF NOT EXISTS opcua_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    timestamp DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    node_id VARCHAR(255) NOT NULL,
    value FLOAT,
    status_code INT,
    quality VARCHAR(50),
    INDEX idx_timestamp (timestamp DESC),
    INDEX idx_node_id (node_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Crear tabla de datos predichos
CREATE TABLE IF NOT EXISTS predicted_data LIKE opcua_data;

-- Crear tabla de datos prescritos
CREATE TABLE IF NOT EXISTS prescripted_data LIKE opcua_data;

-- Tabla de alarmas de dosificación de ácido
CREATE TABLE IF NOT EXISTS acid_alarms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    timestamp DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    tank VARCHAR(50) NOT NULL COMMENT 'Tag del tanque que genera la alarma',
    alarm_type VARCHAR(100) NOT NULL COMMENT 'Tipo de alarma: CAIDA_ANOMALA, CAIDA_CRITICA',
    tk20_level FLOAT COMMENT 'Nivel del TK20 en el momento de la alarma',
    drop_rate FLOAT COMMENT 'Tasa de caida (unidades/minuto)',
    anomaly_score FLOAT COMMENT 'Z-score de la anomalia detectada',
    acknowledged BOOLEAN DEFAULT FALSE COMMENT 'Alarma reconocida por operario',
    acknowledged_at DATETIME(6) COMMENT 'Timestamp de reconocimiento',
    notes TEXT COMMENT 'Notas del operario al reconocer',
    INDEX idx_alarm_timestamp (timestamp DESC),
    INDEX idx_alarm_tank (tank),
    INDEX idx_alarm_ack (acknowledged)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
