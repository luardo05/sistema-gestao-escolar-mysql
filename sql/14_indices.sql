USE gerenciamento_escolar;
-- Compare os planos antes e depois de adicionar um índice em uma base limpa.
EXPLAIN SELECT * FROM pagamentos WHERE situacao='atrasado' AND mes_referencia='2025-03-01';
CREATE INDEX idx_pagamentos_situacao_mes ON pagamentos(situacao,mes_referencia);
EXPLAIN SELECT * FROM pagamentos WHERE situacao='atrasado' AND mes_referencia='2025-03-01';
