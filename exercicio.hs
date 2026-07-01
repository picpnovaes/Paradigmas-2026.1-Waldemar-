-- ====================================================================
-- Resolução de Exercícios práticos em Haskell (1 ao 8)
-- ====================================================================

-- 1. Qual é o tipo de cada uma das seguintes expressões?
-- "squid" ++ "clam"           :: [Char] (ou String)
-- [True, False, True, True]   :: [Bool]
-- [True, False, 'a']          :: Erro de Tipo (lista heterogênea)
-- (True, False, 'a')          :: (Bool, Bool, Char)


-- 2. Encontrar o cubo de um valor do tipo Double
cube :: Double -> Double
cube x = x * x * x


-- 3. Encontrar a soma de três valores do tipo Double
sumThree :: Double -> Double -> Double -> Double
sumThree a b c = a + b + c


-- 4. Encontrar o valor da expressão quadrática (ax^2 + bx + c)
quadratic :: Double -> Double -> Double -> Double -> Double
quadratic a b c x = a * x^2 + b * x + c


-- 5. Inverter uma lista de forma recursiva
reverseList :: [a] -> [a]
reverseList []     = []
reverseList (x:xs) = reverseList xs ++ [x]


-- 6. Função recursiva para lista 'doubles' (dobrando o valor anterior)
doubles :: [Double]
doubles = gerarDobro 10.0
  where
    gerarDobro n = n : gerarDobro (n * 2)


-- 7. Lista infinita 'dollars' com juros compostos de 5% ao ano
dollars :: [Double]
dollars = calcularJuros 100.0
  where
    calcularJuros montante = montante : calcularJuros (montante * 1.05)


-- 8. Qual é o tipo de cada uma das seguintes expressões Haskell?
-- (Assumindo my_const :: a -> b -> a, append :: [a] -> [a] -> [a], my_map :: (a -> b) -> [a] -> [b])
-- my_const                    :: a -> b -> a
-- my_const True               :: b -> Bool
-- append                      :: [a] -> [a] -> [a]
-- append []                   :: [a] -> [a]
-- append [True, False]        :: [Bool] -> [Bool]
-- append [3] ['a', 'b']       :: Erro de Tipo (tipos incompatíveis)
-- append "squid" ['a', 'b']   :: [Char] (ou String)
-- my_map                      :: (a -> b) -> [a] -> [b]
-- my_map (my_const True)      :: [a] -> [Bool]