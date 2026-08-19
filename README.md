<div align="center">

# 🏆 JIFS 2026 — Campus Sapucaia
### Dashboard de Controle de Horários, Conflitos & Escala de Professores
**Jogos Intercampus (JIFS 2026) — Fase Metropolitana**

![Supabase](https://img.shields.io/badge/Supabase-Realtime_PostgreSQL-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)
![Vercel](https://img.shields.io/badge/Vercel-Deployment-000000?style=for-the-badge&logo=vercel&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-ES6+-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![HTML5](https://img.shields.io/badge/HTML5-Modern_UI-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-Responsive_Design-1572B6?style=for-the-badge&logo=css3&logoColor=white)

<br/>

[📱 Testar no Navegador](#-como-rodar-localmente) • [⚡ Sincronização em Tempo Real](#-sincronização-em-tempo-real) • [🚀 Deploy na Vercel](#-deploy-na-vercel)

</div>

---

## 📖 Sobre o Projeto

O **Dashboard JIFS 2026 (Campus Sapucaia)** é uma aplicação web de alta performance projetada para centralizar o acompanhamento da agenda de jogos, gerenciar a escala do corpo docente responsável pelas partidas e detectar automaticamente conflitos de horários e sobrecargas de quadra durante os **Jogos Intercampus do IFSUL**.

Construído com arquitetura leve e moderna, o sistema oferece **sincronização automática em tempo real** entre múltiplos dispositivos (celulares, tablets e computadores) através do banco de dados na nuvem **Supabase (PostgreSQL + WebSockets)**.

---

## ✨ Principais Funcionalidades

- ⚡ **Sincronização em Tempo Real (Supabase WebSockets)**: Alterou a escala no celular? Todos os outros dispositivos conectados atualizam instantaneamente sem recarregar a página!
- 🗓️ **Matriz do Tempo e Quadras**: Visualização estilo grade conectando horários, quadras/locais e professores escalados com cores exclusivas para cada docente.
- 🚨 **Central Inteligente de Conflitos**: Detector automático que identifica jogos simultâneos sem professor atribuído ou professores duplicados no mesmo horário.
- 👥 **Gestão Completa de Professores (CRUD)**: Cadastro, edição e exclusão de docentes com preferências de modalidade, e-mail e paleta de cores personalizada.
- 📱 **Design Ultra Responsivo (Mobile First)**: Adaptado para navegação rápida de qualquer smartphone na beira da quadra ou notebook na organização.
- 🌗 **Dark / Light Mode**: Alternância de tema escuro e claro para melhor visibilidade em ambientes abertos ou fechados.
- 📊 **Exportação de Dados & Impressão**:
  - 📄 Exportação da tabela de jogos para **CSV / Excel**.
  - 🗄️ Gerador de scripts **SQL dinâmicos** para backup do banco.
  - 🖨️ Ficha oficial de acompanhamento da delegação pronta para impressão em papel.

---

## 🛠️ Tecnologias Utilizadas

- **Frontend**: HTML5 Semântico, CSS3 Moderno (Variáveis CSS, CSS Grid, Flexbox, Glassmorphism), JavaScript ES6+ Puro.
- **Backend / Banco de Dados**: Supabase PostgreSQL + SDK Supabase JS v2.
- **Realtime Broadcast**: WebSockets nativos do Supabase (`postgres_changes`).
- **Persistência Híbrida**: Supabase Cloud com fallback resiliente em IndexedDB e LocalStorage.
- **Hospedagem / CDNs**: Vercel & FontAwesome CDN.

---

## ☁️ Estrutura do Banco de Dados (Supabase)

O banco de dados relacional é estruturado pelas seguintes tabelas principais (definidas em [`schema.sql`](file:///c:/Users/ygorb/JIFSUL/schema.sql)):

| Tabela | Descrição |
| :--- | :--- |
| 🧑‍🏫 `professores` | Cadastro do corpo docente (id, nome, email, modalidade preferencial, cor hex). |
| 🏟️ `locais` | Lista de quadras e ginásios (Q1, Q2, Q3, Cavasotto, Unisinos, Praia). |
| 🏀 `jogos` | Tabela oficial dos jogos do torneio (horários, equipes, chave, status). |
| 📋 `atribuicoes_professores` | Vínculo oficial de qual professor é responsável por cada partida. |
| 🛡️ `escala_chefia_dia` | Registro do chefe da delegação por dia do evento. |

### Visões SQL Incluídas:
- `vw_agenda_sapucaia`: Agenda unificada do Campus Sapucaia com nomes e cores dos professores.
- `vw_conflitos_escala`: Consulta SQL automatizada que aponta jogos sem cobertura ou professores duplicados.

---

## 🚀 Como Rodar Localmente

1. **Clonar o Repositório**:
   ```bash
   git clone https://github.com/YgorBDev/JIFSUL.git
   cd JIFSUL
   ```

2. **Abrir a Aplicação**:
   Como é um projeto web moderno e estático, basta abrir o arquivo `index.html` em qualquer navegador web, ou servir via terminal:
   ```bash
   npx serve .
   ```

---

## 🌐 Conectando com o Supabase

O projeto já vem com as credenciais oficiais pré-configuradas no arquivo [`db.js`](file:///c:/Users/ygorb/JIFSUL/db.js):

```javascript
const SUPABASE_CONFIG = {
  url: "https://emclggaaxjdcmfcpglyq.supabase.co",
  anonKey: "sb_publishable_d2hPm2Qmv1Nk4jSowc_KUw_DUPKMg84"
};
```

Para aplicar o schema no seu projeto Supabase:
1. Acesse seu painel no [Supabase](https://supabase.com).
2. Abra o **SQL Editor**.
3. Execute o conteúdo do arquivo [`schema.sql`](file:///c:/Users/ygorb/JIFSUL/schema.sql).

---

## 📦 Deploy na Vercel

O projeto possui arquivo de rotas `vercel.json` pronto. Para publicar:

```bash
git remote add origin https://github.com/YgorBDev/JIFSUL.git
git branch -M main
git push -u origin main
```
Em seguida, conecte seu repositório no painel da [Vercel](https://vercel.com) para obter o link público!

---

<div align="center">

Desenvolvido para a Delegação do **Campus Sapucaia (IFSUL)** • JIFS 2026

</div>
