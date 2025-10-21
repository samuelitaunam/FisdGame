# 🎮 Fisd Game

> Projeto desenvolvido para a **Game Jam** da Católica.  
> Criado com **Godot Engine**, e publicado futuramente na **itch.io**.

---

## 🧠 Sobre o Projeto

**Fisd Game** é um jogo em desenvolvimento criado como parte do projeto acadêmico **Game Jam**.  
Nosso objetivo é explorar conceitos de design, jogabilidade e narrativa, desenvolvendo uma experiência divertida e criativa do zero.

O projeto será documentado aqui, desde as ideias iniciais até a versão final publicada.

---

## 🕹️ Tecnologias e Ferramentas

- **Motor de jogo:** [Godot Engine](https://godotengine.org/)
- **Linguagem:** GDScript
- **Plataforma de publicação:** [itch.io](https://itch.io/)
- **Controle de versão:** Git / GitHub
- **Comunicação e organização:** Microsoft Teams, Grupo Whatsapp.
- **Arte e áudio:** [ a definir... ]

---

## 🗂️ Estrutura de Pastas

```bash
FisdGame/
│
├── 📁 assets/ # Recursos brutos (não editados)
│ ├── art/ # Imagens, sprites, tilesets, backgrounds
│ │ ├── characters/ # Personagens
│ │ ├── enemies/ # Inimigos
│ │ ├── tilesets/ # Conjuntos de tiles
│ │ ├── props/ # Objetos de cenário
│ │ └── ui/ # Elementos de interface (botões, HUD, etc.)
│ │
│ ├── audio/ # Arquivos de som e música
│ │ ├── sfx/ # Efeitos sonoros (tiro, pulo, dano, etc.)
│ │ └── music/ # Trilhas sonoras
│ │
│ └── fonts/ # Fontes usadas no jogo
│
├── 📁 scenes/ # Cenas do Godot (.tscn)
│ ├── levels/ # Fases do jogo
│ ├── ui/ # Menus, HUD, telas de pausa, etc.
│ ├── characters/ # Jogadores, NPCs, inimigos
│ └── misc/ # Outras cenas auxiliares
│
├── 📁 scripts/ # Scripts GDScript (.gd)
│ ├── player/ # Lógica do jogador
│ ├── enemies/ # Lógica dos inimigos
│ ├── ui/ # Scripts de interface
│ ├── systems/ # Mecânicas centrais (inventário, física, etc.)
│ └── utils/ # Scripts genéricos/reutilizáveis
│
├── 📁 shaders/ # Shaders personalizados (se houver)
│
├── 📁 data/ # Dados salvos, configurações ou JSONs
│
│   # Documentos do projeto
├── README.md # Este arquivo
├── roadmap.md # Cronograma e objetivos
├── design_doc.md # Documento de design do jogo (GDD)
│
├── 📁 exports/ # Builds geradas para Itch.io e testes
│
├── 📁 tests/ # Testes de cena ou protótipos rápidos
│
├── icon.png # Ícone do jogo
├── project.godot # Arquivo principal do projeto
└── LICENSE # (opcional) Licença ou créditos
```

---

## 📘 Documentação

| Documento        | Descrição |
|------------------|------------|
| `README.md`      | Visão geral e registro de progresso. |
| `roadmap.md`     | Planejamento de etapas do desenvolvimento. |
| `design_doc.md`  | Documento de design do jogo (história, gameplay, arte, etc.). |

---

## 📅 Cronograma e Etapas

| Etapa | Descrição | Status |
|-------|------------|--------|
| 🧩 **Ideia inicial** | Definição do tema e mecânicas base | 🔄 Em andamento |
| ✏️ **Conceito e roteiro** | História, personagens e ambientação | ⏳ A iniciar |
| 🧱 **Prototipagem** | Mecânicas básicas e testes de jogabilidade | ⏳ A iniciar |
| 🎨 **Arte e som** | Criação de assets e trilha sonora | ⏳ A iniciar |
| 🧰 **Desenvolvimento** | Implementação completa no Godot | ⏳ A iniciar |
| 🧪 **Testes e ajustes** | Correção de bugs e melhorias | ⏳ A iniciar |
| 🚀 **Publicação** | Lançamento no itch.io | ⏳ A iniciar |
| 🏁 **Apresentação final** | Entrega para a Game Jam | ⏳ A iniciar |

---

## 🧩 Ideia do Jogo

*(Aqui vocês podem escrever sobre o conceito central do jogo conforme forem definindo)*

**Tema:**  
> Exemplo: “Explorar o equilíbrio entre ciência e imaginação em um mundo caótico.”

**Gênero:**  
> Exemplo: Plataforma / Puzzle / Aventura / 2D ou 3D

**Resumo da mecânica:**  
> Exemplo: “O jogador controla um personagem capaz de manipular forças físicas para resolver desafios e restaurar o equilíbrio do mundo.”

---

## 🧑‍💻 Equipe

| Integrante | Função | Contato |
|-------------|---------|----------|
| [Nome 1] | Programação | [@GitHub ou email] |
| [Nome 2] | Game Design / Roteiro | |
| [Nome 3] | Arte / Animação | |
| [Nome 4] | Áudio / Efeitos Sonoros | |
| [Nome 5] | QA / Documentação | |

---

## 📖 Diário de Desenvolvimento

*(Espaço para registrar o progresso semanal ou diário — o “devlog” do projeto)*

### 📅 Dia 1
- [x] Brainstorm de ideias
- [ ] Definição do gênero
- [ ] Escolha do estilo visual

### 📅 Dia 2
- [ ] Protótipo inicial no Godot
- [ ] Teste de física e colisão
- [ ] Criação de placeholder art

### 📅 Dia 3
- [ ] Implementação das mecânicas principais
- [ ] Primeiro nível jogável

*(e assim por diante...)*

---

## 🧰 Como Executar o Projeto

1. Instale o [Godot Engine](https://godotengine.org/download)
2. Clone o repositório:
   ```bash
   git clone https://github.com/usuario/fisd-game.git
