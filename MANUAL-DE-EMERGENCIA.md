# Manual de emergência — O Clérigo

Uma página para o dia em que algo der errado. Guarde impresso ou salvo no
celular. **Nunca cole senha, chave ou código em chat, e-mail ou print.**

- **Site:** https://oclerigo.github.io/o-clerigo-gestao/
- **Banco e login:** Supabase, projeto `o-clerigo-gestao` — https://supabase.com/dashboard
- **Código:** GitHub, repositório `oclerigo/o-clerigo-gestao` — https://github.com/oclerigo/o-clerigo-gestao

## Ritual de toda segunda (2 minutos)

1. Abra o site e toque em **Cópia** (topo) ou em Mais → Histórico → Cópia dos dados.
2. Guarde o arquivo baixado em **dois lugares**: uma pasta no PC e a sua nuvem (Drive).
3. Não apague as cópias antigas na hora — guarde pelo menos as últimas quatro.

É essa cópia que salva a loja se o banco sumir. O plano gratuito não faz
cópia automática.

## Esqueci minha senha

1. Na tela de entrada, digite o e-mail da loja e toque em **Esqueci minha senha**.
2. Abra o e-mail que chegar (confira o spam) e toque no link.
3. Defina a senha nova (pelo menos 8 caracteres) e salve. Você entra direto.

Se o link vencer, peça outro do mesmo jeito. Se não chegar e-mail nenhum,
entre em supabase.com/dashboard com a sua conta → projeto `o-clerigo-gestao`
→ **Authentication → Users** e redefina por lá.

## O site abre mas não mostra os dados (banco pausado)

O plano gratuito do Supabase **pausa o projeto depois de cerca de uma semana
sem uso**. Nenhum dado se perde.

1. Abra https://supabase.com/dashboard e entre com a sua conta.
2. Toque no projeto **o-clerigo-gestao**.
3. Toque em **Restore project** (ou **Resume**) e espere ficar ativo (1–2 minutos).
4. Volte ao site e recarregue a página.

Usar o site todo dia mantém o projeto acordado.

## Número errado, venda duplicada, gasto errado

Não precisa de programador:

1. Ache o registro (Pedidos, Catálogo, Estoque, Lucros → Vendas ou
   Histórico → Financeiro/Impressões).
2. Abra **mostrar mais detalhes** e toque em **Editar ou excluir**.
3. Corrija e salve — o site mostra antes o que muda nos totais.
   Para apagar, toque em **Excluir** e confirme.
4. Errou na correção? Logo depois de salvar aparece **Desfazer** no aviso
   na tela. Toque nele.

Produto novo, bobina nova e loja nova também são pela tela: botões
**+ Novo produto** (Catálogo), **+ Nova bobina** (Estoque → Filamentos) e
**+ Nova loja parceira** (Plano → Lojas). Preço muda em Catálogo →
editar o produto; o preço anterior fica registrado na ficha.

## Restaurar uma cópia guardada

1. No site, toque em **Importar** (topo).
2. Escolha o arquivo da cópia (o que o botão **Cópia** baixou).
3. Confira a prévia: data da cópia, números dela e números de hoje.
4. Só confirme em **Restaurar esta cópia** se tiver certeza: restaurar
   **substitui tudo** pelo estado da cópia, e o que foi registrado depois
   dela sai. Na dúvida, cancele e baixe uma cópia do estado atual antes.

## Site fora do ar (a página nem abre)

1. Confira a internet e tente de novo — inclusive em outro aparelho.
2. Se o GitHub estiver fora, é esperar: o dado mora no Supabase, não na página.
3. Se a página abrir mas o login falhar com erro de banco, veja
   "banco pausado" acima.

## As contas são a chave de tudo

GitHub, Supabase e o e-mail da loja guardam o sistema inteiro. Senhas
deles ficam só com você, em lugar seguro (gerenciador de senhas ou papel
guardado). Se perder o e-mail, perde as contas — e aí só a cópia de
segunda-feira salva os números.
