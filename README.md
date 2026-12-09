# Portal do Laboratório de Robótica — IFMS Campus Campo Grande

Projeto acadêmico de Linguagem de Programação II para registrar e divulgar a trajetória do Laboratório de Robótica. O portal reúne estudantes, coordenadores, atividades, participações, períodos letivos e conquistas.

## Integrantes

- Rhyan Santiago Komm  
- Stevan Meneghello Helpis

## Funcionalidades

- Consulta pública das informações do laboratório, estudantes e atividades.  
- Detalhes das atividades com coordenador, períodos, participantes, funções, contribuições e conquistas.  
- Login de coordenador e estudante ativos, com e-mail e senha.  
- Cadastro, consulta, edição, inativação e reativação de estudantes e coordenadores, preservando o histórico.  
- Cadastro, edição e exclusão de atividades, com associação a vários períodos letivos.  
- Participantes e conquistas gerenciados em abas na edição da atividade.  
- Tela unificada de períodos e relatórios, com seleção de um ou vários períodos e apresentação de cada atividade uma única vez.  
- Alteração de senha com a senha atual e recuperação por link temporário enviado por e-mail.  
- Interface em português, inglês, espanhol e francês.

## Tipos de acesso

| Acesso | Permissões |
| :---- | :---- |
| Visitante | Consultar as páginas públicas do portal. |
| Estudante ativo | Entrar em Minha conta, consultar o próprio perfil público, alterar a senha e sair. Sem acesso aos cadastros administrativos. |
| Coordenador ativo | Administrar os registros do portal, consultar relatórios e gerenciar a própria conta. |

Os estudantes são cadastrados por um coordenador. No login, selecione o tipo de conta correspondente ao cadastro. O mesmo e-mail pode existir nas duas tabelas, pois as contas são identificadas também pelo tipo.

A restrição administrativa é verificada no servidor. Um estudante autenticado recebe HTTP 403 ao tentar acessar uma rota administrativa diretamente. Uma sessão ausente ou inválida é encaminhada ao login. O status ativo e a credencial são revalidados nos acessos protegidos.

## Tecnologias e requisitos

- JDK 19 ou superior, com compilação configurada para Java 19\.  
- Maven.  
- Apache Tomcat 9, com `javax.servlet`.  
- PostgreSQL e conexão por DataSource JNDI `jdbc/PortalRobotica`.  
- JSP, Servlets, JDBC, DAO e JSTL.  
- Bootstrap 5.1.3 local, CSS e JavaScript próprios.  
- bcrypt 0.10.2 para senhas e JavaMail 1.6.2 para envio SMTP.  
- Windows de 64 bits para o Mailpit portátil incluído em `email-teste.zip`.

## Organização do projeto

| Caminho | Conteúdo |
| :---- | :---- |
| `src/main/java/br/edu/ifms/portalrobotica/model/` | Entidades. |
| `src/main/java/br/edu/ifms/portalrobotica/dao/` | Consultas e gravações no banco. |
| `src/main/java/br/edu/ifms/portalrobotica/controller/` | Servlets e controle das requisições. |
| `src/main/java/br/edu/ifms/portalrobotica/controller/seguranca/` | Autenticação, sessões, senhas e envio de e-mail. |
| `src/main/webapp/` | JSPs, recursos visuais e configuração da aplicação. |
| `src/main/resources/resources/` | Traduções nos quatro idiomas. |
| `src/main/resources/email.properties` | Configuração SMTP e endereço do portal. |
| `email-teste.zip` | Mailpit portátil, licença e atalhos de execução. |

O fluxo principal é: o Servlet recebe a requisição, o DAO acessa o PostgreSQL e a JSP apresenta os dados.

## 1\. Importar no Eclipse

1. Baixe o repositório e extraia-o, caso utilize Download ZIP.  
2. No Eclipse, selecione **File \> Import \> Maven \> Existing Maven Projects**.  
3. Escolha a pasta que contém `pom.xml` e finalize a importação.  
4. Configure um JDK compatível e o servidor Tomcat 9\.  
5. Execute **Maven \> Update Project** e aguarde as dependências.

## 2\. Preparar o banco de dados

Crie um banco PostgreSQL chamado `portal_robotica`, por exemplo pelo pgAdmin. Os scripts devem ser executados nesse banco.

### Instalação em banco vazio

Execute nesta ordem:

| Etapa | Arquivo ou ação | Finalidade |
| :---- | :---- | :---- |
| 1 | `banco.sql` | Criar as tabelas originais, os períodos iniciais e um coordenador ainda sem credenciais. |
| 2 | `banco_n2.sql` | Adicionar e-mail, hash da senha, status ativo e índices de unicidade. |
| 3 | `banco_tokens.sql` | Criar a estrutura dos links temporários de recuperação de senha. |
| 4 | Preencher as credenciais dos registros existentes | Preparar o primeiro coordenador e completar os demais cadastros antigos. |
| 5 | `banco_n2_obrigatorios.sql` | Tornar obrigatórios os campos de e-mail e hash, depois do preenchimento. |

### Primeiro coordenador

Não existem e-mail ou senha padrão para entrar. O coordenador inserido por `banco.sql` precisa receber as credenciais antes do primeiro login.

1. No Eclipse, execute a classe `br.edu.ifms.portalrobotica.controller.seguranca.SenhaUtil` como **Java Application**.  
2. Digite uma senha inicial no Console e pressione Enter. Utilize pelo menos 8 caracteres e no máximo 72 bytes em UTF-8.  
3. Copie o hash bcrypt gerado.  
4. No pgAdmin, abra o registro correto da tabela `coordenador` e preencha `email`, `senha_hash` com o hash gerado e `ativo` com `true`. Salve a edição.  
5. Complete também e-mail e hash dos estudantes e coordenadores antigos, caso existam, antes de executar `banco_n2_obrigatorios.sql`.

Para entrar no portal, utilize a senha original digitada no Console, não o hash. Depois do primeiro login, o coordenador pode cadastrar outras contas pela interface.

### Banco que já estava funcionando

Faça backup antes de qualquer migração. Não execute novamente `banco.sql` sobre um banco existente. Se as colunas da N2 já estiverem presentes, não repita `banco_n2.sql`. Confira as etapas já aplicadas e execute somente as pendentes. As atualizações visuais, a seleção de vários períodos e o login de estudante não exigem novas tabelas.

## 3\. Configurar a conexão

Em `src/main/webapp/META-INF/context.xml`, ajuste a URL JDBC, o usuário e a senha do PostgreSQL para o ambiente de execução. Mantenha o nome do recurso como `jdbc/PortalRobotica`, pois `Conexao.java` procura `java:comp/env/jdbc/PortalRobotica`.

Exemplo do endereço JDBC: `jdbc:postgresql://localhost:5432/portal_robotica`.

Utilize credenciais locais no ambiente de execução e valores de exemplo no arquivo compartilhado publicamente.

## 4\. Executar o portal

1. Adicione o projeto ao Tomcat 9 no Eclipse.  
2. Confira se o contexto do módulo está definido como `/portal-robotica`.  
3. Execute **Project \> Clean**. Com o Tomcat parado, faça **Clean** e **Publish** na aba Servers; depois inicie o servidor.  
4. Acesse [http\://localhost:8080/portal-robotica](http://localhost:8080/portal-robotica).  
5. Clique em **Entrar**, escolha **Coordenador** e utilize as credenciais configuradas no banco.

Para compilar pelo Maven, na raiz do projeto:

```sh
mvn clean package
```

O WAR gerado é `target/portal-robotica.war`. O Tomcat e o JNDI também precisam estar configurados no ambiente em que o WAR for implantado.

## 5\. Iniciar o e-mail de teste

O envio utiliza JavaMail por SMTP. O Mailpit recebe as mensagens em uma caixa local, sem conta no Mailtrap e sem credenciais de serviço externo. As mensagens não são entregues no Gmail ou Outlook.

1. Extraia **`email-teste.zip` na raiz do projeto**. Dentro dele está a pasta `email-teste`. Se o extrator criar outra pasta externa, utilize a pasta interna que contém `mailpit.exe` e os atalhos.  
2. No mesmo computador em que o Tomcat está executando, abra `email-teste/INICIAR_EMAIL_TESTE.cmd` com dois cliques.  
3. Deixe a janela aberta durante o teste.  
4. Abra `email-teste/ABRIR_CAIXA_DE_EMAIL.url` ou acesse [http\://127.0.0.1:8025](http://127.0.0.1:8025).

O arquivo `src/main/resources/email.properties` deve conter:

```properties
SMTP_HOST=127.0.0.1
SMTP_PORT=1025
SMTP_FROM=portal@ifms.test
SMTP_TLS=false
SMTP_USER=
SMTP_PASSWORD=
APP_BASE_URL=http://localhost:8080/portal-robotica
```

&nbsp;

O SMTP atende na porta 1025 e a caixa abre pela porta 8025, sem usuário ou senha. Se o portal usar outro contexto ou porta HTTP, ajuste `APP_BASE_URL` para o endereço que abre a aplicação, sem barra final, e republique o projeto.

Variáveis de ambiente `SMTP_*` e `APP_BASE_URL` da execução do Tomcat prevalecem sobre o arquivo. Confira se não restaram configurações anteriores do Mailtrap.

O destino do envio depende da configuração do servidor do portal. A configuração acima utiliza o Mailpit do próprio computador do Tomcat, mesmo que a solicitação venha do navegador de outro computador.

### Testar a recuperação

1. No portal, abra **Entrar \> Esqueceu a senha?**.  
2. Selecione Estudante ou Coordenador e informe o e-mail de uma conta ativa cadastrada.  
3. Solicite o link e abra a mensagem na caixa do Mailpit.  
4. Acesse o link, informe a nova senha e confirme.  
5. Volte ao login e entre com o tipo de conta correto e a nova senha.

O token é aleatório, armazenado como hash SHA-256, expira em 15 minutos e tem uso único. A gravação da nova senha e o consumo do token usam a mesma transação. Um novo pedido invalida os links anteriores; aguarde pelo menos um minuto para repetir uma solicitação para a mesma conta.

A resposta é genérica, inclusive para conta inexistente ou inativa. Se a mensagem não chegar, confira o cadastro, o tipo de conta, o status ativo, a janela do Mailpit e as configurações publicadas.

Para encerrar o Mailpit, feche sua janela. As mensagens ficam em `email-teste/caixa-teste.db`; esse banco e seus arquivos auxiliares não precisam acompanhar a entrega.

## Uso da administração

| Tela | Operações |
| :---- | :---- |
| Estudantes e coordenadores | Cadastrar, consultar, editar, inativar e reativar, preservando os vínculos. |
| Atividades | Cadastrar, consultar, editar e excluir; associar coordenador e períodos. |
| Editar atividade \> Participantes | Vincular estudante, alterar função/contribuição e remover o vínculo. |
| Editar atividade \> Conquistas | Cadastrar, editar e excluir conquistas, exibidas também no detalhe público. |
| Períodos e relatórios | Marcar um ou vários períodos e gerar o relatório na mesma página, com atividades, participantes e conquistas, sem duplicação de atividades. |
| Minha conta | Consultar os próprios dados, alterar a senha e sair. |

Atividade e períodos são atualizados na mesma transação JDBC. A inativação de pessoas mantém o histórico existente. O relatório apresenta mensagens para períodos sem atividades e atividades sem participantes ou conquistas.

## Verificações para apresentação

1. Confira a consulta pública e os quatro idiomas.  
2. Entre como coordenador e demonstre as operações administrativas e os status ativo/inativo.  
3. Entre como estudante e confira Minha conta. Acesso direto a `/estudantes`, `/atividades` ou outra rota administrativa deve retornar 403\.  
4. Salve uma alteração de atividade com períodos e consulte novamente para demonstrar o commit.  
5. No banco de teste, anote o título e os períodos de uma atividade. Na edição, altere o título e, pelo Inspecionar do navegador, mude o valor de um checkbox de período para um ID inexistente, como `-1`; marque-o e tente salvar. Depois da falha, reabra a atividade e confira que os dados anteriores foram preservados pelo rollback.  
6. Gere relatórios para um e vários períodos, incluindo casos vazios e atividade vinculada a mais de um período selecionado.  
7. Teste alteração e recuperação de senha para os dois tipos de conta.  
8. Reabra um link já utilizado: deve ser recusado. Para demonstrar expiração sem esperar, gere outro link e altere apenas `expira_em` do respectivo registro de teste em `redefinicao_senha` para um instante passado; abra o link ainda não utilizado e confira a rejeição.  
9. Saia da conta e confirme que as rotas administrativas voltam a exigir login.

## Validação e entrega

A validação de desenvolvimento incluiu compilação dos fontes Java com `--release 19`, testes de autenticação/autorização dos Servlets e DAOs com JDBC de teste, conferência estrutural de JSP/JSTL e envio real de mensagem JavaMail ao Mailpit local. A execução completa das telas com Tomcat e PostgreSQL deve ser conferida no ambiente de avaliação.

Mantenha na raiz do repositório `pom.xml`, este `README.md`, os quatro scripts SQL e `email-teste.zip`, além da pasta `src` completa. Informe ao professor as credenciais das contas de demonstração criadas para a avaliação. Os scripts não fornecem credenciais padrão prontas para login.

Este documento reúne as instruções gerais, da N2 e do e-mail. Não é necessário manter `README_N2.md` e `README_EMAIL.md` como guias separados.

## Referências

- [Mailpit: instalação](https://mailpit.axllent.org/docs/install/)  
- [Mailpit: opções de execução](https://mailpit.axllent.org/docs/configuration/runtime-options/)  
- [OWASP: recuperação de senha](https://cheatsheetseries.owasp.org/cheatsheets/Forgot_Password_Cheat_Sheet.html)
