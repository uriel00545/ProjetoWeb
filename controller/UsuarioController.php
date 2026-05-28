<?php
  class UsuarioController extends Controller {
    function listar() {
       $model = new Usuario();
       $usuarios = $model->getAll(); 
       $this->view('listagem_usuario', ['usuarios' => $usuarios]);
    }

    function novo() {
        $dados = array();
        $dados['id'] = 0;
        $dados['nome']  = "";
        $dados['email'] = "";
        $dados['telefone'] = "";
        $dados['tipo'] = "Leitor";
        $dados['foto'] = "";
        $modelCategoria = new Categoria();
        $categorias = $modelCategoria->getAll();

        $this->view('formulario_usuario', compact('dados', 'categorias'));
    }

    function gravar() {
        $dados = array();

        if ($_FILES['arquivo'] && $_FILES['arquivo']['name']) {
          $arquivo = $_FILES['arquivo'];
          // foto.jpeg
          // [0] = foto
          // [1] = jpeg
          $partes = explode('.', $arquivo['name']);
          $nomeArquivo = md5(time()).'.'.$partes[1];
          move_uploaded_file($arquivo["tmp_name"], 'imagens/'.$nomeArquivo);
          if($_POST['foto'] != "") {
            unlink('imagens/'.$_POST['foto']);
          }
          $dados['foto'] = $nomeArquivo;
        }

        $dados['id'] = $_POST['id'];
        $dados['nome'] = $_POST['nome'];
        $dados['email'] = $_POST['email'];
        $dados['telefone'] = $_POST['telefone'];
        $dados['tipo'] = $_POST['tipo'];
        $dados['categoria_id'] = $_POST['categoria_id'];
        $model = new Usuario();
        if ($dados['id'] == 0) {
          $model->insert($dados);
        } else {
          $model->update($dados);
        }
        // header location funciona como redirecionador
        $this->redirect('usuario/listar');
        //header('location: listar');
      

    }

    function editar($id) {
        $model = new Usuario();
        $dados = $model->getById($id);

        $modelCategoria = new Categoria();
        $categorias = $modelCategoria->getAll();

        $this->view('formulario_usuario', compact('dados', 'categorias'));
    }

    function excluir($id) {
        $model = new Usuario();
        $usuario = $model->getById($id);
        if($usuario['foto'] != "") {
          unlink('imagens/'.$usuario['foto']);
        }
        $model->delete($id);
        $this->redirect('usuario/listar');
    }
  }
?>