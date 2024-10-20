test : Int -> Int -> Int
test i j = i + j + 5

main : IO ()
main = putStrLn $ show $ test 1 2
