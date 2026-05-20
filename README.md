# 🖥️ Help Desk Pro — Central de Suporte

Script `.bat` para analistas de suporte N1/N2 que centraliza as tarefas mais comuns do dia a dia em um menu interativo via Prompt de Comando.

---

## 📋 Funcionalidades

| Módulo | Recursos |
|--------|----------|
| 🖨️ **Impressoras** | Instalar via Print Server, remover, limpar fila de impressão, listar impressoras |
| 👤 **Perfil de Usuário** | Limpar temporários, resetar perfil corrompido, limpar cache do Teams e Outlook |
| 🌐 **Rede e Conectividade** | Renovar IP/DNS, reset TCP/IP e Winsock, mapear unidade de rede, ping, ipconfig |
| 🔧 **Sistema e Manutenção** | Limpeza de disco, reparar Windows (SFC/DISM), Windows Update, reiniciar serviços, informações do sistema |
| 📦 **Software e Processos** | Instalar/desinstalar MSI, listar processos com paginação, finalizar processos |
| ⚡ **Ferramentas Rápidas** | Atalhos para CMD, PowerShell, Gerenciador de Tarefas, Painel de Controle, Impressoras |

---

## ⚙️ Requisitos

- Windows 10 / Windows 11
- **Executar como Administrador** (obrigatório)
- PowerShell disponível (já incluso no Windows 10+)

---

## 🚀 Como usar

1. Faça o download do arquivo `Help Desk Pro.bat`
2. Clique com o botão direito → **Executar como Administrador**
3. Navegue pelo menu numérico e siga as instruções na tela

> ⚠️ O script verifica automaticamente se está sendo executado com privilégios de administrador. Caso contrário, exibe um aviso e encerra.

---

## 🖨️ Instalação de Impressora de Rede

A instalação de impressoras foi simplificada para conectar diretamente via Print Server:

```
Formato: \\SERVIDOR\NomeDaImpressora
Exemplo: \\SRV-PRINT01\HP-RH-01
```

O script tenta a instalação via `printui.dll` e, em caso de falha, utiliza o PowerShell como fallback automático.

---

## 📄 Listar Processos

A listagem de processos conta com **paginação automática**:

- `Espaço` → avança uma página
- `Enter` → avança linha a linha
- `Q` → encerra a listagem e retorna ao menu

---

## 📁 Estrutura do Script

```
Help Desk Pro.bat
├── Verificação de Admin
├── MENU PRINCIPAL
│   ├── [1] Impressoras
│   │   ├── Instalar (via Print Server)
│   │   ├── Remover
│   │   ├── Limpar Fila
│   │   └── Listar
│   ├── [2] Perfil de Usuário
│   │   ├── Limpar Temporários
│   │   ├── Resetar Perfil Corrompido
│   │   └── Limpar Cache Teams/Outlook
│   ├── [3] Rede e Conectividade
│   │   ├── Renovar IP e DNS
│   │   ├── Reset TCP/IP e Winsock
│   │   ├── Mapear Unidade de Rede
│   │   ├── Teste de Ping
│   │   └── Informações de Rede
│   ├── [4] Sistema e Manutenção
│   │   ├── Limpeza de Disco
│   │   ├── Reparar Windows (SFC + DISM)
│   │   ├── Windows Update
│   │   ├── Reiniciar Serviço
│   │   └── Informações do Sistema
│   ├── [5] Software e Processos
│   │   ├── Instalar MSI
│   │   ├── Desinstalar MSI
│   │   ├── Listar Processos (paginado)
│   │   └── Finalizar Processo
│   └── [6] Ferramentas Rápidas
│       ├── CMD
│       ├── PowerShell
│       ├── Gerenciador de Tarefas
│       ├── Painel de Controle
│       └── Impressoras
└── Subrotina: Barra de Progresso
```

---

## 🤝 Contribuindo

Contribuições são bem-vindas! Para sugerir melhorias:

1. Faça um fork do repositório
2. Crie uma branch: `git checkout -b melhoria/nome-da-melhoria`
3. Commit suas alterações: `git commit -m 'Adiciona nova funcionalidade X'`
4. Push para a branch: `git push origin melhoria/nome-da-melhoria`
5. Abra um Pull Request

---




---

> Desenvolvido para otimizar o atendimento de suporte técnico N1/N2 em ambientes Windows corporativos.
