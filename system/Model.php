<?php
  abstract class Model {
    protected $tabela = "";
    protected $orderBy = "";
    protected $sql = "";

    function getConnection() {
        $host = 'localhost';
        $port = '5432'; // Default PostgreSQL port
        $dbname = 'web2a';
        $user = 'postgres';
        $password = 'postgresql';
        
        try {
            // Construct the DSN (Data Source Name)
            $dsn = "pgsql:host=$host;port=$port;dbname=$dbname";
        
            // Create a new PDO instance
            $pdo = new PDO($dsn, $user, $password, [
                PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, // Set error mode to exceptions
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC // Set default fetch mode to associative array
            ]);
        
            //echo "Connected to the PostgreSQL database successfully!";
        
            // You can now use the $pdo object to perform database operations (e.g., query data)
            return $pdo;
        
        } catch (PDOException $e) {
            // Handle connection errors
            //die("Database connection failed: " . $e->getMessage());
            return null;
        }
    
    }

    function getAll() {
        $conexao = $this->getConnection();
        if ($this->sql == "")  {
            $resultado = $conexao->query("SELECT * FROM $this->tabela ORDER BY $this->orderBy", PDO::FETCH_ASSOC);        
        } else {
            $resultado = $conexao->query($this->sql, PDO::FETCH_ASSOC);        

        }
        $dados = $resultado->fetchAll();
        return $dados;
    }


    function getById($id) {
        $conexao = $this->getConnection();
        $sentenca = $conexao->prepare("SELECT * FROM $this->tabela WHERE id=:id");
        $sentenca->bindParam(':id', $id);
        $sentenca->execute();
        $dados = $sentenca->fetch();
        
        return $dados;
    
    }

    function delete($id) {
        $conexao = $this->getConnection();
        $sentenca = $conexao->prepare("DELETE FROM $this->tabela WHERE id=:id");
         $sentenca->bindParam(':id', $id);
        $sentenca->execute();        
    }

    function insert($dados) {
        // remover o id de dados
        unset($dados['id']);

        $chaves = array_keys($dados);

        $campos = implode(', ', $chaves);
        $valores = ':'. implode(', :', $chaves);

        $conexao = $this->getConnection();

        $sentenca = $conexao->prepare("INSERT INTO $this->tabela ($campos) VALUES ($valores)");

        foreach($chaves as $chave) {           
          $sentenca->bindParam(":".$chave, $dados[$chave]);
        }  

        $sentenca->execute();
        
        $id = $conexao->lastInsertId();
        return $id;
    }

    function update($dados) {
        $id = $dados['id'];

        // remover a chave id
        unset($dados['id']);
        $chaves = array_keys($dados);
        $campos = "";
        foreach($chaves as $chave) {
            // se chave for nome, nome = :nome
            if ( strlen($campos) != 0) {
                $campos = $campos .', ';
            }
            $campos = $campos . "$chave = :$chave";
        }

        $conexao = $this->getConnection();
        
        $sentenca = $conexao->prepare("UPDATE $this->tabela SET $campos WHERE id=:id");

        foreach($chaves as $chave) {
            $sentenca->bindParam(':'.$chave, $dados[$chave]);
        }
        $sentenca->bindParam(':id', $id);
        $sentenca->execute();   
    }

  }
?>