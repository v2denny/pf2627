
-- exercicio 1
dizerOla :: IO ()
dizerOla = do 
    putStrLn "Insira o seu nome: "
    nome <- getLine
    putStrLn ("Ola " ++ nome ++ "!")

-- exercicio 2
imprimeFicheiro :: IO ()
imprimeFicheiro = do
    conteudo <- readFile "nomes.txt"
    putStrLn conteudo

-- exercicio 3
imprimeNomeCompleto :: IO ()
imprimeNomeCompleto = do 
    putStrLn "Insira o seu primeiro nome:"
    nome <- getLine

    conteudo <- readFile "nomes.txt"

    let nomeCompleto = procuraNome nome (lines conteudo)
    putStrLn (nomeCompleto)

procuraNome :: String -> [String] -> String
procuraNome _ [] = "O nome procurado nao foi encontrado no ficheiro."
procuraNome nome (linha:linhas)
    | nome == head (words linha) = linha
    | otherwise = procuraNome nome linhas


-- exercicio 4
imprimeNomeUltimo :: IO ()
imprimeNomeUltimo = do 
    putStrLn "Insira o seu primeiro nome:"
    nome <- getLine

    conteudo <- readFile "nomes.txt"

    let nomeCompleto = procuraUltimoNome nome (lines conteudo)
    putStrLn (nomeCompleto)

procuraUltimoNome :: String -> [String] -> String
procuraUltimoNome _ [] = "O nome procurado nao foi encontrado no ficheiro."
procuraUltimoNome nome (linha:linhas)
    | nome == head (words linha) = last (words linha)
    | otherwise = procuraUltimoNome nome linhas


-- exercicio 5
imprimeNomeSegundo :: IO ()
imprimeNomeSegundo = do 
    putStrLn "Insira o seu primeiro nome:"
    nome <- getLine

    conteudo <- readFile "nomes.txt"

    let nomeCompleto = procuraSegundoNome nome (lines conteudo)
    putStrLn (nomeCompleto)

procuraSegundoNome :: String -> [String] -> String
procuraSegundoNome _ [] = "O nome procurado nao foi encontrado no ficheiro."
procuraSegundoNome nome (linha:linhas)
    | nome == head (words linha) = (words linha) !! 1
    | otherwise = procuraSegundoNome nome linhas

-- exercicio 6
ficheiroReversos :: IO ()
ficheiroReversos = do
    conteudo <- readFile "nomes.txt"

    let conteudoFormatado = formatarConteudo (lines conteudo) 
    writeFile "nomesreversos.txt" conteudoFormatado


formatarConteudo :: [String] -> String
formatarConteudo [] = ""
formatarConteudo (linha:linhas) = (last (words linha) ++ "," ++ head (words linha) ++ "\n") ++ formatarConteudo linhas 


-- exercicio 7
main :: IO ()
main = do 
    putStrLn "----------------------"
    putStrLn "         MENU         "
    putStrLn "----------------------"
    putStrLn "(1) Dizer Ola"
    putStrLn "(2) Imprimir ficheiro"
    putStrLn "(3) Imprimir nome completo"
    putStrLn "(4) Imprimir ultimo nome"
    putStrLn "(5) Imprimir segundo nome"
    putStrLn "(6) Criar ficheiro com nomes invertidos \n"
    putStrLn "(0) Sair"
    putStrLn "----------------------"

    putStrLn "Insira a opcao:"
    opcao <- getLine 
    escolherOpcao opcao

escolherOpcao :: String -> IO ()
escolherOpcao opcao 
    | opcao == "1" = do 
                     dizerOla
                     main
    | opcao == "2" = do 
                     imprimeFicheiro
                     main
    | opcao == "3" = do 
                     imprimeNomeCompleto
                     main
    | opcao == "4" = do 
                     imprimeNomeUltimo
                     main
    | opcao == "5" = do 
                     imprimeNomeSegundo
                     main
    | opcao == "6" = do 
                     ficheiroReversos
                     main
    | opcao == "0" = putStrLn "A sair do programa!"