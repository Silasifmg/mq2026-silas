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

