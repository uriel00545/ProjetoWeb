<?php
    class Venda extends Model {
        protected $tabela = 'venda';
        protected $orderBy = 'data, documento';
        protected $sql = 'SELECT venda.*, usuario.nome AS usuario_nome FROM venda LEFT JOIN usuario ON usuario.id = venda.usuario_id ORDER BY data, documento '; 

        function getItemVenda($id) {
            $conexao = $this->getConnection();
            $sentenca = $conexao->prepare("SELECT item_venda.*, produto.descricao AS produto_descricao FROM item_venda LEFT JOIN produto ON produto.id = item_venda.produto_id WHERE venda_id=:id");
            $sentenca->bindParam(':id', $id);
            $sentenca->execute();
            $dados = $sentenca->fetchAll();           
            return $dados;
                  
        }
    }

?>