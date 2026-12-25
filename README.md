# Química Gamer ⚗️

Jogo educativo de química em Flutter, **100% local**: sem internet, sem
conta, sem nuvem. O progresso fica salvo só no aparelho do aluno.

A ideia: um universo de modalidades sobre a tabela periódica que pode
crescer com novas subatividades sem quebrar o jogo — jogo, educação e
informação no mesmo lugar, para várias idades.

## Modalidades

### 1. Qual é o elemento? (quiz por famílias)
Na tela aparece só o **símbolo** do elemento e **5 opções de nome**,
sorteadas dentro de uma única família da tabela. Ao responder, o jogo
revela número atômico, nome e símbolo.

- As famílias são ordenadas da menor para a maior: família com menos
  elementos é nível mais fácil, porque a rodada termina mais rápido.
- Acertar **60% ou mais** de uma família libera a próxima; o **maior
  acerto** de cada família fica salvo.
- A seção de fases mostra quais famílias já foram concluídas e quais
  ainda estão fechadas. Dá para voltar e rejogar qualquer fase aberta.
- Ao concluir todas as famílias, libera o **Desafio Final**: 40
  elementos sorteados dos 118 da tabela inteira, também com meta de 60%.
  Jogar é escolha do aluno.

### 2. De qual elemento é a dica?
Uma **informação** sobre o elemento e **3 opções** de elementos:

- **Fácil** — família e estado físico ("é um gás nobre e está no estado
  gasoso", "qual destes é um metal?").
- **Médio** — curiosidade e uso do elemento no dia a dia, sem entregar
  o nome.
- **Difícil** — massa atômica, período e grupo.

Ao responder, dá para abrir a ficha completa do elemento.

### 3. Montar a tabela (arrastar e soltar)
Coloque cada elemento no seu lugar na tabela periódica. O **número
atômico fica escondido** nas cartas, para a ordem não ser revelada.
São 5 níveis (gases nobres → tabela completa com 118 elementos), com
cronômetro, dicas, pontuação, estrelas e recorde salvo por nível.
Elemento no lugar errado cai de volta para a reserva.

### 4. Laboratório: balancear equações
Ajuste os coeficientes até os átomos de cada elemento serem iguais dos
dois lados da equação — nada se cria, nada se perde. São 12 equações
reais (formação da água, amônia, combustões, fotossíntese, ferrugem…),
com contador de átomos ao vivo mostrando o que falta.

### Modo Estudo / Enciclopédia (consulta livre)
Modalidade de treinamento **sem gamificação**: todos os 118 elementos
para consultar, com busca (nome, símbolo ou número atômico) e filtros
por família e por estado (gases, líquidos, sólidos, sintéticos).
Tocar num elemento abre uma caixa com as informações principais; tocar
em "Ver tudo sobre este elemento" abre a tela inteira dele, com o
**átomo animado** (modelo de Bohr simplificado: núcleo e elétrons
girando nas camadas) e todos os dados que o jogo conhece.

## Segurança e privacidade

- **Nenhuma chamada de rede**: o app não pede permissão de internet no
  Android e não usa serviços em nuvem.
- **Sem autenticação** e sem coleta de dados pessoais.
- O único dado salvo é o progresso do jogo (maiores acertos e
  recordes), localmente, via `shared_preferences`.
- Dependências mínimas: Flutter, `cupertino_icons` e
  `shared_preferences`.
- A busca do Modo Estudo trata a entrada do usuário apenas como texto
  de filtro sobre a lista local (com limite de tamanho).

## Como rodar

Requer o [Flutter SDK](https://docs.flutter.dev/get-started/install).

```bash
flutter pub get
flutter run            # celular/emulador conectado
flutter run -d chrome  # navegador
flutter test           # testes automatizados
flutter analyze        # análise estática
```

## Estrutura

```
lib/
  main.dart                  entrada do app
  models/chemical_element.dart
  data/elements_data.dart    os 118 elementos (nome PT/EN, massa, estado,
                             família, período, grupo, descrição)
  data/equations_data.dart   equações do laboratório
  game/quiz_engine.dart      geração das perguntas (lógica pura, testável)
  services/progress_store.dart  progresso local + regra dos 60%
  screens/                   menu, quizzes, arrastar, laboratório,
                             estudo e ficha do elemento
  widgets/                   carta do elemento, tabela, átomo animado
test/                        dados, lógica do jogo e telas
```

Novas modalidades entram como uma tela nova em `lib/screens/` e um
cartão no menu — sem tocar nas existentes.

## Estado do projeto

Versão jogável com as quatro modalidades e o modo estudo funcionando,
testes automatizados cobrindo dados, regra dos 60%, geração de
perguntas, balanceamento e as telas principais.

Ideias para crescer (ainda não implementadas): montar moléculas,
laboratório virtual de misturas, escala de pH, modo contra o relógio,
trilha de aulas do básico ao avançado com figuras animadas e, no
futuro, visual 3D de verdade (hoje o átomo é 2D animado com
profundidade por gradientes e sombras).

> Nota: ícones padrão e o `gradle-wrapper.jar` não vão no repositório (são binários gerados). Rode `flutter create .` uma vez após clonar para regenerá-los.
