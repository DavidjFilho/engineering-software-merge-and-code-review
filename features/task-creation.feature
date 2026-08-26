Feature: Criação de tarefa
  Como usuário do sistema
  Quero criar uma nova tarefa
  Para organizar as atividades que preciso realizar

  Scenario: Criar uma tarefa com sucesso
    Given que o usuário está na página de criação de tarefas
    When informar o título da tarefa
    And confirmar a criação
    Then a nova tarefa deve ser adicionada à lista de tarefas

    Scenario: Tentar criar uma tarefa sem título
    Given que o usuário está na página de criação de tarefas
    When tentar criar uma tarefa sem informar um título
    Then o sistema deve informar que o título é obrigatório