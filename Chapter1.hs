import Data.List (sortOn)

-- HC1T1 - Task 1: Function Composition
double :: Num a => a -> a
double x = x * 2

increment :: Num a => a -> a
increment x = x + 1

doubleThenIncrement :: Num a => a -> a
doubleThenIncrement = increment . double

-- HC1T2 - Task 2: Pure Function Example
circleArea :: Floating a => a -> a
circleArea r = pi * r * r

-- HC1T3 - Task 3: Checking if a Number is Greater than 18
greaterThan18 :: (Ord a, Num a) => a -> Bool
greaterThan18 x = x > 18

-- HC1T4 - Task 4: Composing a Function to Process Player Data
extractPlayers :: [(String, Int)] -> [String]
extractPlayers = map fst

sortByScore :: [(String, Int)] -> [(String, Int)]
sortByScore = reverse . sortOn snd

topThree :: [(String, Int)] -> [(String, Int)]
topThree = take 3

getTopThreePlayers :: [(String, Int)] -> [String]
getTopThreePlayers = extractPlayers . topThree . sortByScore

-- HC1T5 - Task 5: Laziness in Haskell
infiniteNumbers :: [Integer]
infiniteNumbers = [0..]

firstN :: Int -> [Integer]
firstN n = take n infiniteNumbers

-- HC1T6 - Task 6: Using Type Signatures
addNumbers :: Int -> Int -> Int
addNumbers x y = x + y

-- HC1T7 - Task 7: Converting Fahrenheit to Celsius
fToC :: Floating a => a -> a
fToC f = (f - 32) * 5 / 9

-- HC1T8 - Task 8: Higher-Order Functions
applyTwice :: (a -> a) -> a -> a
applyTwice f x = f (f x)

-- Main function to demonstrate all tasks
main :: IO ()
main = do
    putStrLn "HC1T1 - doubleThenIncrement 3:"
    print $ doubleThenIncrement 3

    putStrLn "\nHC1T2 - circleArea 5:"
    print $ circleArea 5

    putStrLn "\nHC1T3 - greaterThan18 20:"
    print $ greaterThan18 20

    let players = [("Alice",50),("Bob",80),("Charlie",30),("Dave",60)]
    putStrLn "\nHC1T4 - getTopThreePlayers:"
    print $ getTopThreePlayers players

    putStrLn "\nHC1T5 - firstN 5:"
    print $ firstN 5

    putStrLn "\nHC1T6 - addNumbers 5 7:"
    print $ addNumbers 5 7

    putStrLn "\nHC1T7 - fToC 98.6:"
    print $ fToC 98.6

    putStrLn "\nHC1T8 - applyTwice (+3) 10:"
    print $ applyTwice (+3) 10
