-- Ejercicio 29: Server Log Analyzer (Proyecto Integrador)
import Data.List (nub)

-- Tipo de dato para una entrada de log
data LogEntry = LogEntry {
    ip      :: String,
    path    :: String,
    code    :: Int
} deriving (Show)

-- Parsear una linea de texto a LogEntry
parseLog :: String -> LogEntry
parseLog line =
    let parts = words line
    in LogEntry (parts !! 0) (parts !! 1) (read (parts !! 2))

-- Analizar lista de logs y obtener metricas
analyzeLogs :: [LogEntry] -> (Int, Int, [String])
analyzeLogs logs = (totalRequests, errorCount, uniqueIPs)
  where
    totalRequests = length logs
    errorCount = length (filter (\l -> code l >= 400) logs)
    uniqueIPs = nub (map ip logs)

-- Datos de ejemplo
rawLogs :: [String]
rawLogs = [
    "192.168.1.1 /index.html 200",
    "10.0.0.5 /about 200",
    "192.168.1.1 /admin 404",
    "172.16.0.2 /api/data 500",
    "10.0.0.5 /index.html 200"
    ]

-- Funcion principal
main :: IO ()
main = do
    let logs = map parseLog rawLogs
    let (total, errors, ips) = analyzeLogs logs
    putStrLn $ "Total Peticiones: " ++ show total
    putStrLn $ "Errores: " ++ show errors
    putStrLn $ "IPs Unicas: " ++ show ips
