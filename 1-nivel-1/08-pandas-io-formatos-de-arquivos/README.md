# 08 · Pandas IO: trabalhando com diferentes formatos de arquivos

Leitura e escrita de dados em vários formatos com Pandas.

| Arquivo | O que é |
|---------|---------|
| `aula01_leitura_de_csv.ipynb` | Leitura de CSV por URL: separador (`sep`), primeiras linhas (`nrows`), seleção de colunas (`usecols`) e exportação com `to_csv` (com e sem índice). |
| `aula01_desafio_dados_sus.ipynb` | Desafio: ler um CSV real do SUS com cabeçalho e rodapé "sujos", usando `encoding='latin1'`, `skiprows` e `skipfooter`. |
| `aula02_planilhas_excel.ipynb` | Leitura de Excel: listar abas (`ExcelFile.sheet_names`), escolher aba (`sheet_name`), intervalo de colunas (`usecols='A:D'`) e exportação com `to_excel`. |
| `aula02_google_planilhas.ipynb` | Leitura de várias abas de uma planilha do Google Sheets direto pela URL de exportação em CSV. |
| `aula02_desafio_google_planilhas.ipynb` | Desafio: carregar outra planilha do Google Sheets pelo ID e salvar em CSV. |
| `aula03_leitura_de_json.ipynb` | Leitura de JSON (`read_json`), achatamento de dados aninhados com `json_normalize` e exportação com `to_json`. |
| `aula03_desafio_json_api.ipynb` | Desafio: consumir uma API pública (JSONPlaceholder) e normalizar os campos aninhados de endereço. |
| `aula05_banco_de_dados_sql.ipynb` | Pandas + SQL com SQLAlchemy: gravar um DataFrame num banco SQLite (`to_sql`), listar tabelas, consultar com `read_sql` e ler tabelas com `read_sql_table`. |
| `aula05_desafio_crud_banco_de_dados.ipynb` | Desafio: criar um banco SQLite a partir de um CSV de clientes e fazer `UPDATE`, `DELETE` e `INSERT` com SQLAlchemy. |

> Os dados usados vêm do [repositório da Alura](https://github.com/alura-cursos/Pandas) (lidos direto pela URL) ou foram enviados no Colab durante as aulas.
