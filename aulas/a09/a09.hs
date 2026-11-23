-- Aula 09 - Estruturas recursivas e árvores binárias de pesquisa
-- Carregar no GHCi: :load a09.hs


-- RELEMBRAR A RECURSÃO SOBRE LISTAS

conta :: [a] -> Int
-- Recebe uma lista e devolve o número de elementos.
conta [] = 0                         -- Lista vazia: zero elementos.
conta (_:xs) = 1 + conta xs          -- Conta a cabeça e continua na cauda.
-- Exemplo: conta [10,20,30] = 3


-- DEFINIR UMA ÁRVORE BINÁRIA

data Arvore a
    = Vazia
    | No a (Arvore a) (Arvore a)
    deriving (Eq, Show)
-- Vazia representa uma árvore sem nós.
-- No guarda um valor e duas subárvores: esquerda e direita.
-- Eq permite comparar árvores com ==; Show permite mostrá-las no GHCi.
-- No :: a -> Arvore a -> Arvore a -> Arvore a


folha :: a -> Arvore a
-- Constrói uma árvore com um único nó, sem filhos.
folha x = No x Vazia Vazia
-- Exemplo: folha 'A' = No 'A' Vazia Vazia


ex :: Arvore Int
-- Árvore usada nos exemplos e exercícios da aula.
--             4
--           /   \
--          2     6
--         / \
--        1   3
ex = No 4
     (No 2 (folha 1) (folha 3))
     (folha 6)


-- EXERCÍCIO ORIENTADO: TAMANHO

tamanho :: Arvore a -> Int
-- Conta todos os nós da árvore, incluindo a raiz.
tamanho Vazia = 0                   -- Árvore vazia: zero nós.
tamanho (No _ esq dir) =
    1 + tamanho esq + tamanho dir   -- Raiz + nós da esquerda + nós da direita.
-- Exemplo: tamanho Vazia = 0
-- Exemplo: tamanho (folha 'A') = 1
-- Exemplo: tamanho ex = 5


-- EXERCÍCIO ORIENTADO: ALTURA

altura :: Arvore a -> Int
-- Devolve o número de nós no caminho mais longo da raiz até uma folha.
altura Vazia = 0                    -- Árvore vazia: altura zero.
altura (No _ esq dir) =
    1 + max (altura esq) (altura dir) -- Escolhe o ramo mais alto e conta a raiz.
-- Exemplo: altura Vazia = 0
-- Exemplo: altura (folha 'A') = 1
-- Exemplo: altura ex = 3


-- PERCURSOS DE UMA ÁRVORE

preorder :: Arvore a -> [a]
-- Devolve os valores por esta ordem: raiz, esquerda, direita.
preorder Vazia = []
preorder (No x esq dir) =
    [x] ++ preorder esq ++ preorder dir
-- Exemplo: preorder ex = [4,2,1,3,6]


inorder :: Arvore a -> [a]
-- Devolve os valores por esta ordem: esquerda, raiz, direita.
inorder Vazia = []
inorder (No x esq dir) =
    inorder esq ++ [x] ++ inorder dir
-- Exemplo: inorder ex = [1,2,3,4,6]
-- Numa árvore de pesquisa, inorder devolve os valores por ordem crescente.


postorder :: Arvore a -> [a]
-- Devolve os valores por esta ordem: esquerda, direita, raiz.
postorder Vazia = []
postorder (No x esq dir) =
    postorder esq ++ postorder dir ++ [x]
-- Exemplo: postorder ex = [1,3,2,6,4]
-- Todos os percursos devolvem [] quando recebem Vazia.


-- ÁRVORES BINÁRIAS DE PESQUISA
-- Em cada nó, os valores da esquerda são menores do que o valor da raiz
-- e os da direita são maiores. Não guardamos valores repetidos.


-- EXERCÍCIO AUTÓNOMO: PROCURAR

procura :: Ord a => a -> Arvore a -> Bool
-- Recebe um valor e uma árvore de pesquisa; devolve True se o encontrar.
-- Ord a permite comparar valores com < e >.
procura _ Vazia = False            -- Não encontrou o valor.
procura v (No x e d)
    | v < x     = procura v e      -- Valor menor: só procura à esquerda.
    | v > x     = procura v d      -- Valor maior: só procura à direita.
    | otherwise = True             -- Valor igual: encontrou-o.
-- Exemplo: procura 3 ex = True (visita 4, 2 e 3)
-- Exemplo: procura 5 ex = False (visita 4, 6 e Vazia)
-- Exemplo: procura 3 Vazia = False


-- EXERCÍCIO AUTÓNOMO: INSERIR

insere :: Ord a => a -> Arvore a -> Arvore a
-- Insere um valor numa árvore de pesquisa, mantendo a ordem.
insere v Vazia = folha v           -- Ao chegar a Vazia, cria uma folha.
insere v t@(No x e d)
    | v < x     = No x (insere v e) d  -- Reconstrói o nó com a nova esquerda.
    | v > x     = No x e (insere v d)  -- Reconstrói o nó com a nova direita.
    | otherwise = t                   -- Se já existir, mantém a árvore.
-- t@(No x e d) permite usar tanto o nó completo (t) como as suas partes.
-- Exemplo: insere 5 Vazia == folha 5
-- Exemplo: inorder (insere 5 ex) = [1,2,3,4,5,6]
-- Exemplo: insere 4 ex == ex


-- DESAFIO 1: CONSTRUIR UMA ÁRVORE A PARTIR DE UMA LISTA

fromList :: Ord a => [a] -> Arvore a
-- Insere todos os elementos da lista numa árvore inicialmente vazia.
fromList xs = foldr insere Vazia xs
-- Aqui, foldr insere os elementos da direita para a esquerda.
-- Exemplo: fromList [1,3,2] = insere 1 (insere 3 (insere 2 Vazia))
-- Exemplo: fromList ([] :: [Int]) == Vazia
-- Exemplo: fromList [7,7] == folha 7 (não duplica valores)


-- DESAFIO 2: COMPARAR ÁRVORES COM OS MESMOS VALORES
-- fromList [1,3,2] cria uma árvore com raiz 2 e folhas 1 e 3.
-- fromList [3,2,1] cria uma árvore com raiz 1, seguida de 2 e 3 à direita.
-- Exemplo: inorder (fromList [1,3,2]) = [1,2,3]
-- Exemplo: inorder (fromList [3,2,1]) = [1,2,3]
-- Exemplo: altura (fromList [1,3,2]) = 2
-- Exemplo: altura (fromList [3,2,1]) = 3
-- Ao procurar 3, na primeira árvore visitamos 2 e 3.
-- Na segunda, visitamos 1, 2 e 3.


-- DESAFIO 3: CONTAR, MEDIR E PROCURAR

arvore :: Arvore Int
arvore = No 2 (folha 1) (folha 3)
--             2
--           /   \
--          1     3
-- Exemplo: tamanho arvore = 3 (1 + 1 + 1)
-- Exemplo: altura arvore = 2 (1 + max 1 1)
-- Exemplo: procura 3 arvore = True (visita 2 e 3)
