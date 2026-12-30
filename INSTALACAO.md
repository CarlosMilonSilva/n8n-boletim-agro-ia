# Instalação no Windows, passo a passo (sem linha de comando)

Tempo estimado: 30 minutos, a maior parte esperando downloads. Depois de instalado, o n8n é usado todo pelo navegador.

## Caminho fácil: o instalador

1. No GitHub, clique no botão verde **Code** → **Download ZIP**. Clique com o botão direito no arquivo baixado → **Extrair tudo**.
2. Dê dois cliques em **`Instalar e verificar.bat`**.
3. Abre uma janela com a lista do que precisa: Node.js 22, Ollama e o modelo. Item verde (✔) está pronto; item vermelho (✘) tem um botão ao lado que resolve.
4. Se o seu Node.js for de outra versão (24, 26…), o botão **Trocar para o 22** desinstala o atual, instala o 22 e limpa o cache do n8n.
5. Quando tudo estiver verde, clique em **Iniciar o n8n** e continue no passo 5 do caminho manual (importar e rodar o fluxo).

Nas próximas vezes, abra direto pelo **`Iniciar n8n.bat`**. Se o instalador não funcionar no seu computador, siga o caminho manual abaixo.

## Caminho manual

### 1. Instale o Ollama e o modelo

1. Baixe em [ollama.com/download](https://ollama.com/download) e instale. Deixe o Ollama aberto.
2. O modelo `llama3.2` pode ser baixado pela janela do projeto [rag-manuais-agro](https://github.com/CarlosMilonSilva/rag-manuais-agro) (botão **Baixar modelos**) ou digitando `ollama pull llama3.2` uma única vez.

### 2. Instale o Node.js 22 LTS

O n8n funciona com o Node.js **22 LTS**. Versões mais novas (24, 26) podem falhar ao instalar o banco de dados interno do n8n.

1. Se você já tem outro Node.js, desinstale em **Configurações → Aplicativos → Node.js → Desinstalar**.
2. Baixe o **Node.js 22 LTS** (instalador `.msi` para Windows) em [nodejs.org/en/download](https://nodejs.org/en/download) e instale com as opções padrão.
3. Se você já tentou rodar o n8n antes, apague a pasta de cache: cole `%LOCALAPPDATA%\npm-cache` na barra de endereço do Explorador de Arquivos e apague a pasta **`_npx`**.

### 3. Baixe este projeto

1. No GitHub, clique no botão verde **Code** e depois em **Download ZIP**.
2. Clique com o botão direito no arquivo baixado e escolha **Extrair tudo**.

### 4. Inicie o n8n

Dê dois cliques em **`Iniciar n8n.bat`**.

- O arquivo confere a versão do Node.js e avisa se precisar trocar.
- Na primeira vez, o n8n leva alguns minutos para baixar. Os avisos amarelos `npm warn deprecated` são normais e podem ser ignorados.
- O navegador abre sozinho em `http://localhost:5678` quando o n8n estiver pronto.
- Para desligar o n8n, feche a janela preta.

Na primeira vez, o n8n pede para criar uma conta local (nome, e-mail e senha). Ela fica só no seu computador.

### 5. Importe e rode o fluxo

1. Clique em **Create workflow**.
2. No menu **⋯** (canto superior direito), escolha **Import from File** e selecione `boletim-agro-ia.json`.
3. Dê dois cliques no nó **Ollama (llama3.2)** → em **Credential**, crie uma nova credencial **Ollama API** com o endereço `http://127.0.0.1:11434` (use `127.0.0.1`, não `localhost`: no Windows o Node.js tenta primeiro o endereço IPv6 e o Ollama não responde nele) → **Save**.
4. Clique em **Execute workflow**.
5. O boletim aparece no nó **Resumir com IA** e é salvo na pasta **`boletins`**, dentro da pasta do projeto.

## Se algo der errado

| Problema | Solução |
| --- | --- |
| `SQLite package has not been found installed` | Node.js mais novo que o 22: refaça o passo 2, inclusive apagar a pasta `_npx` |
| A janela fecha e diz que a versão do Node.js não serve | Refaça o passo 2 |
| O navegador não abre sozinho | Abra `http://localhost:5678` quando a janela mostrar "Editor is now accessible" |
| Erro "fetch failed" no nó **Resumir com IA** | Na credencial do Ollama, troque `localhost` por `127.0.0.1`: `http://127.0.0.1:11434`. Confira também se o Ollama está aberto |
| Erro "Status code 429" no nó **Notícias do agro (RSS)** | O Google Notícias bloqueou por excesso de acessos nos testes. Espere 15 a 30 minutos. Depois de um teste bem-sucedido, fixe o resultado do nó (ícone de alfinete, **Pin data**) para não consultar o Google a cada teste |
| Erro "is not writable" no nó **Salvar boletim** | No nó, troque o caminho por `C:\Users\SEU_USUARIO\.n8n-files\boletim.md` |

Prefere a linha de comando? Veja o [README](README.md).
