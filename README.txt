GESTÃO RURAL Z&F — atualização com módulo de máquinas

O pacote mantém os módulos financeiros existentes e acrescenta a aba independente “Máquinas”.

Módulo Máquinas:
- Cadastro de equipamento, modelo, ano, horímetro atual e observações.
- Registro de manutenção com data, horímetro, serviço, produtos/peças e valor.
- Previsão da próxima manutenção por horímetro e/ou data.
- Histórico de manutenções por máquina e alertas: em dia, próxima (até 50 h ou 30 dias) e atrasada.
- Ao registrar uma manutenção, o horímetro da máquina é atualizado para o maior valor informado.
- Os dados de máquinas e manutenções ficam separados do financeiro e protegidos por usuário no Supabase (RLS).

IMPORTANTE — atualizar o banco:
1. Abra o projeto Supabase usado pelo aplicativo.
2. Entre em SQL Editor > New query.
3. Copie TODO o conteúdo do arquivo supabase_schema.sql atualizado e execute.
   O script usa CREATE TABLE IF NOT EXISTS e cria somente as duas tabelas novas, sem apagar os dados financeiros existentes.
4. Substitua os arquivos do site pelos arquivos deste pacote e publique/commit as alterações.
5. Abra o aplicativo, entre na aba Máquinas e cadastre seus equipamentos.

Não é necessário alterar URL ou chave Supabase já configuradas no index.html.


Versão com gadgets na lateral: previsão do tempo de Pato Branco e cotação do dólar. Os preços de soja e milho foram removidos. Nenhuma alteração no banco de dados ou no SQL.
