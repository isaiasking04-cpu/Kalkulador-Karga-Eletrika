-- database.sql — Database SQLite ba Kalkuladór Elétrica Timor-Leste
-- Padrões: PUIL 2011, IEC 6036, NBR 5410, EDTL 220V/50Hz

PRAGMA foreign_keys = ON;

-- Tabela Aparelhu Elétrica
CREATE TABLE IF NOT EXISTS equipamentos_eletricos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    categoria TEXT NOT NULL,
    potencia_watts REAL NOT NULL,
    fator_potencia REAL DEFAULT 0.85,
    corrente_tipica REAL,
    descricao TEXT
);

-- Tabela Padrão Kabel
CREATE TABLE IF NOT EXISTS padroes_cabo (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    secao_mm2 REAL NOT NULL,
    corrente_max_A REAL NOT NULL,
    tipo TEXT NOT NULL,
    uso TEXT,
    norma TEXT DEFAULT 'IEC 60364'
    norma TEXT DEFAULT 'NBR 5410'
);

-- Tabela Padrão MCB
CREATE TABLE IF NOT EXISTS padroes_mcb (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    corrente_nominal_A REAL NOT NULL,
    tipo_curva TEXT DEFAULT 'C',
    polo TEXT DEFAULT '1P',
    uso_recomendado TEXT
);

-- Tabela Projetos
CREATE TABLE IF NOT EXISTS projetos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome_projeto TEXT NOT NULL,
    data_criacao TEXT DEFAULT (datetime('now')),
    tensao_V REAL DEFAULT 220,
    total_potencia_W REAL,
    total_corrente_A REAL,
    mcb_principal_A REAL,
    cabo_principal_mm2 REAL,
    potensia_edtl_va INTEGER
);

-- INSERT Aparelhu Padrão (Timor-Leste)
INSERT OR IGNORE INTO equipamentos_eletricos VALUES
(1, 'AC ½ PK (500W)', 'AC', 500, 0.85, 2.7, 'Ar kondisionadu kiik'),
(2, 'AC ¾ PK (750W)', 'AC', 750, 0.85, 4.0, 'Ar kondisionadu padraun'),
(3, 'AC 1 PK (900W)', 'AC', 900, 0.85, 4.8, 'Kuartu padraun'),
(4, 'AC 1.5 PK (1350W)', 'AC', 1350, 0.85, 7.3, 'Kuartu boot'),
(5, 'AC 2 PK (1800W)', 'AC', 1800, 0.85, 9.6, 'Sala/Hall'),
(6, 'Lâmpada LED 5W', 'LIGHTING', 5, 0.90, 0.025, 'LED ekonomiku'),
(7, 'Lâmpada LED 9W', 'LIGHTING', 9, 0.90, 0.046, 'LED padraun'),
(8, 'Lâmpada LED 12W', 'LIGHTING', 12, 0.90, 0.061, 'LED boot'),
(9, 'Downlight LED 10W', 'LIGHTING', 10, 0.90, 0.051, 'Plafon'),
(10, 'Frigorífiku kiik', 'TUG', 100, 0.85, 0.54, '100L'),
(11, 'Frigorífiku boot', 'TUG', 150, 0.85, 0.80, '200-250L'),
(12, 'Televisiun 32"', 'TUG', 60, 0.90, 0.30, 'TV LED'),
(13, 'Televisiun 43"', 'TUG', 100, 0.90, 0.51, 'TV LED'),
(14, 'Rice Cooker kiik', 'TUG', 300, 0.95, 1.44, '0.8L'),
(15, 'Rice Cooker boot', 'TUG', 500, 0.95, 2.39, '1.8L'),
(16, 'Mesin Fase', 'TUG', 500, 0.85, 2.67, '5-7kg'),
(17, 'Microwave', 'TUG', 800, 0.85, 4.28, 'Padraun'),
(18, 'Ventilador Teto', 'TUG', 75, 0.85, 0.40, 'Kipas teto'),
(19, 'Water Heater Instant', 'TUG', 3500, 1.0, 15.91, 'Pemanas bee'),
(20, 'Pompa Ai-han', 'TUG', 200, 0.80, 1.14, 'Pompa bee');

-- INSERT Kabel Padrão
INSERT OR IGNORE INTO padroes_cabo VALUES
(1, 1.5, 10.0, 'LIGHTING', 'Iluminasaun mínimum PUIL 2011', 'PUIL 2011'),
(2, 2.5, 16.0, 'TUG', 'Tomada padraun PUIL 2011', 'PUIL 2011'),
(3, 2.5, 16.0, 'AC', 'AC 1PK dedikadu', 'PUIL 2011'),
(4, 4.0, 25.0, 'TUG', 'TUG karga boot', 'IEC 60364'),
(5, 4.0, 25.0, 'PRINCIPAL', 'Entrada 450-1300VA', 'PLN'),
(6, 6.0, 32.0, 'AC', 'AC 2PK dedikadu', 'PUIL 2011'),
(7, 6.0, 32.0, 'PRINCIPAL', 'Entrada 2200VA', 'PLN'),
(8, 10.0, 40.0, 'PRINCIPAL', 'Entrada 3500VA', 'PLN'),
(9, 16.0, 63.0, 'PRINCIPAL', 'Entrada 5500VA+', 'PLN');

-- INSERT MCB Padrão
INSERT OR IGNORE INTO padroes_mcb VALUES
(1, 6, 'C', '1P', 'Iluminasaun kiik'),
(2, 10, 'C', '1P', 'Iluminasaun/AC ½PK'),
(3, 16, 'C', '1P', 'TUG padraun/AC 1PK'),
(4, 20, 'C', '1P', 'TUG karga sedang'),
(5, 25, 'C', '1P', 'AC 2PK/TUG boot'),
(6, 32, 'C', '1P', 'Water heater'),
(7, 40, 'C', '1P', 'Grupu boot'),
(8, 50, 'C', '2P', 'Prinsipal 3500VA'),
(9, 63, 'C', '2P', 'Prinsipal 5500VA+');