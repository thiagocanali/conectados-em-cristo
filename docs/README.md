# Documentação

Índice da documentação do Conectados em Cristo, organizado por área. Os títulos abaixo são lidos de cada arquivo. O estado real do protótipo está descrito no [README](../README.md).

**Comece por:** [Contexto do projeto](PROJECT_CONTEXT.md) · [Plano do MVP](product/mvp.md) · [Arquitetura do sistema](architecture/system-architecture.md) · [Threat model](security/threat-model.md) · [ADRs](decisions/README.md)

## Geral

- [Conectados em Cristo — Contexto do Projeto](PROJECT_CONTEXT.md)
- [Folha de estudo para participantes](participant-study-sheet.md)

## Produto

- [Especificação Funcional — Comunidades do Conectados em Cristo](product/COMMUNITY_FUNCTIONAL_SPEC.md)
- [Roadmap de Execução — Conectados em Cristo](product/EXECUTION_ROADMAP.md)
- [Análise de Lacunas de Produto](product/PRODUCT_GAP_ANALYSIS.md)
- [Contrato público do catálogo de comunidades](product/community-catalog-public-contract.md)
- [Guias bíblicos e roteiros de encontro](product/editorial-guidelines.md)
- [Revisão editorial inicial da página do Evangelho](reviews/gospel-editorial-review-2026-12-27.md)
- [MVP — Conectados em Cristo](product/mvp.md)
- [Personas](product/personas.md)
- [Requisitos de Produto — Conectados em Cristo](product/requirements.md)
- [Roadmap — Conectados em Cristo](product/roadmap.md)
- [Jornadas de usuário](product/user-journeys.md)
- [Visão — Conectados em Cristo](product/vision.md)

## Arquitetura

- [Recomendação de Arquitetura](architecture/ARCHITECTURE_RECOMMENDATION.md)
- [Arquitetura de Backend — Conectados em Cristo](architecture/backend.md)
- [Banco de Dados — Conectados em Cristo](architecture/database.md)
- [Frontend](architecture/frontend.md)
- [Infraestrutura](architecture/infrastructure.md)
- [Integrações](architecture/integrations.md)
- [Arquitetura do Sistema — Conectados em Cristo](architecture/system-architecture.md)
- [Plano de migração — Vue CLI 5 para Vite](architecture/vue-cli-to-vite-migration-plan.md)

## API

- [Contratos de API](api/api-contracts.md)
- [Visão geral da API — Conectados em Cristo](api/api-overview.md)
- [Autenticação da API](api/authentication.md)
- [Inventário inicial de endpoints](api/endpoints.md)
- [openapi.json](api/openapi.json) — contrato em JSON

## Banco de dados

- [Esquema inicial de comunidades — PostgreSQL](database/communities-schema.md)
- [Dicionário de dados](database/data-dictionary.md)
- [Classificação de privacidade — Conectados em Cristo](database/privacy-classification.md)
- [Schema de dados](database/schema.md)

## Segurança e privacidade

- [Análise de Lacunas de Segurança — Conectados em Cristo](security/SECURITY_GAP_ANALYSIS.md)
- [Antifraude](security/anti-fraud.md)
- [D-14 — Gate de seleção do provedor de autenticação](security/auth-provider-decision-gate.md)
- [Avaliação de provedores de autenticação — D-14](security/auth-provider-evaluation.md)
- [Autenticação](security/authentication.md)
- [Contrato de dados confiáveis para autorização](security/authorization-data-contract.md)
- [Matriz de autorização detalhada — MVP](security/authorization-matrix-detailed.md)
- [Contrato de persistência para autorização server-side](security/authorization-persistence-contract.md)
- [Autorização — Conectados em Cristo](security/authorization.md)
- [Segurança de upload](security/file-upload-security.md)
- [Contrato do adaptador de identidade](security/identity-adapter-contract.md)
- [Fronteira interna de identidade e contas](security/identity-boundary.md)
- [Modelo de Segurança — Conectados em Cristo](security/security-model.md)
- [Modelo de ameaças — Conectados em Cristo](security/threat-model.md)

## Decisões (ADRs e decisões em aberto)

- [ADR 0001: documentação viva](decisions/0001-documentacao-viva.md)
- [ADR 0002: privacidade por padrão](decisions/0002-privacidade-por-padrao.md)
- [ADR-0003: Stack técnica do MVP](decisions/0003-stack-mvp.md)
- [ADR-0004: Persistência do MVP](decisions/0004-persistencia-mvp.md)
- [ADR-0005: Autenticação e sessões do MVP](decisions/0005-autenticacao-mvp.md)
- [ADR-0006: Backend API — Fastify + TypeScript](decisions/0006-backend-api.md)
- [ADR-0007: Identidade interna independente do provedor](decisions/0007-internal-identity-boundary.md)
- [ADR-0008: Jesus no centro e primeira jornada útil para igrejas](decisions/0008-christ-centered-learning.md)
- [ADR-0009: Testes de navegador para a jornada pública](decisions/0009-public-journey-browser-tests.md)
- [ADR-0015 — Auth independente do Supabase no Neon](decisions/0015-neon-better-auth.md)
- [Decisões em Aberto — Conectados em Cristo](decisions/OPEN_DECISIONS.md)
- [Architecture Decision Records (ADRs)](decisions/README.md)

## Operação, deploy e infraestrutura

- [Backups e recuperação](operations/backups.md)
- [Deploy](operations/deployment.md)
- [Resposta a incidentes](operations/incident-response.md)
- [Monitoramento](operations/monitoring.md)
- [Neon PostgreSQL migration — Conectados em Cristo](operations/neon-migration.md)
- [Observabilidade](operations/observability.md)
- [Catálogo em produção](operations/production-catalog.md)
- [Revisão de continuidade — 2026-11-21](operations/resumption-review-2026-11-21.md)
- [Suporte](operations/support.md)
- [Vercel preview deployment budget](operations/vercel-preview-budget.md)
- [Preparação de API Vercel e PostgreSQL Supabase](operations/vercel-supabase-readiness.md)

## Testes

- [Testes ponta a ponta da jornada pública](testing/e2e-testing.md)
- [Testes de segurança](testing/security-testing.md)
- [Estratégia de testes](testing/test-strategy.md)
- [Estratégia de testes](testing/testing-strategy.md)

## Moderação

- [Moderação de conteúdo](moderation/content-moderation.md)
- [Aplicação de medidas](moderation/enforcement.md)
- [Moderação de imagens](moderation/image-moderation.md)
- [Política de moderação](moderation/moderation-policy.md)
- [Denúncias](moderation/reporting.md)

## Jurídico e LGPD

- [Compliance](legal/compliance.md)
- [Cookies](legal/cookies.md)
- [Privacidade](legal/privacy.md)
- [Termos de uso](legal/terms.md)

## Negócio

- [Modelo de negócio](business/business-model.md)
- [Internacionalização](business/internationalization.md)
- [Métricas](business/metrics.md)
- [Monetização](business/monetization.md)

## Experiência de uso (UX)

- [Acessibilidade](ux/accessibility.md)
- [Design system](ux/design-system.md)
- [Arquitetura da informação](ux/information-architecture.md)

## Revisões de engenharia

- [Relatório de Auditoria — Conectados em Cristo](reviews/AUDIT_REPORT.md)

## Arquivo (material histórico ou aspiracional)

- [CONECTADOS EM CRISTO — PROMPT MESTRE DO PROJETO](archive/INSTR.md)
