# Gestão Rural Z&F — primeira versão

## O que já está preparado
- Aplicação web responsiva para computador e celular.
- Separação de safras de verão e safrinhas por ano.
- Orçamento por safra, sem divisão por talhão.
- Cadastro de fornecedores.
- Lançamento de compras/despesas com categoria, quantidade, unidade, preço e total.
- Geração de parcelas e vencimentos.
- Contas a pagar e baixa de pagamento.
- Receitas simples com comprador, quantidade, preço e datas.
- Login por e-mail e senha, com dados separados por usuário via Row Level Security.

## Para colocar no ar
1. Crie um projeto no Supabase.
2. No painel do Supabase, abra SQL Editor e execute `supabase_schema.sql`.
3. Em Project Settings > API, copie Project URL e a chave `anon`/publishable.
4. Abra `index.html` e substitua:
   - URL do projeto e chave pública Publishable já foram preenchidas no `index.html`.
5. Publique os arquivos em um serviço de hospedagem estática HTTPS (por exemplo, Vercel ou Netlify).
6. No Supabase Authentication, configure os endereços de redirecionamento do domínio publicado.

**Segurança:** use somente a chave pública anon/publishable no navegador. Nunca coloque a `service_role` key no HTML. As políticas RLS do SQL limitam cada usuário aos próprios registros.

## Observações da versão inicial
- Esta é a primeira versão funcional de interface e integração, ainda não publicada e ainda não conectada a um projeto Supabase.
- Compras com parcelas geram contas a pagar de valores iguais; ajustes manuais de parcelas, edição/exclusão de lançamentos, relatórios avançados e exportação serão etapas seguintes.
- A lista inicial de safras começa em 2026/2027 e pode ser ampliada no código.
