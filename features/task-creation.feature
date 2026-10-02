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

  Scenario: Tentar criar uma tarefa duplicada
    Given que já existe uma tarefa com o título informado
    When o usuário tentar criar uma nova tarefa com o mesmo título
    Then o sistema deve informar que a tarefa já existe

  Scenario: Criar uma tarefa com prioridade
    Given que o usuário está na página de criação de tarefas
    When informar o título da tarefa
    And selecionar uma prioridade para a tarefa
    And confirmar a criação
    Then a nova tarefa deve ser adicionada à lista com a prioridade selecionada
    
  Scenario: Criar uma tarefa com data de vencimento
    Given que o usuário está na página de criação de tarefas
    When informar o título da tarefa
    And selecionar uma data de vencimento
    And confirmar a criação
    Then a nova tarefa deve aparecer corretamente na lista de tarefas
    And a data de vencimento deve ser exibida na tarefa
    Then a nova tarefa deve ser adicionada à lista
    And a data de vencimento deve ser exibida na tarefa

  Scenario: Criar uma tarefa com descrição
    Given que o usuário está na página de criação de tarefas
    When informar o título e uma descrição
    And confirmar a criação
    Then a tarefa deve ser criada com a descrição informada


  Scenario: Criar uma tarefa com categoria
    Given que o usuário está na página de criação de tarefas
    When informar o título da tarefa
    And selecionar uma categoria
    And confirmar a criação
    Then a tarefa deve ser criada com a categoria selecionada

  Scenario: Criar uma tarefa com lembrete
    Given que o usuário está na página de criação de tarefas
    When informar o título da tarefa
    And definir uma data e horário para o lembrete
    And confirmar a criação
    Then a tarefa deve ser criada com sucesso
    And o lembrete deve ser exibido na tarefa