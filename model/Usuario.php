<?php
  class Usuario extends Model {
    protected $tabela = 'usuario';
    protected $orderBy = 'nome';
    protected $sql = 'SELECT usuario.*, categoria.descricao AS categoria_descricao FROM usuario LEFT JOIN categoria ON categoria.id = usuario.categoria_id ORDER BY nome';

  }
?>