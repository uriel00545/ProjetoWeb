<?php
    class CategoriaController extends Controller {
        function listar() {
            $model = new Categoria();
            $categorias = $model->getAll();
            $this->view('listagem_categoria', compact('categorias'));
        }

        function novo() {
            $dados = array();
            $dados['id'] = 0;
            $dados['descricao'] = "";
            $this->view('formulario_categoria', compact('dados'));
        }

        function gravar() {
            $dados = array();
            $dados['id'] = $_POST['id'];
            $dados['descricao'] = $_POST['descricao'];
            $model = new Categoria();
            if ($dados['id'] == 0) {
                $model->insert($dados);
            } else {
                $model->update($dados);
            }
            $this->redirect('categoria/listar');
        }

        function excluir($id) {
            $model = new Categoria();
            $model->delete($id);
            $this->redirect('categoria/listar');
        }

        function editar($id) {
            $model = new Categoria();
            $dados = $model->getById($id);
            $this->view('formulario_categoria', compact('dados'));
        }
    }
?>