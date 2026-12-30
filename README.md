# Boletim Agro com IA (n8n + Ollama)

Automação no **n8n** que, todo dia às 7h, busca as notícias do agronegócio de Mato Grosso, pede a uma **IA local (Ollama)** um boletim curto para gestores e salva o resultado num arquivo `.md`.

Tudo gratuito e rodando no seu computador: n8n auto-hospedado + modelo local, sem custo de API e sem enviar dados para fora.

## Fluxo

```
[Todo dia às 7h] ─┐
                  ├─► [Notícias do agro (RSS)] ─► [10 mais recentes] ─► [Juntar manchetes]
[Testar agora] ───┘                                                          │
                                                                             ▼
                    [Ollama llama3.2] ──(modelo)──► [Resumir com IA] ─► [Transformar em arquivo] ─► [Salvar boletim]
```

O prompt manda a IA usar **só** as manchetes recebidas, não inventar fatos e listar os links usados (controle de alucinação).

## Instalação

> **Windows sem linha de comando:** dê dois cliques em `Instalar e verificar.bat`. Uma janela confere e instala o que falta (Node.js 22, Ollama, modelo) e inicia o n8n. Detalhes no [passo a passo de instalação](INSTALACAO.md).

1. **Ollama:** instale em https://ollama.com/download e baixe o modelo:
   ```bash
   ollama pull llama3.2
   ```
2. **n8n** (use o Node.js 22 LTS, de https://nodejs.org; versões mais novas podem falhar ao instalar o SQLite do n8n):
   ```bash
   npx n8n
   ```
   Abra http://localhost:5678 e crie seu usuário local.
3. **Importar o fluxo:** no n8n, clique em **+ (Create Workflow)** → menu **⋯** → **Import from File** → escolha `boletim-agro-ia.json`.
4. **Ligar o Ollama:** abra o nó **Ollama (llama3.2)** → em *Credential*, crie uma nova credencial **Ollama API** com o endereço `http://127.0.0.1:11434` (use `127.0.0.1`, não `localhost`: no Windows o Node.js tenta primeiro o endereço IPv6 e o Ollama não responde nele) → salve.
5. Clique em **Test workflow** (ou no nó **Testar agora**). O boletim aparece no nó **Resumir com IA** e é salvo como `boletim-agro-AAAA-MM-DD.md` na pasta onde o n8n foi iniciado (com o `Iniciar n8n.bat`, na pasta `boletins`). No n8n 2.x, a gravação em disco só é permitida nas pastas listadas em `N8N_RESTRICT_FILE_ACCESS_TO`; o `.bat` já configura isso.
6. Para rodar todo dia, ative o fluxo (chave **Active** no canto superior).

## Se a importação der erro: monte à mão (10 minutos)

1. **Manual Trigger** (nó "When clicking Test workflow").
2. **RSS Read** → URL:
   `https://news.google.com/rss/search?q=agroneg%C3%B3cio+Mato+Grosso&hl=pt-BR&gl=BR&ceid=BR:pt-419`
3. **Limit** → Max Items: `10`.
4. **Aggregate** → Individual Fields → campos `title` e `link`.
5. **Basic LLM Chain** → Prompt *Define below*, cole o texto do prompt que está no arquivo JSON (campo `text`).
6. No conector *Model* da Basic LLM Chain, adicione **Ollama Chat Model** → modelo `llama3.2`.
7. Opcional: **Convert to File** (*Convert to Text*, campo `text`) e **Read/Write Files from Disk** (*Write*), para salvar o arquivo.
8. Troque o Manual Trigger por um **Schedule Trigger** (todo dia às 7h) quando estiver funcionando.

## Ideias de evolução

- Enviar o boletim por e-mail (nó **Send Email** com SMTP) ou para um canal do Microsoft Teams.
- Trocar as notícias por e-mails recebidos, planilhas do SharePoint ou relatórios do ERP.
- Usar o assistente do projeto [rag-manuais-agro](https://github.com/CarlosMilonSilva/rag-manuais-agro) como ferramenta de um agente no n8n.

## Autor

**Carlos Milon Silva** — IA aplicada, IoT e sistemas embarcados para o agronegócio · Cuiabá-MT
[linkedin.com/in/carlosmilonsilva](https://www.linkedin.com/in/carlosmilonsilva)
