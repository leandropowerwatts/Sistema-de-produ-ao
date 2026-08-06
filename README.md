# Sistema de Cálculo de Resistências

Sistema estático (HTML/CSS/JS puro) com duas calculadoras e salvamento de peças em banco de dados (Supabase):

- `index.html` — página inicial, com acesso às duas calculadoras
- `calculadora-fio-resistivo.html` — calculadora de Coleira de Mica
- `calculadora-tubular.html` — calculadora de Resistência Tubular
- `config.js` — onde ficam a URL e a chave do Supabase (as duas calculadoras usam este mesmo arquivo)
- `supabase-setup.sql` — script para criar as tabelas no Supabase

## Como configurar o banco de dados (Supabase)

1. No [supabase.com](https://supabase.com), crie um projeto (ou use um já existente)
2. Vá em **SQL Editor → New query**, cole todo o conteúdo de `supabase-setup.sql` e clique em **Run**. Isso cria as 3 tabelas necessárias.
3. Vá em **Project Settings → API** e copie:
   - **Project URL**
   - **anon public key**
4. Abra o arquivo `config.js` e substitua `'COLOQUE_AQUI'` pelos dois valores, entre aspas
5. Pronto — salvar peça, buscar por nome e cadastrar fio personalizado já passam a funcionar

Enquanto o `config.js` não for preenchido, as calculadoras continuam funcionando normalmente (o cálculo em si nunca depende do banco) — só o salvar/buscar/carregar peça fica desativado.

## Como subir no GitHub

1. Crie um repositório novo no GitHub (ex: `sistema-resistencias`)
2. Suba estes 3 arquivos (`index.html`, `calculadora-fio-resistivo.html`, `calculadora-tubular.html`) mais este `README.md` para a raiz do repositório
3. Não é necessário nenhum build — são arquivos estáticos

## Como hospedar na Vercel

1. Acesse [vercel.com](https://vercel.com) e clique em "Add New Project"
2. Importe o repositório do GitHub que você acabou de criar
3. Em "Framework Preset", deixe como **Other** (ou "Static")
4. Não é necessário configurar Build Command nem Output Directory — clique direto em **Deploy**
5. Pronto: a Vercel vai publicar o `index.html` como página inicial automaticamente

Qualquer alteração futura: edite os arquivos, suba (`git push`) e a Vercel republica sozinha.
