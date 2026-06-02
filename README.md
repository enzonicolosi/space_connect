# 🛰️ Space Connect

**Monitoramento de Debris Espaciais em Órbita Terrestre Baixa (LEO)**

Global Solution FIAP 2026 — Tema: **Indústria Espacial**
Disciplina: Mobile com Flutter — Prof. Carlos Adão

---

## 📝 Descrição da Solução

O **Space Connect** é um aplicativo mobile desenvolvido em Flutter para o
monitoramento e a classificação de detritos espaciais (*space debris*) em órbita
terrestre baixa (LEO). O app reúne dados de eventos espaciais reais, classifica
cada objeto por nível de risco (crítico, alto, médio e baixo) e emite alertas
visuais quando há objetos em situação crítica, oferecendo um painel claro e
acessível sobre um problema crescente e pouco visível: o lixo espacial.

O acúmulo de detritos em órbita representa risco direto à infraestrutura espacial
ativa — satélites de comunicação, GPS, observação climática e estações tripuladas.
Cada colisão gera novos fragmentos, aumentando o risco em cascata (efeito Kessler).
O Space Connect torna esse risco **visível, classificado e acompanhável**,
simulando o tipo de ferramenta que agências e empresas do setor usariam para
decidir quando realizar manobras evasivas.

### Objetivos de Desenvolvimento Sustentável (ODS) alinhados
- **ODS 9** — Indústria, Inovação e Infraestrutura
- **ODS 13** — Ação Contra a Mudança do Clima

---

## 🚀 Explicação da Proposta da Aplicação

A aplicação funciona com uma arquitetura **MVVM** e estratégia de dados
**offline-first**:

1. **Coleta de dados reais** — consome a API pública da NASA (**DONKI — Solar
   Flares**), trazendo eventos espaciais reais com data, classe e região. A classe
   do evento (X, M, C…) é convertida em nível de risco do objeto.
2. **Cache local** — antes de chamar a rede, o app verifica um cache válido (TTL de
   15 minutos) salvo via `SharedPreferences`, abrindo rápido e economizando
   requisições.
3. **Fallback resiliente** — se a API falhar, o app exibe um conjunto de dados de
   exemplo baseado em fragmentos reais conhecidos (COSMOS 2251, Iridium 33, etc.),
   garantindo que a tela nunca fique vazia.

### Principais funcionalidades
- **Dashboard** com resumo (total, críticos, alto risco), gráfico de distribuição
  por risco e banner de alerta para objetos críticos.
- **Listagem** completa com filtro por nível de risco.
- **Tela de detalhes** com dados orbitais, origem, data de detecção, análise de
  risco e link da fonte NASA.
- **Favoritos** persistentes entre sessões.
- **Configuração de alertas** com preferência persistida.
- Tratamento completo dos estados de **carregamento, sucesso e erro**.

### Arquitetura e organização
```
lib/
├── core/
│   ├── constants/        # AppConstants (endpoints, chaves, TTL)
│   └── services/         # LocalStorageService (SharedPreferences)
├── data/
│   ├── models/           # DebrisModel
│   └── repositories/     # DebrisRepository (API NASA + cache + fallback)
├── viewmodels/           # DebrisViewModel, FavoritesViewModel, SettingsViewModel
└── views/
    ├── screens/          # Splash, Home, Lista, Detalhes, Favoritos, Sobre
    └── widgets/          # DebrisCard, RiskBadge, RiskPieChart
```

### Tecnologias utilizadas
- Flutter 3.x / Dart 3.x
- `provider` — gerenciamento de estado (MVVM)
- `http` — consumo da API REST
- `shared_preferences` — persistência local
- `fl_chart` — gráficos
- `google_fonts` — tipografia

---

## ▶️ Como executar

```bash
# 1. Gerar as pastas de plataforma (caso o projeto não as tenha)
flutter create .

# 2. Instalar as dependências
flutter pub get

# 3. Executar (desktop Windows ou emulador recomendados para evitar CORS na API)
flutter run -d windows
# ou
flutter run -d chrome
```

> **Observação:** ao rodar na web (Chrome), a API da NASA pode ser bloqueada por
> CORS e o app exibirá os dados de fallback. Para visualizar os dados reais,
> prefira executar no Windows desktop ou em um emulador Android. Recomenda-se
> também substituir a `DEMO_KEY` por uma chave gratuita própria em
> [api.nasa.gov](https://api.nasa.gov/).

---

## 👥 Integrantes do Grupo

| Nome | RM |
|------|----|
| Felipe Mion de Andrade | RM 553715 |
| Enzo Croquer | RM 553213 |
| Samuel Guilherme Monte | RM 554154 |

---

## 🎥 Vídeo Pitch

🔗 **[https://youtu.be/gbFt9A2UWvM?si=rG7X-K_cMemMHi2k]**

---

## 🔗 Repositório

🔗 **[https://github.com/enzonicolosi/space_connect]**

---

*Global Solution FIAP 2026 — Prof. Carlos Adão*
