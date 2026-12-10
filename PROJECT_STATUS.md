# Project Status — CarJobFinance

> Atualizado: 2026-12-10 | Branch: master | Deploy: nenhum confirmado (versão 1.0.0+8 preparada)

## ✅ Feito (Production-Ready)
- [x] Premium: limite de lembretes gratuitos e personalização bloqueada para quem não é premium (PR #4)
- [x] Premium: exportação CSV e PDF bloqueada para quem não é premium, com relatórios de exemplo desfocados
- [x] Premium: aviso de renovação automática e de eliminação de conta no paywall
- [x] Premium: se a loja não responder, o entitlement resolve após timeout
- [x] Versão 1.0.0+8 (PR #5)
- [x] Finais de linha LF para ficheiros Swift (PR #6)
- [x] Capturas de ecrã de telemóvel da Play Store atualizadas (`store_assets/screenshots`)
- [x] Testes: `settings_page_test` deixa de criar `AppDatabase` real (sem aviso do drift nesse ficheiro)

## 🚧 Em Progresso / Próximo
| Item | Blocker | ETA |
|------|---------|-----|
| Premium em produção: produtos, RevenueCat e webhook | Contas Play Console e RevenueCat (dono, ver 🙋) | — |

## 🙋 Só o dono
- [x] Criar os produtos de assinatura no Play Console: plano base anual com 7 dias grátis, app na faixa de teste interna — https://play.google.com/console
- [x] Criar o projeto no RevenueCat: entitlement `premium` e offering com o plano anual — https://app.revenuecat.com/
- [x] Configurar o webhook do RevenueCat para a Edge Function do Supabase e guardar as chaves no `.env` local e nos secrets do Supabase (nunca no repositório)
- [x] Teste manual de compra no Android com licenciados de teste do Play Console (só funciona com build assinado enviado à Play)
- [x] Rever os textos finais dos benefícios e da amostra borrada em cada idioma
- [x] Escolher o visual do paywall e do cadeado, seguindo o tema atual do app

## 🐛 Known Issues
Sem issues registadas nesta revisão.

## 📋 Backlog Priorizado
### Alta
Sem itens.
### Média
1. Testes: os restantes ficheiros de widget ainda criam `AppDatabase()` real (aviso do drift "created multiple times", 14 ocorrências em `flutter test`).

## 📊 Métricas / Health
| Métrica | Valor | Meta |
|---------|-------|------|
| Testes | 420 a passar (`flutter test`, 2026-12-10) | todos a passar |
| Análise | `flutter analyze` sem issues (2026-12-10) | sem issues |

## 🏗️ Decisões de Arquitetura Pendentes
Nenhuma registada.
