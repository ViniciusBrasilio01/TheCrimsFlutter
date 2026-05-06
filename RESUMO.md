# Resumo do Projeto: The Crims Clone

## Arquitetura
O projeto segue a **Clean Architecture** com abordagem **Feature First**.

### Estrutura de Pastas
- `lib/core`: Lógica compartilhada, provedores globais e utilitários.
- `lib/features/home`: Feature inicial do projeto.
  - `data`: Implementações de repositórios, modelos e fontes de dados (Isar).
  - `domain`: Entidades de negócio, interfaces de repositórios e casos de uso.
  - `presentation`: UI (páginas, widgets) e gerenciamento de estado (Riverpod).

## Tecnologias
- **Framework**: Flutter (Suporte para Android, iOS, Web, Windows, macOS, Linux).
- **Banco de Dados**: Isar Database (Persistência reativa).
- **Gerenciamento de Estado**: Riverpod (com `riverpod_generator`).
- **Navegação**: Flutter nativo (preparado para GoRouter no futuro).

## Funcionalidades Implementadas
- Estrutura base de Clean Architecture.
- Configuração inicial do Isar com provedor assíncrono.
- Tema claro e escuro (Material 3).
- Tela inicial com "Hello, World!" centralizado.

## Próximos Passos
- Implementar lógica de persistência real na feature `home`.
- Adicionar novas features como `auth` ou `character_creation`.
- Configurar rotas com `go_router`.
