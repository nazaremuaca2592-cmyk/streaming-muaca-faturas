# STREAM FACTURA — STREAMING MUACA

Aplicação de faturação em português, com base de dados Supabase e armazenamento local. A integração de sincronização está em desenvolvimento e precisa de teste com sessão de utilizador real antes de ser usada para faturas definitivas.

## Ficheiro

- `index.html`: aplicação completa com logótipo e 16 modelos de cartaz.

## Supabase

O projeto tem tabelas `sm_app_state` e `sm_invoices` com Row Level Security (RLS) por utilizador autenticado. O ficheiro usa apenas a chave pública do projeto; **nunca adicionar ao repositório uma chave `service_role`, senha ou token**.

A autenticação na aplicação usa código de email, e precisa da configuração do modelo de email de Supabase para incluir o código OTP. A sincronização, recuperação, conflitos, exportação, autenticação e acesso seguro devem ser testados antes de a aplicação ser usada em produção. As cópias locais devem ser preservadas.

A publicação do repositório não aloja automaticamente a aplicação. GitHub Pages num repositório privado poderá depender do plano da conta. O link da demonstração anterior não tem acesso à base de dados.
