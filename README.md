# 📚 NexBook

O **NexBook** é um aplicativo mobile desenvolvido em Flutter para auxiliar usuários na organização de suas leituras, permitindo cadastrar livros, definir a ordem de leitura, acompanhar o progresso e gerenciar autores de forma simples e intuitiva.

---

## 🎯 Objetivo

O aplicativo foi desenvolvido como atividade prática da disciplina de Desenvolvimento Mobile, utilizando Flutter e SQLite para armazenamento local dos dados.

O NexBook permite que o usuário mantenha uma lista organizada dos livros que deseja ler, possibilitando definir prioridades e acompanhar quais já foram concluídos.

---

## 🚀 Funcionalidades

### 📖 Gerenciamento de Livros
- Cadastro de livros
- Seleção de capa do livro através da galeria
- Associação do livro a um autor
- Armazenamento local utilizando SQLite

### ✍️ Gerenciamento de Autores
- Cadastro de autores diretamente pelo aplicativo
- Seleção de autores em lista suspensa (Dropdown)

### 📋 Lista de Leitura
- Exibição de todos os livros cadastrados
- Reordenação da lista por arrastar e soltar (drag and drop)
- Persistência da ordem salva no banco de dados

### ✅ Controle de Leitura
- Marcar livros como lidos
- Desmarcar livros lidos

### 🔍 Filtros
- Todos os livros
- Livros lidos
- Livros não lidos

### 🎨 Interface
- Logo personalizada do NexBook
- Splash Screen personalizada
- Interface simples e intuitiva

---

## 🛠️ Tecnologias Utilizadas

- Flutter
- Dart
- SQLite
- sqflite
- image_picker
- path_provider
- flutter_launcher_icons
- flutter_native_splash

---

## 📂 Estrutura do Projeto

```text
lib/

├── core/
│   └── database/
│       ├── database_helper.dart
│       └── migrations.dart
│
├── features/
│
│   ├── authors/
│   │
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│
│   └── books/
│       ├── data/
│       ├── domain/
│       └── presentation/
│
└── main.dart
```

---

## 🗄️ Banco de Dados

### Tabela: authors

| Campo | Tipo |
|---------|---------|
| id | INTEGER |
| name | TEXT |

### Tabela: books

| Campo | Tipo |
|---------|---------|
| id | INTEGER |
| title | TEXT |
| author_id | INTEGER |
| image_path | TEXT |
| is_read | INTEGER |
| sort_order | INTEGER |

---

## 📱 Telas

### Tela Inicial
- Lista de livros
- Filtros
- Reordenação da lista
- Marcação de leitura

### Cadastro de Livro
- Título
- Autor
- Capa do livro

### Cadastro de Autor
- Inclusão rápida através do botão "+" ao lado do campo de seleção de autor

---

## ⚙️ Como Executar

### 1. Clonar o projeto

```bash
git clone <URL_DO_REPOSITORIO>
```

### 2. Entrar na pasta

```bash
cd nexbook
```

### 3. Instalar dependências

```bash
flutter pub get
```

### 4. Executar

```bash
flutter run
```

---

## 📸 Demonstração

Durante a apresentação serão demonstradas as seguintes funcionalidades:

- Cadastro de autores
- Cadastro de livros
- Seleção de capa
- Organização da lista de leitura
- Marcação de livros lidos
- Persistência dos dados utilizando SQLite

---

## 👨‍💻 Desenvolvedor

**Murilo Nogueira Avarino**

Projeto acadêmico desenvolvido utilizando Flutter para a disciplina de Desenvolvimento Mobile.

---

## 📄 Licença

Projeto desenvolvido exclusivamente para fins acadêmicos.