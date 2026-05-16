# LocalVault 🔒

**Aluno:** Felipe Hlatki Vieira
           ADS 5ª Fase
**Descrição:** Aplicativo Flutter focado em demonstrar diferentes estratégias e camadas de persistência local de dados (SharedPreferences, Hive e Flutter Secure Storage), aliando boas práticas arquiteturais aos princípios de privacidade da LGPD.

---

## Imagens

![Gif 1](./images/gif1.gif)

![Gif 2](./images/gif2.gif)

---

## Escolhas de Tecnologias de Persistência

### 1. Por que foi escolhido SharedPreferences para Configurações?
O **SharedPreferences** grava dados em formatos chave-valor simples (tipos primitivos como booleans, strings e ints). Configurações de interface (como tema claro/escuro, chaves de idioma selecionado ou flags de notificação) são dados leves, não relacionais e que precisam ser lidos de forma extremamente rápida na inicialização do app. 

### 2. Por que foi escolhido Hive para o Perfil do Usuário?
O **Hive** é um banco de dados NoSQL local em formato de caixas (*Boxes*), escrito inteiramente em Dart. Ele foi escolhido para o objeto `UserProfile` porque possibilita o armazenamento de objetos complexos customizados de forma muito rápida (com performance superior ao SQLite) usando geradores de código (`TypeAdapter`). Ele lida nativamente com estruturas e listas complexas sem o boilerplate de SQL clássico.

### 3. Por que foi escolhido flutter_secure_storage para o Token?
Dados sensíveis como chaves de API, segredos ou tokens JWT de autenticação nunca devem ser salvos em texto limpo no SharedPreferences ou Hive comum, pois aparelhos com Root/Jailbreak podem facilmente ler esses arquivos de sistema. O **flutter_secure_storage** utiliza as partições criptográficas de hardware nativas dos sistemas operacionais (**Keystore** no Android e **Keychain** no iOS), garantindo que o token fique protegido contra vazamentos e acessos maliciosos de outros apps.

---

## Instruções para Rodar o Projeto

-- Faça download do código no repositório

-- Extraia a pasta

-- Abra o aplicativo git Bash

-- Navegue até onde está a pasta baixada (provavelmente downloads) com 'cd downloads' e após isso 'cd cofre_local'

-- Agora que esta dentro da pasta aplique o comando 'code .'

-- No VS Code aperte 'Ctrl + J' para abrir o terminal

-- Com o emulador de celular aberto no "android studio" vá até o terminal e digite 'flutter run' para o app abrir

---

## Reflexão — LGPD
"Se este app fosse publicado na Play Store, quais dados ele estaria coletando e armazenando? Como você garantiria que o usuário está ciente disso e pode excluir seus dados?"

Resposta:
O aplicativo armazena dados de preferência de uso (Tema, Notificação e Idioma), dados cadastrais pessoais (Nome e E-mail), além de um identificador técnico de sessão (Token).

Para garantir a total conformidade com a LGPD e regras da Play Store:

Transparência e Consentimento: Logo na primeira inicialização do app, exibiríamos uma tela de Onboarding com os Termos de Uso e uma Política de Privacidade clara, detalhando de forma simples o porquê de usarmos o e-mail e nome (para fins de personalização de perfil do sistema).

Direito de Eliminação: O usuário tem total controle sobre seus dados pessoais de identificação. No menu de perfil foi implementado o botão "Limpar Dados (LGPD)" que executa o método de deleção definitiva (box.delete), assegurando o direito ao esquecimento, limpando o armazenamento local físico sem manter registros fantasmas.