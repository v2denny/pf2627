-- Folds, composição e tipos algébricos
-- Carregar no GHCi: :load a08.hs


-- Exemplos com funções do Prelude:
-- map (*2) [1,2,3] = [2,4,6]
-- filter even [1,2,3] = [2]
-- sum [1,2,3] = 6


somaRec :: [Int] -> Int
-- Recebe inteiros e devolve a soma, usando recursão.
somaRec [] = 0
somaRec (x:xs) = x + somaRec xs
-- Exemplo: somaRec [1,2,3] = 6


produtoRec :: [Int] -> Int
-- Recebe inteiros e devolve o produto, usando recursão.
produtoRec [] = 1
produtoRec (x:xs) = x * produtoRec xs
-- Exemplo: produtoRec [1,2,3,4] = 24


-- foldr já existe no Prelude. Assinatura para listas:
-- foldr :: (a -> b -> b) -> b -> [a] -> b
-- Recebe uma operação, o resultado para [] e a lista a processar.
-- A operação recebe um elemento e o resultado da cauda.
-- Exemplo: foldr (+) 0 [1,2,3] = 1 + (2 + (3 + 0)) = 6
-- Exemplo: foldr (+) 0 [] = 0
-- Exemplo: foldr (*) 1 [] = 1
-- Exemplo: foldr (*) 1 [2,3] = 6
-- Exemplo: foldr (*) 0 [2,3] = 0
-- Exemplo: (+) 2 3 = 5

-- Forma geral: foldr op base [x,y,z] = op x (op y (op z base))
-- Também se escreve: x `op` (y `op` (z `op` base)).
-- Os parênteses associam à direita; não impõem avaliação estrita.


soma :: [Int] -> Int
-- Recebe inteiros e devolve a soma, usando foldr.
soma xs = foldr (+) 0 xs
-- Alternativa: soma = foldr (+) 0
-- Exemplo: soma [1,2,3,4] = 10
-- Exemplo: soma [2,3] = 5
-- Exemplo: soma [] = 0


produto :: [Int] -> Int
-- Recebe inteiros e devolve o produto, usando foldr.
produto xs = foldr (*) 1 xs
-- Alternativa: produto = foldr (*) 1
-- Exemplo: produto [1,2,3,4] = 24
-- Exemplo: produto [2,3] = 6
-- Exemplo: produto [] = 1


-- (&&) exige que ambos os argumentos sejam True.
-- foldr (&&) True [True,True,False]
-- = True && (True && (False && True))
-- = False

-- (:) coloca um elemento à cabeça de uma lista.
-- Exemplo: 1 : [2,3] = [1,2,3]
-- foldr (:) [] [1,2,3] = 1 : (2 : (3 : [])) = [1,2,3]


-- foldl :: (b -> a -> b) -> b -> [a] -> b
-- A operação recebe primeiro o acumulador e depois o elemento.
-- Exemplo: foldl (+) 0 [1,2,3] = ((0 + 1) + 2) + 3 = 6
-- A associação importa quando a operação é a subtração:
-- foldr (-) 0 [1,2,3] = 1 - (2 - (3 - 0)) = 2
-- foldl (-) 0 [1,2,3] = ((0 - 1) - 2) - 3 = -6


dobro :: Int -> Int
-- Recebe um inteiro e devolve o seu dobro.
dobro n = 2 * n


maisUm :: Int -> Int
-- Recebe um inteiro e acrescenta-lhe 1.
maisUm n = n + 1
-- Exemplo: maisUm (dobro 3) = maisUm 6 = 7
-- Composição: (maisUm . dobro) 3 = 7
-- O ponto liga as funções: primeiro dobro, depois maisUm.
-- Aplicação: maisUm $ dobro 3 = 7
-- $ evita os parênteses: maisUm $ dobro 3 equivale a maisUm (dobro 3).


quadrado :: Int -> Int
-- Recebe um inteiro e devolve o seu quadrado.
quadrado n = n * n


somaQuadradosPares :: [Int] -> Int
-- Seleciona os pares, calcula os quadrados e soma-os.
somaQuadradosPares = sum . map quadrado . filter even
-- Exemplo: [1,2,3,4] -> [2,4] -> [4,16] -> 20
-- Exemplo: somaQuadradosPares [] = 0


valida :: Int -> Bool
-- Verifica se a nota está entre 0 e 20, incluindo os extremos.
valida n = n >= 0 && n <= 20


totalNotas :: [Int] -> Int
-- Conserva as notas válidas, duplica-as e soma os resultados.
totalNotas = foldr (+) 0 . map (*2) . filter valida
-- Exemplo: [-1,10,15,21] -> [10,15] -> [20,30] -> 50
-- Exemplo: totalNotas [0,20] = 40
-- Exemplo: totalNotas [] = 0


-- TIPOS ALGÉBRICOS


type Nome = String
type Idade = Int
-- São sinónimos: Nome continua a ser String e Idade continua a ser Int.
-- Exemplos de valores: "Ana" :: Nome; 20 :: Idade.


data Estado = Criado | Pago | Enviado | Entregue
    deriving (Eq, Show)
-- Estado é o tipo; os quatro nomes são os seus construtores.
-- Eq permite comparar; Show permite mostrar os valores no GHCi.
-- Exemplo: Pago == Pago = True
-- Exemplo: Pago == Enviado = False
-- Exemplo: show Pago = "Pago"


podeEnviar :: Estado -> Bool
-- Recebe um estado e indica se é Pago.
podeEnviar Pago = True
podeEnviar _ = False               -- _ cobre os restantes estados.
-- Exemplo: podeEnviar Pago = True
-- Exemplo: podeEnviar Criado = False


-- Versão sem records, comentada porque a definição seguinte a substitui:
-- data Pessoa = Pessoa String Int deriving Show
-- ana :: Pessoa
-- ana = Pessoa "Ana" 20
-- O construtor recebe o nome e a idade: Pessoa :: String -> Int -> Pessoa.
-- deriving Show permite mostrar o valor; ana continua a ter tipo Pessoa.


data Pessoa = Pessoa
    { nome :: String, idade :: Int }
    deriving Show
-- O record dá nomes aos campos e cria as funções de acesso:
-- nome :: Pessoa -> String; idade :: Pessoa -> Int.

ana :: Pessoa
ana = Pessoa { nome = "Ana", idade = 20 }
-- Também se pode construir com: Pessoa "Ana" 20.
-- Exemplo: nome ana = "Ana"
-- Exemplo: idade ana = 20
-- No GHCi: ana mostra Pessoa {nome = "Ana", idade = 20}.


data Forma
    = Circulo Double
    | Retangulo Double Double
    deriving Show
-- Uma Forma é um círculo OU um retângulo.
-- Circulo recebe o raio; Retangulo recebe os dois lados.
-- Circulo :: Double -> Forma
-- Retangulo :: Double -> Double -> Forma

formas :: [Forma]
formas = [Circulo 2, Retangulo 3 4]
-- Ambos os elementos têm tipo Forma, apesar de usarem construtores diferentes.


area :: Forma -> Double
-- Recebe uma forma e calcula a área. Assume medidas não negativas.
area (Circulo r) = pi * r * r
area (Retangulo a b) = a * b
-- Pattern matching extrai o raio ou os lados da forma recebida.
-- Exemplo: area (Retangulo 3 4) = 12
-- Exemplo: area (Circulo 0) = 0
-- Exemplo: area (Circulo 2) é aproximadamente 12.5664


-- EXERCÍCIOS AUTÓNOMOS — RESOLUÇÕES


areaTotal :: [Forma] -> Double
-- Recebe formas, calcula as suas áreas e soma-as.
areaTotal = foldr (+) 0 . map area
-- map area :: [Forma] -> [Double]
-- foldr (+) 0 :: [Double] -> Double, neste contexto.
-- Exemplo: areaTotal [Retangulo 3 4, Circulo 0] = 12
-- Exemplo: areaTotal [Circulo 1, Circulo 1] é aproximadamente 6.2832
-- Exemplo: areaTotal [] = 0


lengthFold :: [a] -> Int
-- Conta os elementos de uma lista de qualquer tipo.
lengthFold = foldr (\_ acc -> 1 + acc) 0
-- A lambda ignora o elemento (_) e acrescenta 1 à contagem da cauda.
-- Exemplo: lengthFold [10,20,30] = 3
-- Exemplo: lengthFold [] = 0


filterFold :: (a -> Bool) -> [a] -> [a]
-- Recebe um teste e uma lista; conserva os elementos que passam no teste.
filterFold p = foldr (\x acc -> if p x then x : acc else acc) []
-- acc é a lista construída a partir da cauda.
-- Se p x for True, coloca x à cabeça; caso contrário, mantém acc.
-- Exemplo: filterFold even [1,2,3,4] = [2,4]
-- Exemplo: filterFold even [] = []


reverseFold :: [a] -> [a]
-- Inverte a ordem dos elementos, usando foldl.
reverseFold = foldl (\acc x -> x : acc) []
-- Cada elemento é colocado à cabeça do acumulador.
-- Para [1,2,3], o acumulador passa por [], [1], [2,1] e [3,2,1].
-- Exemplo: reverseFold [1,2,3] = [3,2,1]
-- Exemplo: reverseFold [] = []


mapFold :: (a -> b) -> [a] -> [b]
-- Recebe uma transformação de a para b e aplica-a a cada elemento.
mapFold f = foldr (\x acc -> f x : acc) []
-- x tem tipo a; f x tem tipo b; o acumulador acc tem tipo [b].
-- A lambda transforma x e coloca o resultado à cabeça de acc.
-- Exemplo: mapFold dobro [1,2,3] = [2,4,6]
-- Exemplo: mapFold even [1,2,3] = [False,True,False]
-- Exemplo: mapFold dobro [] = []


-- DESAFIO — TOTAL E QUANTIDADE DE NOTAS VÁLIDAS


resumoNotas :: [Int] -> (Int,Int)
-- Devolve (soma das notas válidas, quantidade de notas válidas).
resumoNotas = foldr passo (0,0) . filter valida
    where
        passo n (s,q) = (n+s,q+1)
-- where define a função auxiliar local passo.
-- passo :: Int -> (Int,Int) -> (Int,Int)
-- n é a nota; s é a soma acumulada; q é a quantidade acumulada.
-- O padrão (s,q) separa as duas componentes do acumulador.
-- Exemplo: resumoNotas [-1,10,15,21] = (25,2)
-- Exemplo: resumoNotas [0,20] = (20,2)
-- Exemplo: resumoNotas [] = (0,0)
