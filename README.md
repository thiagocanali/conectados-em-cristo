# Conectados em Cristo

**Jesus no centro. Aprender juntos. Servir na vida real.**

[![CI](https://github.com/thiagocanali/conectados-em-cristo/actions/workflows/ci.yml/badge.svg)](https://github.com/thiagocanali/conectados-em-cristo/actions/workflows/ci.yml) ![Estado: protótipo](https://img.shields.io/badge/estado-prot%C3%B3tipo-orange) ![Vue 3](https://img.shields.io/badge/Vue-3-42b883?logo=vuedotjs&logoColor=white) ![Vite 6](https://img.shields.io/badge/Vite-6-646cff?logo=vite&logoColor=white) ![Node 22 | 24 | 26](https://img.shields.io/badge/Node-22%20%7C%2024%20%7C%2026-339933?logo=nodedotjs&logoColor=white)

O Conectados em Cristo ajuda pessoas e comunidades cristãs a conhecer Jesus pelas Escrituras e levar o aprendizado para o cuidado e o serviço. A primeira jornada útil oferece estudos públicos e roteiros para igrejas, pequenos grupos e amigos.

> **Aviso:** não use o protótipo para armazenar dados sensíveis ou informações pessoais reais. A sessão local pode ser falsificada e não protege rotas nem dados; ela existe apenas para experimentar a interface. Não reutilize senhas.

**Neste README:** [O que já pode ser usado](#o-que-já-pode-ser-usado) · [Estado atual](#estado-atual-do-projeto) · [Área experimental](#área-experimental-preservada) · [Stack](#stack-identificada) · [Desenvolvimento local](#desenvolvimento-local) · [Validação e build](#validação-e-build) · [API e catálogo local](#api-e-catálogo-local) · [Documentação](#documentação)

## O que já pode ser usado

| Rota | O que oferece |
| --- | --- |
| `/evangelho` | introdução à pessoa de Jesus, à cruz, à ressurreição e à graça. |
| `/estudos` | quatro guias originais dos Evangelhos, com filtro por tema. |
| `/estudos/:slug` | leitura referenciada, contexto, três perguntas e uma prática para a semana; [folha completa](docs/participant-study-sheet.md) para baixar em texto ou imprimir e levar ao encontro. |
| `/caminhada` | sequência inicial de quatro encontros, propostas entre encontros e kit completo para download; a duração escolhida é mantida nos roteiros. |
| `/em-comunidade` | roteiro de 30, 45 ou 60 minutos, preparação/contexto bíblico, condução por etapas, link compartilhável, download em texto e impressão completa. O link preserva estudo e duração. |
| `/igrejas` | orientação para usar os materiais com a comunidade local. |

As rotas da interface usam hash. Por exemplo, [O que é o Evangelho?](https://conectados-em-cristo.vercel.app/#/evangelho) abre em `/#/evangelho`.

Essa jornada é pública e não exige cadastro. Não grava histórico pessoal nem coleta participantes, relatos ou notas. As passagens são referências para ler na própria Bíblia ou em um site externo; os textos de apoio são originais. Veja os [critérios editoriais](docs/product/editorial-guidelines.md).

## Estado atual do projeto

- Este repositório oferece **estudos bíblicos públicos e preparação de roteiros de encontro**, além de protótipos locais legados e uma prova técnica de API.
- Ainda não é uma comunidade online operacional.
- A aplicação é uma SPA em Vue 3 com Vue Router 4, Vite 6, CSS próprio e rotas em hash.
- Cadastro, sessão, perfis, questionários e interações do frontend são demonstrativos e ficam no navegador, principalmente em `localStorage` e `sessionStorage`.
- O acesso demonstrativo identifica um perfil local por e-mail e **não autentica a identidade do usuário**.
- Senhas não são solicitadas nem persistidas.
- O backend Fastify roda localmente e como Function Vercel, com health checks e catálogo público somente leitura ligado a PostgreSQL.
- Existem componentes de validação de identidade e consulta de conta, mas não estão ligados ao runtime ou a rotas protegidas.
- Não há login remoto operacional, administração de comunidades, memberships, conteúdo compartilhado ou moderação remota.

## Área experimental preservada

Os recursos abaixo ficam acessíveis por `/laboratorio` e não são o núcleo do produto:

- Criar um perfil demonstrativo sem senha e entrar/sair por e-mail local (não é autenticação).
- Criar e editar perfil local.
- Explorar perfis de demonstração e perfis locais.
- Registrar interesses, bloqueios, denúncias e perfis salvos localmente.
- Responder ao questionário e visualizar resultados indicativos entre contas do mesmo navegador.
- Experimentar testes locais de dons e personalidade.

Essas ações não conectam usuários reais nem enviam denúncias a uma equipe de moderação.

## Stack identificada

- Vue 3
- Vue Router 4
- Vite 6
- CSS próprio
- ESLint com parser Babel para JavaScript legado

Pinia e Tailwind aparecem nas dependências, mas não há uso identificado na interface atual. A configuração inclui GitHub Pages e Vercel; a Vercel possui deploy de produção confirmado; GitHub Pages também tem workflow configurado. Consulte [Deploy](docs/operations/deployment.md) para a evidência e a divergência de aliases.

## Desenvolvimento local

Requisitos: Node.js 22, 24 ou 26 LTS e npm. Recomendado: Node.js 26 (versão definida em `.nvmrc`).

```sh
npm ci
npm run dev
```

## Validação e build

```sh
npm run lint
npm run build
npx playwright install --with-deps chromium
npm run test:e2e
```

Há testes unitários/contrato em `npm test`, testes Fastify em `npm run api:test` e integração PostgreSQL do catálogo em `npm run api:db:test`. Ainda não há cobertura de autenticação remota, outros domínios, componentes ou acessibilidade. A jornada pública tem testes Playwright no CI sobre builds de produção, em Chromium desktop/móvel e nas bases Vercel/GitHub Pages. Veja [execução e limites E2E](docs/testing/e2e-testing.md).

## API e catálogo local

O catálogo também está [publicado em produção](docs/operations/production-catalog.md). O baseline de contas/identidades e seus adapters existem, mas não há login remoto ou rotas protegidas integradas. Consulte a [revisão de continuidade de 21/11](docs/operations/resumption-review-2026-11-21.md).

O backend Fastify oferece health check e leitura pública do catálogo de comunidades. O catálogo exige PostgreSQL local; sem `DATABASE_URL`, as rotas de catálogo retornam 503 em vez de fingir uma lista vazia.

1. Instale dependências: `npm ci`.
2. Inicie um PostgreSQL local (exemplo apenas para desenvolvimento):
   ```bash
   docker run --name conectados-postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=conectados_dev -p 5432:5432 -d postgres:17-alpine
   ```
3. Configure a conexão local:
   ```bash
   export DATABASE_URL=postgresql://postgres:postgres@127.0.0.1:5432/conectados_dev
   ```
4. Aplique o esquema: `npm run api:migrate`.
5. Inicie a API: `npm run api:dev`.
6. Consulte:
   - `GET http://127.0.0.1:3001/api/v1/health/live`
   - `GET http://127.0.0.1:3001/api/v1/communities`

O banco começa vazio; ainda não existe endpoint administrativo para cadastrar comunidades. Não use dados pessoais, dados religiosos ou pedidos de oração reais. As credenciais do exemplo são exclusivamente locais e não devem ser reutilizadas.

### Testes PostgreSQL

`npm run api:db:test` executa testes destrutivos de migration/schema e exige um banco local separado cujo nome termine em `_test` (por exemplo, `conectados_test`). O teste remove e recria `communities`, `accounts`, `account_identities` e `schema_migrations`; nunca aponte essa variável para banco de desenvolvimento ou produção. O CI usa um serviço PostgreSQL efêmero. A suíte deve poder ser executada duas vezes consecutivas no mesmo banco. Os cenários de identidade usam transações revertidas, dados sintéticos e papéis locais sem credenciais; verificam os scripts reais de grants/auditoria e a consulta do adapter com permissões restritas.

## Antes de participação online com dados reais

O produto precisará, no mínimo, de decisões aprovadas sobre escopo e arquitetura, autenticação segura, backend e persistência, autorização por usuário, privacidade e LGPD, moderação operacional, backups, observabilidade, testes automatizados e processos de resposta a incidentes. O [registro de produção de 13/11](docs/operations/production-catalog.md) documenta o catálogo no Supabase. O [plano e histórico da migração para Neon](docs/operations/neon-migration.md) registra o provisionamento e a validação isolada. Esses registros não confirmam a troca do banco da aplicação em produção. Consulte a operação responsável antes de assumir qual provedor está ativo. Nenhuma credencial deve ser gravada no repositório.

## Documentação

O índice completo, por área, está em **[docs/README.md](docs/README.md)**. Os documentos principais:

**Visão e produto**

- [Contexto do projeto](docs/PROJECT_CONTEXT.md) — visão, princípios e estado real do protótipo.
- [Plano do MVP](docs/product/mvp.md) — direção comunitária aprovada; implementação e gates ainda pendentes.
- [Roadmap](docs/product/roadmap.md) — decisões e próximos passos sem cronograma aprovado.
- [Contrato público do catálogo](docs/product/community-catalog-public-contract.md) — allowlist F-07 e limites de privacidade.

**Arquitetura e dados**

- [Arquitetura do sistema](docs/architecture/system-architecture.md) — implementação atual e histórico da proposta.
- [Arquitetura de backend](docs/architecture/backend.md) — direção técnica aprovada e decisões de fornecedores ainda pendentes.
- [Contrato OpenAPI](docs/api/openapi.json) — draft de endpoints; health check e catálogo público implementados localmente.
- [Esquema PostgreSQL](docs/database/communities-schema.md) — migration inicial, índices e execução local.

**Segurança e decisões**

- [ADRs](docs/decisions/README.md) — decisões arquiteturais e seus status, incluindo identidade interna portável.
- [Threat model](docs/security/threat-model.md) — ameaças e controles iniciais.
- [Autorização](docs/security/authorization.md) — matriz inicial por papel e recurso.
- [Avaliação de autenticação](docs/security/auth-provider-evaluation.md) — comparação de Supabase Auth, Clerk e Better Auth; nenhum provedor selecionado.
- [Fronteira de identidade](docs/security/identity-boundary.md) — conta interna, identidades externas e portabilidade.

**Qualidade e histórico**

- [Revisão de engenharia de 11/11/2026](docs/reviews/AUDIT_REPORT.md) — correções, evidências e próximos passos.
- [Estratégia de testes](docs/testing/test-strategy.md) — capacidades atuais e plano de validação.
