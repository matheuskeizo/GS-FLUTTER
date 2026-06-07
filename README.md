# IonWatch

## Integrantes
- Matheus Keizo - RM557834
- Gabriel Shoiti - RM558945

## O que é o IonWatch?

Nosso projeto é um app de monitoramento de clima espacial. A ideia surgiu quando a gente pesquisou sobre a tempestade geomagnética de maio de 2024 que afetou GPS agrícola e redes de energia no Brasil, e percebeu que não existe nenhuma ferramenta brasileira acessível que avise esse tipo de coisa antes de acontecer.

O app mostra o índice Kp (que é basicamente o termômetro da atividade geomagnética) e cruza isso com os setores de infraestrutura de cada estado pra mostrar quem está em risco.

## Telas e fluxo

O app tem essa sequência:

1. **Splash** → aparece o logo por 3 segundos
2. **Intro** → 3 telas explicando o que o app faz, com botão de voltar e avançar
3. **Dashboard** → tela principal com o Kp atual, um carrossel arrastável com resumo e os botões pra navegar
4. **Eventos Solares** → lista com todos os eventos, dá pra filtrar por severidade (baixo, moderado, alto, severo)
5. **Detalhe do Evento** → clicou num evento, abre os detalhes com descrição e quais setores foram afetados
6. **Regiões** → seleciona o estado e vê quais setores estão em risco
7. **Alertas** → lista dos alertas emitidos, com toggle pra ver só os ativos ou todos

Fluxo resumido:
Splash → Intro → Dashboard ├── Eventos → Detalhe ├── Regiões └── Alertas


## Organização das pastas

lib/├── main.dart 
    ├── model/ → classes de dados (SolarEvent, Region, Alert, etc) 
    ├── navigation/ → rotas e navegação 
    ├── repository/ → dados mockados 
    └── ui/ ├── screens/ → telas do app 
            └── components/ → widgets reutilizáveis (KpIndicator, CarouselCard)
