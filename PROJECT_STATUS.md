# Project Status — CarJobFinance

> Atualizado: 2026-12-10 | Branch: master | Deploy: nenhum confirmado (versão 1.0.0+9 preparada)

## ✅ Feito (Production-Ready)
- [x] Premium: limite de lembretes gratuitos e personalização bloqueada para quem não é premium (PR #4)
- [x] Premium em produção: produtos no Play Console, entitlement e offering no RevenueCat, webhook para a Edge Function e teste de compra no Android (itens do dono concluídos)
- [x] Premium: exportação CSV e PDF bloqueada para quem não é premium, com relatórios de exemplo desfocados
- [x] Premium: aviso de renovação automática e de eliminação de conta no paywall
- [x] Premium: se a loja não responder, o entitlement resolve após timeout
- [x] Versão 1.0.0+8 (PR #5)
- [x] Versão 1.0.0+9 (`61433ba`)
- [x] Finais de linha LF para ficheiros Swift (PR #6)
- [x] Capturas de ecrã de telemóvel da Play Store atualizadas (`store_assets/screenshots`)
- [x] Testes: `settings_page_test` deixa de criar `AppDatabase` real (sem aviso do drift nesse ficheiro)
- [x] Testes: todos os testes usam `AppDatabase` em memória; `flutter test` sem avisos "created multiple times" do drift (2026-12-10)
- [x] Textos da listagem da Play Store em pt-BR (`store_assets/play-listing-pt-BR.txt`)

## 🚧 Em Progresso / Próximo
| Item | Blocker | ETA |
|------|---------|-----|
| Publicar na Google Play | Consola Play (dono, ver 🙋) | — |
| Colar os URLs de privacidade e de exclusão de conta na Play Console | Consola Play (dono) | — |
| Colar os textos de `store_assets/play-listing-pt-BR.txt` na ficha da Play Console | Consola Play (dono) | — |
| Preencher Data safety, classificação de conteúdo, público-alvo e declaração de anúncios | Consola Play (dono) | — |
| Justificar a permissão `SCHEDULE_EXACT_ALARM` na Play Console | Consola Play (dono) | — |
| Enviar o AAB para a faixa de teste interna | Consola Play (dono) | — |

## 🙋 Só o dono
- [x] Publicar URLs públicos da política de privacidade e da exclusão de conta via GitHub Pages (branch `gh-pages`): https://shina369.github.io/CarJobFinance/privacy.html e https://shina369.github.io/CarJobFinance/delete-account.html
- [ ] Colar os URLs acima na Play Console (política de privacidade e página de exclusão de conta)
- [ ] Colar os textos de `store_assets/play-listing-pt-BR.txt` na ficha da Play Console
- [ ] Preencher Data safety, classificação de conteúdo, público-alvo e declaração de anúncios (sem anúncios) na Play Console
- [ ] Justificar a permissão `SCHEDULE_EXACT_ALARM` na Play Console (decisão: manter; o código cai para alarmes inexatos se a permissão for negada)
- [x] Confirmar se a conta de developer exige teste fechado de 14 dias com 12 testadores antes da produção (pedido de acesso à produção já disponível no Play Console)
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
Sem itens.

## 📊 Métricas / Health
| Métrica | Valor | Meta |
|---------|-------|------|
| Testes | 420 a passar (`flutter test`, 2026-12-10) | todos a passar |
| Análise | `flutter analyze` sem issues (2026-12-10) | sem issues |

## 🏗️ Decisões de Arquitetura Pendentes
Nenhuma registada.
