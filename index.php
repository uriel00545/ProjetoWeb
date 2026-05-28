<?php
    ini_set('display_errors', 1);
    ini_set('display_startup_errors', 1);
    error_reporting(E_ALL);
    
    define('APP', 'http://localhost/sistema');

    include "autoload.php";

    // include 'system/Model.php';
    // include 'system/Controller.php';
    // include 'controller/IndexController.php';
    // include 'controller/UsuarioController.php';
    // include 'model/Usuario.php';
    
    // usuario/listar
    if (isset($_GET['url'])) {
        $url = $_GET['url'];
    } else {
        $url = "index/index";
    }
    $parametros = explode("/", $url);
    // 0 - usuario (nome do controlador)
    // 1 - listar (acao desejada)

    $nomeControlador = ucfirst($parametros[0]).'Controller';

    $acao = $parametros[1];

    // crio o controlador (UsuarioController)
    $controller = new $nomeControlador();
    
    // usuarioController->listar();
    if (count($parametros) == 2) {
        $controller->$acao();
    } else {
        // usuarioController->editar(10)
        $id = $parametros[2];
        $controller->$acao($id);
    }
?> 