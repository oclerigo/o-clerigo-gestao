# O Clérigo — Gestão 3D

Sistema próprio da loja O Clérigo (impressão 3D, Paranavaí/PR), materializado
fora do painel do Muse para o Jean poder usar e editar sem depender de ninguém.

- **Site:** página única (`index.html`), tema vampiro preto/vermelho-sangue,
  mobile-first, hospedada no GitHub Pages.
- **Banco:** Supabase (Postgres + Auth), projeto `o-clerigo-gestao`.
- **Dado da loja não mora neste repositório.** O repo é público e só tem código;
  todo número vive no Supabase, atrás de login, com Row Level Security (RLS)
  ligada em todas as tabelas. Sem login, nada aparece.
- A chave `publishable` no `index.html` é pública por desenho — quem protege o
  dado é o RLS. Chave `secret`/`service_role` e senha do banco **nunca** entram
  neste repo nem em chat.

## Como colocar no ar

### 1. Criar as tabelas no Supabase

1. Abra o projeto no [Supabase](https://supabase.com/dashboard).
2. Vá em **SQL Editor → New query**.
3. Cole o conteúdo inteiro de [`supabase/schema.sql`](supabase/schema.sql) e clique **Run**.
   O script é idempotente: rodar de novo não apaga dado.

### 2. Criar o usuário de login

1. No Supabase, vá em **Authentication → Users → Add user**.
2. Crie o usuário com e-mail e senha do Jean (a senha fica só com ele).
3. Em **Authentication → Providers → Email**, desative "Allow new users to sign up"
   para ninguém além dele conseguir criar conta.

### 3. Ativar o GitHub Pages

1. Neste repositório: **Settings → Pages**.
2. Em **Build and deployment → Source**, escolha **Deploy from a branch**.
3. Branch: **main**, pasta **/ (root)**. Salve.
4. O site abre em `https://oclerigo.github.io/o-clerigo-gestao/`.

## Importar os dados do painel (fase 2)

1. Rode de novo o [`supabase/schema.sql`](supabase/schema.sql) inteiro no
   **SQL Editor** do Supabase (idempotente; cria a tabela genérica
   `panel_records` para as chaves do painel sem tabela própria).
2. Abra o site, faça login e clique em **Importar backup** no topo.
3. Escolha o arquivo JSON exportado do painel.
4. Confira a prévia: contagem de registros por tabela e os totais
   financeiros do arquivo. Só então clique em **Confirmar importação**.
5. Acompanhe o resultado por tabela na tela. Importar o mesmo arquivo de
   novo não duplica: os registros desta importação são substituídos
   (marcados com `_import_source`), e nada fora dela é tocado.

O arquivo JSON do backup contém os números da loja: guarde-o fora deste
repositório público, como qualquer documento financeiro.

## Backup

O plano Free do Supabase não tem backup automático. O botão **Backup** no topo
do site (e em Mais → Histórico → Backup) exporta um JSON com todas as tabelas
que o usuário logado consegue ler. Exporte com frequência e guarde o arquivo.

## Estrutura

```
index.html            app de página única (login, navegação, listas, backup)
supabase/schema.sql   tabelas vivas + RLS + policies (rodar no SQL Editor)
```

## Estado (fase 2)

Estrutura, login, navegação com sub-abas nomeadas, listas lendo do Supabase,
exportação de backup e importação do backup do painel com prévia de totais e
idempotência. As telas de registro entram nas próximas fases. Até o Jean
julgar o site pronto, o painel atual continua sendo a fonte oficial.
