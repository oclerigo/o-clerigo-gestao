# O Clérigo — Gestão 3D

Sistema próprio da loja O Clérigo (impressão 3D, Paranavaí/PR), materializado
fora do painel do Muse para o Jean poder usar e manter sem depender de ninguém.

- **Site:** página única (`index.html`), tema vampiro preto/vermelho-sangue,
  mobile-first, hospedada no GitHub Pages:
  https://oclerigo.github.io/o-clerigo-gestao/
- **Banco:** Supabase (Postgres + Auth), projeto `o-clerigo-gestao`.
- **Dado da loja não mora neste repositório.** O repo é público e só tem código;
  todo número vive no Supabase, atrás de login, com Row Level Security (RLS)
  ligada em todas as tabelas. Sem login, nada aparece.
- A chave `publishable` no `index.html` é pública por desenho — quem protege o
  dado é o RLS. Chave `secret`/`service_role` e senha do banco **nunca** entram
  neste repo nem em chat.
- **Deu problema?** Leia o [`MANUAL-DE-EMERGENCIA.md`](MANUAL-DE-EMERGENCIA.md):
  senha esquecida, banco pausado, número errado, restaurar cópia e o ritual
  de cópia de toda segunda-feira.

## O que o site faz hoje

Tudo pela tela, sem código:

- **Registrar o dia a dia**: Vendi, Imprimi, Recebi, Gastei e Visitei loja,
  com baixa de estoque/prateleira, desconto de filamento por cor, alocação
  das reservas de desgaste/perdas no recebimento e **desfazer**.
- **Consultar**: Início (tela de comando), Pedidos, Catálogo, Estoque,
  Lucros, Plano da loja e Histórico, com busca, cards de atenção tocáveis
  e "?" explicando cada número.
- **Corrigir o passado**: qualquer venda, recebimento, gasto, impressão,
  pedido, lançamento, produto, bobina, loja ou estoque pode ser aberto em
  "mostrar mais detalhes → Editar ou excluir", com confirmação do efeito
  nos totais e desfazer.
- **Cadastrar pela tela**: produto novo (com foto), bobina nova (bolinha da
  cor automática) e loja parceira nova. Preço de produto muda na edição,
  com o preço anterior registrado na ficha.
- **Foto de produto**: adicionar/trocar/remover pelo site, imagem reduzida
  no aparelho.
- **Cópia e restauração**: o botão **Cópia** baixa um JSON com todas as
  tabelas; o botão **Importar** restaura essa cópia (com prévia e comparação
  com o estado atual) e também importa o backup do painel antigo, sem
  duplicar.
- **Esqueci minha senha** na tela de entrada, por e-mail de recuperação do
  Supabase Auth.
- **Banco pausado**: se o projeto gratuito pausar por inatividade, o site
  explica e mostra o passo a passo para reativar, em vez de fingir zero.

## Como colocar no ar (do zero)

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
4. Em **Authentication → URL Configuration**, deixe a **Site URL** como
   `https://oclerigo.github.io/o-clerigo-gestao/` e adicione a mesma URL em
   **Redirect URLs** — é para onde o link de "esqueci minha senha" volta.

### 3. Ativar o GitHub Pages

1. Neste repositório: **Settings → Pages**.
2. Em **Build and deployment → Source**, escolha **Deploy from a branch**.
3. Branch: **main**, pasta **/ (root)**. Salve.
4. O site abre em `https://oclerigo.github.io/o-clerigo-gestao/`.

## Importar os dados do painel / restaurar uma cópia

1. Abra o site, faça login e clique em **Importar** no topo.
2. Escolha o arquivo: a **cópia baixada do próprio site** (restaura a loja
   àquele estado, substituindo tudo) ou o **backup do painel antigo**
   (importa os registros dele).
3. Confira a prévia: data, contagem por tabela e os totais do arquivo
   comparados com os de hoje. Só então confirme.
4. Importar/restaurar o mesmo arquivo de novo não duplica.

O arquivo JSON contém os números da loja: guarde-o fora deste repositório
público, como qualquer documento financeiro.

## Cópia de segurança

O plano Free do Supabase não tem backup automático e pausa o projeto após
cerca de uma semana sem uso (reativar é um clique no painel; dado não se
perde). O ritual é simples: **toda segunda, baixar a cópia pelo botão
Cópia e guardar em dois lugares** (PC e nuvem). Detalhe no
[`MANUAL-DE-EMERGENCIA.md`](MANUAL-DE-EMERGENCIA.md).

## Estrutura

```
index.html                  app de página única (login, telas, registro, edição, cópia)
MANUAL-DE-EMERGENCIA.md     uma página para o Jean resolver sozinho
supabase/schema.sql         tabelas + RLS + policies (rodar no SQL Editor)
```

Cada tabela tem `id uuid`, `created_at`/`updated_at` e uma coluna `data`
jsonb com o registro completo. Mudar visual, texto ou regra exige editar o
`index.html` e publicar (push na `main` → Pages atualiza em 1–2 minutos);
operar e corrigir a loja, não.
