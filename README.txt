GESTÃO RURAL Z&F — atualização com diário de aplicações

O pacote preserva os módulos financeiros, gráficos, máquinas, clima e dólar, e acrescenta:
- Cadastro de talhões com área em alqueires ou hectares.
- Diário de aplicações com data, talhão, cultura, produto, dose, unidade, quantidade total, máquina e observações.
- Filtros do histórico por talhão e cultura.
- Dados protegidos por usuário no Supabase (RLS).

ATUALIZAÇÃO DO BANCO — IMPORTANTE
1. Abra o projeto Supabase usado pelo aplicativo.
2. Entre em SQL Editor > New query.
3. Copie TODO o conteúdo do arquivo supabase_schema.sql atualizado e execute.
   O script usa CREATE TABLE IF NOT EXISTS e acrescenta somente as tabelas plots e field_applications, sem apagar os registros existentes.
4. Substitua os arquivos do site pelos arquivos deste pacote e publique/commit as alterações.
5. Entre no aplicativo, abra 🌱 Aplicações, cadastre os talhões e comece o diário.

Não altere a URL nem a chave pública Supabase que já estão configuradas no index.html.

LANÇAMENTOS PELO CHATGPT
O fluxo combinado será: você descreve o que fez; o ChatGPT apresenta um resumo com os campos identificados; você confirma; só então o lançamento é gravado. Esta versão acrescenta o módulo de aplicações ao site, mas a gravação direta do ChatGPT no Supabase exige uma integração autenticada adicional, que ainda não está habilitada neste pacote. Não compartilhe chaves secretas do Supabase no chat nem coloque service_role no navegador.
