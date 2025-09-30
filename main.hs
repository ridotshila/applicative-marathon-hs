module Main where

import Control.Applicative (liftA2)

-- Step 1: Why Applicative functors?
-- Functors allow mapping, Applicative allows applying wrapped functions to wrapped values

-- Step 2: Our journey until now
functorExample :: Maybe Int
functorExample = fmap (+3) (Just 7) -- Just 10

-- Step 3: The limits of Functor
wrappedFunction :: Maybe (Int -> Int)
wrappedFunction = Just (*2)

wrappedValue :: Maybe Int
wrappedValue = Just 10

-- Step 4: Function application at the Functor level 🥇
applicativeExample :: Maybe Int
applicativeExample = wrappedFunction <*> wrappedValue -- Just 20

-- Step 5: Being pure 😇
pureExample :: Maybe Int
pureExample = pure 42 -- Just 42

-- Step 6: The Applicative type class
-- (<*>) and pure are the two main members

-- Step 7: The Applicative laws
lawIdentity :: Maybe Int
lawIdentity = pure id <*> Just 99 -- Just 99

lawHomomorphism :: Maybe Int
lawHomomorphism = pure (+1) <*> pure 3 -- Just 4

lawInterchange :: Maybe Int
lawInterchange = pure ($ 3) <*> pure (+1) -- Just 4

lawComposition :: Maybe Int
lawComposition = pure (.) <*> pure (+1) <*> pure (*2) <*> pure 3 -- Just 7

-- Step 8: 🎆 Programming with effects 🎆
addMaybes :: Maybe Int -> Maybe Int -> Maybe Int
addMaybes x y = (+) <$> x <*> y

effectsExample :: Maybe Int
effectsExample = addMaybes (Just 5) (Just 7) -- Just 12

effectsExampleFail :: Maybe Int
effectsExampleFail = addMaybes (Just 5) Nothing -- Nothing

listEffectsExample :: [Int]
listEffectsExample = (+) <$> [1,2] <*> [10,20] -- [11,21,12,22]

-- Step 9: Extra functions and Applicative as defined in base
liftA2Example :: Maybe Int
liftA2Example = liftA2 (*) (Just 3) (Just 4) -- Just 12

main :: IO ()
main = do
    putStrLn "=== Applicative Marathon Demo ==="
    putStrLn "Step 1: Functor Example"
    print functorExample

    putStrLn "\nStep 3: Applicative Example (limits of Functor)"
    print applicativeExample

    putStrLn "\nStep 5: Pure Example"
    print pureExample

    putStrLn "\nStep 7: Applicative Laws"
    print lawIdentity
    print lawHomomorphism
    print lawInterchange
    print lawComposition

    putStrLn "\nStep 8: Programming with effects"
    print effectsExample
    print effectsExampleFail
    print listEffectsExample

    putStrLn "\nStep 9: Extra functions (liftA2)"
    print liftA2Example
