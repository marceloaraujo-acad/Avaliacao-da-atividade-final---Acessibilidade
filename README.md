# Harmonia Instrumentos Musicais — Acessibilidade e Responsividade

Página da loja fictícia **Harmonia Instrumentos Musicais**, desenvolvida a partir da atividade
*Conserte a página* (Unidade 3 · HTML Semântico: a Base da Acessibilidade).

O projeto parte de uma página visualmente correta, mas inacessível para quem usa leitor de tela, e a leva
ao padrão **WCAG 2.1 nível AA**, com tema claro/escuro, respeito a movimento reduzido, formulário de
cadastro funcional e layout responsivo para desktop, tablet e celular.

**Autor:** Marcelo Augusto de Araújo
**Página publicada:** https://marceloaraujo-acad.github.io/acessibilidade-unidade3-atividade/
(publicada a partir da branch `responsividade`, que contém a versão completa)

---

## Resultados da validação

| Verificação | Resultado |
| --- | --- |
| Lighthouse — Acessibilidade, **mobile** | **100** |
| Lighthouse — Acessibilidade, **desktop** | **100** |
| axe-core (WCAG 2.0/2.1/2.2 A e AA + boas práticas), 3 larguras × 2 temas | **0 violações** |
| axe-core com o formulário em estado de erro | **0 violações** |
| html-validate | **0 erros** |
| Rolagem horizontal da página em 320, 390, 820 e 1280 px | **nenhuma** |

Medições feitas com Lighthouse 12.8.2 e Chrome 153 sobre a página servida em `localhost`. Como reproduzir
no seu Chrome está na seção [Como validar](#como-validar).

> Ferramentas automáticas cobrem só parte dos critérios do WCAG. O teste com leitor de tela (NVDA,
> VoiceOver) e a navegação só com teclado continuam sendo necessários.

---

## Organização em branches

Cada implementação está em uma branch própria, empilhada sobre a anterior. A última (`responsividade`)
contém tudo.

| Ordem | Branch | O que entrega |
| --- | --- | --- |
| 1 | `correcao` | Correção semântica dos 7 blocos do checklist (landmarks, cabeçalhos, tabela, links, botões, listas, formulário) |
| 2 | `skip-link` | Link "Pular para o conteúdo principal" e foco visível em todos os controles |
| 3 | `prefers-color-scheme` | Tema claro e escuro automáticos, via variáveis CSS |
| 4 | `prefers-reduced-motion` | Animações só para quem não pediu redução de movimento |
| 5 | `formulario-cadastro` | Formulário de cadastro com validação acessível; carrinho funcional |
| 6 | `responsividade` | Layout para desktop, tablet e celular; tabela rolável acessível; este README |

---

## O que foi implementado

### 1. `correcao` — semântica
- `lang="pt-BR"` no `<html>`.
- Landmarks: `<header>`, dois `<nav>` distintos por `aria-label` (menu principal e trilha), `<main>`,
  `<aside>`, `<footer>`.
- Cabeçalhos em ordem única: `h1 > h2 > h3 > h4`, sem níveis pulados. O tamanho visual vem de classes CSS,
  não do nível do cabeçalho.
- Tabelas de layout removidas (substituídas por flexbox). A tabela de dados ganhou `<caption>`,
  `<thead>`/`<tbody>` e `<th scope="col">`/`<th scope="row">`.
- `<b>`, `<i>`, `<u>` e `<font>` trocados por `<strong>`, `<em>` e cabeçalho de verdade.
- Textos de link que fazem sentido sozinhos (nada de "clique aqui"); links que abrem nova aba avisam
  "(abre em nova aba)".
- Menu, trilha, categorias e links da lateral são listas (`<ul>`/`<ol>`).
- Formulário com `<label>` associado, `<fieldset>`/`<legend>` nos grupos de rádio e checkbox e
  obrigatoriedade dita em texto, não só pelo asterisco.

### 2. `skip-link` — navegação por teclado
- Primeiro elemento focável da página; fica fora da tela e aparece ao receber foco (WCAG 2.4.1).
- Leva ao `<main tabindex="-1">`, que recebe o foco programaticamente: o próximo `Tab` continua dentro do
  conteúdo, não volta ao menu.
- `:focus-visible` com contorno de 3 px e cor própria sobre fundos escuros (WCAG 2.4.7).

### 3. `prefers-color-scheme` — tema claro e escuro
- Todas as cores vivem em variáveis CSS (`:root`); o modo escuro redefine só as variáveis dentro de
  `@media (prefers-color-scheme: dark)`.
- `<meta name="color-scheme" content="light dark">` e `color-scheme` no CSS, para controles nativos e barras
  de rolagem acompanharem o tema.
- Pares de cor escolhidos para contraste mínimo de 4,5:1 em ambos os temas (WCAG 1.4.3); links, erros,
  placeholders e bordas de campo também foram ajustados no escuro.

### 4. `prefers-reduced-motion` — movimento
- Rolagem suave, transições dos botões e dos cartões e a animação de entrada das mensagens só existem em
  `@media (prefers-reduced-motion: no-preference)`.
- Com `reduce`, qualquer animação ou transição vira instantânea e a rolagem volta ao padrão (WCAG 2.3.3).

### 5. `formulario-cadastro` — cadastro funcional
- Validação própria (`novalidate`) para entregar mensagens que dizem **qual campo**, **o que está errado**
  e **como corrigir**, por exemplo: *"E-mail: o endereço parece incompleto. Use o formato
  nome@exemplo.com."*
- Regras: nome com sobrenome; e-mail válido; telefone opcional com 10 ou 11 dígitos; senha com 8+
  caracteres, letras e números; turno obrigatório.
- Erros ligados aos campos por `aria-describedby`, com `aria-invalid="true"` nos campos inválidos.
- **Resumo de erros** no topo (`role="alert"`) que recebe o foco ao falhar o envio; cada item é um link que
  leva ao campo correspondente.
- Revalidação ao digitar: o erro some assim que o campo fica válido.
- Sucesso anunciado em `role="status"`, com o foco movido para a mensagem e o formulário limpo.
- Campos com `autocomplete` adequado (`name`, `email`, `tel`, `new-password`).
- **Carrinho:** os botões "Adicionar ao carrinho" agora funcionam por mouse, Enter e Espaço. O contador do
  topo atualiza e uma região `role="status"` anuncia a ação. O nome acessível de cada botão continua
  começando pelo texto visível ("Adicionar ao carrinho: Stratocaster HSS", WCAG 2.5.3).
- **Envio simulado:** o projeto não tem servidor. Ao passar na validação, o JavaScript mostra a confirmação e
  limpa o formulário. Para integrar um backend, troque o bloco indicado por comentário em `script` por um
  `fetch('/enviar', ...)`.

### 6. `responsividade` — desktop, tablet e celular

| Faixa | Largura | Comportamento |
| --- | --- | --- |
| Desktop | acima de 960 px | Layout original: conteúdo + lateral de 250 px |
| Tablet | 601 a 960 px | Coluna única; "Conteúdo relacionado" vira bloco abaixo, em grade de colunas |
| Celular | até 600 px | Botões em largura total e com 44 px de altura; campos com 16 px (evita zoom no iOS); menu com alvos de toque de 44 px; tabela rola horizontalmente |

- A tabela de dados fica dentro de uma região rolável **focável por teclado** (`tabindex="0"` com
  `aria-label`), o que evita que o conteúdo escondido fique inacessível para quem não usa mouse.
- Nenhuma rolagem horizontal da página em 320 px (reflow, WCAG 1.4.10).
- `<meta name="viewport">` sem bloquear o zoom do usuário.

---

## Como validar

### Lighthouse (Chrome)
1. Abra a página publicada ou rode um servidor local (`python -m http.server` na pasta do projeto) e
   acesse `http://localhost:8000`.
2. Abra o DevTools (`F12`) → aba **Lighthouse**.
3. Marque somente **Accessibility**, escolha **Mobile** (depois **Desktop**) e clique em
   **Analyze page load**.
4. A nota esperada é **100**. Use uma janela anônima para que extensões não interfiram.

### Teclado
Pressione `Tab` desde o início: o primeiro foco é o "Pular para o conteúdo principal"; todos os controles
são alcançáveis, o foco é sempre visível e os botões respondem a `Enter` e `Espaço`.

### Tema e movimento
- **Tema:** altere o tema do sistema operacional, ou DevTools → `Ctrl+Shift+P` →
  *Emulate CSS prefers-color-scheme: dark*.
- **Movimento:** DevTools → `Ctrl+Shift+P` → *Emulate CSS prefers-reduced-motion: reduce*; as transições
  e a rolagem suave deixam de ocorrer.

### Responsividade
DevTools → ícone de dispositivos (`Ctrl+Shift+M`) e teste 1280 px, 820 px e 390 px. Também funciona
arrastar a janela até 320 px.

### Leitor de tela
NVDA: `H` (cabeçalhos), `D` (landmarks), `F` (campos de formulário), `T` (tabelas),
`Insert + F7` (lista de elementos). VoiceOver: rotor em `VO + U`.

---

## Arquivos

```
index.html              página completa (HTML + CSS + JavaScript em um único arquivo)
README.md               este documento
README-ATIVIDADE.md     enunciado original da atividade
CHECKLIST.md            checklist de verificação da atividade
.github/                workflow de verificação automática do professor
```

## Fluxo de trabalho (Git)

```bash
git checkout correcao
git checkout -b skip-link                 # e assim por diante, em cadeia
git add index.html
git commit -m "Skip link: foco visivel, destino focavel no main"
git push -u origin skip-link
```

GitHub Pages: https://marceloaraujo-acad.github.io/Avaliacao-da-atividade-final---Acessibilidade/index.html
