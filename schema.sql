-- ==============================================================================
-- BANCO DE DADOS RELACIONAL (SQL) - JIFS 2026 (CAMPUS SAPUCAIA)
-- Script 100% Limpo e Recriável no Supabase (PostgreSQL)
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 0. LIMPEZA INICIAL
-- ------------------------------------------------------------------------------
DROP VIEW IF EXISTS vw_conflitos_escala CASCADE;
DROP VIEW IF EXISTS vw_agenda_sapucaia CASCADE;
DROP TABLE IF EXISTS escala_chefia_dia CASCADE;
DROP TABLE IF EXISTS atribuicoes_professores CASCADE;
DROP TABLE IF EXISTS jogos CASCADE;
DROP TABLE IF EXISTS locais CASCADE;
DROP TABLE IF EXISTS professores CASCADE;

-- ------------------------------------------------------------------------------
-- 1. TABELA: PROFESSORES
-- ------------------------------------------------------------------------------
CREATE TABLE professores (
    id VARCHAR(50) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    modalidade_preferencial VARCHAR(50) DEFAULT 'Geral',
    cor_hex VARCHAR(7) NOT NULL DEFAULT '#10b981',
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------------------------
-- 2. TABELA: ATRIBUICOES_PROFESSORES (Escala de Docentes por Jogo)
-- ------------------------------------------------------------------------------
CREATE TABLE atribuicoes_professores (
    jogo_id VARCHAR(50) PRIMARY KEY,
    professor_id VARCHAR(50) NOT NULL,
    atribuido_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------------------------
-- 3. TABELA: ESCALA_CHEFIA_DIA (Chefe da Delegação por Dia)
-- ------------------------------------------------------------------------------
CREATE TABLE escala_chefia_dia (
    data_escala DATE PRIMARY KEY,
    professor_id VARCHAR(50) NOT NULL,
    observacoes TEXT
);

-- ------------------------------------------------------------------------------
-- 4. POVOAMENTO INICIAL DE PROFESSORES PADRÃO
-- ------------------------------------------------------------------------------
INSERT INTO professores (id, nome, email, modalidade_preferencial, cor_hex) VALUES
('p1', 'Prof. Carlos Eduardo', 'carlos.eduardo@sapucaia.ifsul.edu.br', 'Futsal', '#10b981'),
('p2', 'Profª Ana Paula', 'ana.paula@sapucaia.ifsul.edu.br', 'Voleibol', '#0284c7'),
('p3', 'Prof. Rodrigo Silva', 'rodrigo.silva@sapucaia.ifsul.edu.br', 'Basquete', '#8b5cf6'),
('p4', 'Profª Mariana Ramos', 'mariana.ramos@sapucaia.ifsul.edu.br', 'Handebol', '#ec4899'),
('p5', 'Prof. Fernando Souza', 'fernando.souza@sapucaia.ifsul.edu.br', 'Futebol', '#f59e0b')
ON CONFLICT (id) DO NOTHING;

-- ------------------------------------------------------------------------------
-- 5. HABILITAR TEMPO REAL NO SUPABASE (REALTIME)
-- ------------------------------------------------------------------------------
BEGIN;
  ALTER PUBLICATION supabase_realtime ADD TABLE professores;
  ALTER PUBLICATION supabase_realtime ADD TABLE atribuicoes_professores;
  ALTER PUBLICATION supabase_realtime ADD TABLE escala_chefia_dia;
COMMIT;
