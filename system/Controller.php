<?php
    abstract class Controller {
        function view($visao, $parametros) {
              // parametros: 
              //['usuario' => $usuario, 'clientes' => $cliente]
              extract($parametros);
              // $usuario
              // $clientes

              include "view/template.php";
        }

        function redirect($caminho) {
            header('location: '.APP.'/'.$caminho);
        }
    }
?>