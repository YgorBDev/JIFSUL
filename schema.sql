-- ==============================================================================
-- BANCO DE DADOS RELACIONAL (SQL) - JIFS 2026 (CAMPUS SAPUCAIA)
-- Script 100% Limpo e Recriável no Supabase (PostgreSQL)
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 0. LIMPEZA DE ESTRUTURAS ANTIGAS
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
-- 4. POVOAMENTO INICIAL DE PROFESSORES DA DELEGAÇÃO
-- ------------------------------------------------------------------------------
INSERT INTO professores (id, nome, modalidade_preferencial, cor_hex) VALUES
('p1', 'Prof. Roberto', 'Geral', '#10b981'),
('p2', 'Profª Tarciana', 'Geral', '#0284c7'),
('p3', 'Profª Cláudia', 'Geral', '#ec4899'),
('p4', 'Prof. Luis', 'Geral', '#f59e0b')
ON CONFLICT (id) DO NOTHING;

-- ------------------------------------------------------------------------------
-- 5. DESABILITAR RLS E CONCEDER PERMISSÕES PÚBLICAS TOTAL (LEITURA E ESCRITA)
-- ------------------------------------------------------------------------------
ALTER TABLE professores DISABLE ROW LEVEL SECURITY;
ALTER TABLE atribuicoes_professores DISABLE ROW LEVEL SECURITY;
ALTER TABLE escala_chefia_dia DISABLE ROW LEVEL SECURITY;

GRANT ALL ON TABLE professores TO anon, authenticated, postgres, service_role;
GRANT ALL ON TABLE atribuicoes_professores TO anon, authenticated, postgres, service_role;
GRANT ALL ON TABLE escala_chefia_dia TO anon, authenticated, postgres, service_role;

-- ------------------------------------------------------------------------------
-- 6. HABILITAR TEMPO REAL NO SUPABASE (REALTIME)
-- ------------------------------------------------------------------------------
BEGIN;
  ALTER PUBLICATION supabase_realtime ADD TABLE professores;
  ALTER PUBLICATION supabase_realtime ADD TABLE atribuicoes_professores;
  ALTER PUBLICATION supabase_realtime ADD TABLE escala_chefia_dia;
COMMIT;
