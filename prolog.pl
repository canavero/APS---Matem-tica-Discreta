% =======================================================
% FATOS: BASE DE CONHECIMENTO INICIAL
% =======================================================

% Funcionários e seus Cargos
funcionario(ana).
funcionario(bruno).
funcionario(carlos).
funcionario(diana).

cargo(ana, gerente).
cargo(bruno, dev_senior).
cargo(carlos, dev_junior).
cargo(diana, estagiario).

% Relações de Supervisão
supervisiona(ana, bruno).
supervisiona(ana, carlos).

% Participação em Projetos
participa(ana, projeto_alfa).
participa(bruno, projeto_alfa).
participa(carlos, projeto_beta).

% Relações Projeto -> Produto
desenvolve(projeto_alfa, produto_x).
desenvolve(projeto_beta, produto_y).

% Salários (representando a função Salário/1)
salario(ana, 8000).
salario(bruno, 5000).
salario(carlos, 3000).
salario(diana, 1500).

% Fato para a Fórmula 9
critico(projeto_alfa).

% =======================================================
% REGRAS: TRADUÇÃO DAS FÓRMULAS DE LPO
% =======================================================

% F3: Se participa(X, Y), então funcionario(X).
funcionario(X) :- participa(X, _). 

% F5: Dev Sênior participa de projetos que desenvolvem produto_x.
participa(X, P) :- 
    cargo(X, dev_senior), 
    desenvolve(P, produto_x).

% F6: Verifica se a hierarquia salarial é respeitada.
tem_salario_maior(X, Y) :- 
    supervisiona(X, Y), 
    salario(X, S1), 
    salario(Y, S2), 
    S1 > S2.

% F7: Simplificação da Carreira (Dev Junior implica potencial de crescimento)
caminho_de_carreira(X) :- 
    cargo(X, dev_junior).

% F9: Verifica se projetos críticos têm Dev Sênior (Cobertura de Risco)
projeto_critico_coberto(P) :- 
    critico(P), 
    participa(_, P), 
    cargo(_, dev_senior).

% F10: Regra de Envolvimento em Produto (usada na Inferência 1)
envolvido_em(X, D) :- 
    cargo(X, gerente), 
    participa(X, P), 
    desenvolve(P, D).
