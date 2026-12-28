# Project Status — CarJobFinance

> Atualizado: 2026-12-28 | Branch: master | Deploy: faixa de teste interno (versão 1.0.0+10); primeiro pedido de produção (2026-12-11) recusado; segundo enviado em 2026-12-28

## ✅ Feito (Production-Ready)
- [x] Premium: limite de lembretes gratuitos e personalização bloqueada para quem não é premium (PR #4)
- [x] Premium em produção: produtos no Play Console, entitlement e offering no RevenueCat, webhook para a Edge Function e teste de compra no Android (itens do dono concluídos)
- [x] Premium: exportação CSV e PDF bloqueada para quem não é premium, com relatórios de exemplo desfocados
- [x] Premium: aviso de renovação automática e de eliminação de conta no paywall
- [x] Premium: se a loja não responder, o entitlement resolve após timeout
- [x] Versão 1.0.0+8 (PR #5)
- [x] Versão 1.0.0+9 (`61433ba`)
- [x] Versão 1.0.0+10 (PR #30), disponível na faixa de teste interno desde 2026-12-11
- [x] Finais de linha LF para ficheiros Swift (PR #6)
- [x] Capturas de ecrã de telemóvel da Play Store atualizadas (`store_assets/screenshots`)
- [x] Testes: `settings_page_test` deixa de criar `AppDatabase` real (sem aviso do drift nesse ficheiro)
- [x] Testes: todos os testes usam `AppDatabase` em memória; `flutter test` sem avisos "created multiple times" do drift (2026-12-10)
- [x] Textos da listagem da Play Store em pt-BR (`store_assets/play-listing-pt-BR.txt`)

## 🚧 Em Progresso / Próximo
| Item | Blocker | ETA |
|------|---------|-----|
| Aguardando o Google analisar o segundo pedido de acesso à produção | Análise do Google (até 7 dias) | 2027-01-04 |
| Aguardando o Google rever a versão 1.0.0+10 no teste fechado (Alpha) | Revisão do Google (até 7 dias) | 2027-01-04 |

  - Quando o Google responder ao segundo pedido: se aprovar, publicar em produção a versão 1.0.0+10; se pedir mudanças, corrigi-las e enviar o pedido de novo.

## 🙋 Só o dono
- [x] Enviar para revisão a versão 1.0.0+10 no teste fechado (Alpha) (2026-12-28) — https://play.google.com/console
- [x] Enviar o segundo pedido de acesso à produção (2026-12-28, 14:13); o primeiro foi recusado por precisar de mais testes — https://play.google.com/console
- [x] Publicar URLs públicos da política de privacidade e da exclusão de conta via GitHub Pages (repositório `carjobfinance-site`): https://shina369.github.io/carjobfinance-site/privacy.html e https://shina369.github.io/carjobfinance-site/delete-account.html
- [x] Colar os URLs acima na Play Console (política de privacidade e página de exclusão de conta)
- [x] Colar os textos de `store_assets/play-listing-pt-BR.txt` na ficha da Play Console
- [x] Preencher Data safety, classificação de conteúdo, público-alvo e declaração de anúncios (sem anúncios) na Play Console
- [x] Justificar a permissão `SCHEDULE_EXACT_ALARM` na Play Console (decisão: manter; o código cai para alarmes inexatos se a permissão for negada)
- [x] Enviar o AAB (`flutter build appbundle --release`) para a faixa de teste interna — https://play.google.com/console
- [x] Preencher as notas da versão na faixa de teste interno (1.0.0+10)
- [x] Confirmar se a conta de developer exige teste fechado de 14 dias com 12 testadores antes da produção (pedido de acesso à produção já disponível no Play Console)
- [x] Enviar o pedido de acesso à produção no Play Console (2026-12-11, 13:12); o Google analisa em até 7 dias e avisa o dono por e-mail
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
| Testes | 433 a passar (`flutter test`, 2026-12-28) | todos a passar |
| Análise | `flutter analyze` sem issues (2026-12-28) | sem issues |

## 🏗️ Decisões de Arquitetura Pendentes
Nenhuma registada.
