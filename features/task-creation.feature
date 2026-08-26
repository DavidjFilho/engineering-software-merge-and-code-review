Feature: Criação de tarefa
  Como usuário do sistema
  Quero criar uma nova tarefa
  Para organizar as atividades que preciso realizar

  Scenario: Criar uma tarefa com sucesso
    Given que o usuário está na página de criação de tarefas
    When informar o título da tarefa
    And confirmar a criação
    Then a nova tarefa deve aparecer na lista de tarefas

  Scenario: Tentar criar uma tarefa com título vazio
    Given que o usuário está na página de criação de tarefas
    When informar apenas espaços no título da tarefa
    And confirmar a criação
    Then o sistema deve informar que o título da tarefa é inválido