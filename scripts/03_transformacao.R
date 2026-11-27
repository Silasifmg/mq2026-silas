# Arquivo: 03_transformacao.R
# Autor: Silas Henrique
# Objetivo: Entrega 03 da disciplina

# Configurações globais ------------------------------------------

options(digits = 5, scipen = 999)

# Carrega os pacotes utilizados na disciplina
library(here)
library(tidyverse)

# Cria uma tabela simulada com indicadores anuais de empresas
indicadores <- tribble(
  ~empresa,        ~setor,        ~ano, ~ativo_total, ~resultado_liquido,
  "Alfa Energia",  "Energia",     2025,       820000,              49200,
  "Beta Varejo",   "Varejo",      2025,       460000,              13800,
  "Gama Saúde",    "Saúde",       2025,       610000,              42700,
  "Delta Varejo",  "Varejo",      2025,       390000,               7800,
  "Épsilon Banco", "Financeiro",  2025,      1250000,              87500
)

# Examina a estrutura dos dados
glimpse(indicadores)

# Calcula o ROA e seleciona empresas com rentabilidade acima de 5%
empresas_rentaveis <- indicadores |>
  mutate(roa = resultado_liquido / ativo_total) |>
  filter(roa > 0.05) |>
  select(empresa, setor, ativo_total, resultado_liquido, roa) |>
  arrange(desc(roa))

# Exibe as empresas selecionadas
empresas_rentaveis

# Exibe a tabela com o ROA, sem alterar o objeto indicadores
indicadores |>
  mutate(roa = resultado_liquido / ativo_total)
