BEGIN;
CREATE TABLE IF NOT EXISTS redefinicao_senha (
    token_hash CHAR(64) PRIMARY KEY,
    estudante_id BIGINT REFERENCES estudante(id) ON DELETE CASCADE,
    coordenador_id BIGINT REFERENCES coordenador(id) ON DELETE CASCADE,
    senha_origem VARCHAR(255) NOT NULL,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    expira_em TIMESTAMPTZ NOT NULL,
    usado_em TIMESTAMPTZ,
    CHECK ((estudante_id IS NULL) <> (coordenador_id IS NULL))
);
CREATE INDEX IF NOT EXISTS ix_token_estudante ON redefinicao_senha(estudante_id);
CREATE INDEX IF NOT EXISTS ix_token_coordenador ON redefinicao_senha(coordenador_id);
COMMIT;
