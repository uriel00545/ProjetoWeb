<?php
    class VendaController extends Controller {
        function listar() {
            $model = new Venda();
            $vendas = $model->getAll();
            //var_dump($vendas);
            $this->view('listagem_venda', compact('vendas'));
        }

        function novo() {
            $dados = array();
            $dados['id'] = 0;
            $dados['usuario_id'] = 0;
            $dados['documento'] = '';
            $dados['data'] = date('Y-m-d'); 
            $dados['valor'] = 0;

            $model = new Usuario();
            $usuarios = $model->getAll();

            $this->view('formulario_venda', compact('dados', 'usuarios'));

        }


        function gravar() {
            $dados = array();
            $dados['id'] = $_POST['id'];
            $dados['documento'] = $_POST['documento'];
            $dados['data'] = $_POST['data'];
            $dados['usuario_id'] = $_POST['usuario_id'];            

            $model = new Venda();

            if ($dados['id'] == 0) {
                $dados['valor'] = 0;
                $id = $model->insert($dados);
                $this->redirect('venda/item/'.$id);

            } else {
                $model->update($dados);
                $this->redirect('venda/listar');
            }
            
            
        }


        function item($venda_id) {
            $model = new Venda();
            $venda = $model->getById($venda_id);    
            $itens_venda = $model->getItemVenda($venda_id);

            $modelUsuario = new Usuario();
            $usuario = $modelUsuario->getById( $venda['usuario_id']);
            $modelProduto = new Produto();
            $produtos = $modelProduto->getAll();
            $this->view('formulario_item_venda', compact('venda', 'usuario', 'produtos', 'itens_venda'));
        }


        function gravarItem() {
            $dados = array();
            $dados['venda_id'] = $_POST['venda_id'];
            $dados['produto_id'] = $_POST['produto_id'];
            $dados['quantidade'] = $_POST['quantidade'];

            $modelProduto = new Produto();
            $produto = $modelProduto->getById($dados['produto_id']);
            $dados['valor_unitario'] = $produto['valor_venda'];
            $dados['valor_total'] = $dados['quantidade'] * $dados['valor_unitario'];

            $modelVenda = new Venda();
            $venda = $modelVenda->getById($dados['venda_id']);
            $dadosVenda = array();
            $dadosVenda['id'] = $dados['venda_id'];
            $dadosVenda['valor'] = $venda['valor'] + $dados['valor_total'];
            $modelVenda->update($dadosVenda);

            $modelItemVenda = new Item_venda();
            $modelItemVenda->insert($dados);

            $this->redirect('venda/item/'.$dados['venda_id']);          
        }


        function excluirItem($item_id) {
            $modelItem = new Item_venda();
            $item = $modelItem->getById($item_id);

            $modelVenda = new Venda();
            $venda = $modelVenda->getById($item['venda_id']);

            $dadosVenda = array();
            $dadosVenda['id'] = $venda['id'];
            $dadosVenda['valor'] = $venda['valor'] - $item['valor_total'];
            $modelVenda->update($dadosVenda);

            $modelItem->delete($item_id);

            $this->redirect('venda/item/'.$venda['id']);          

        }


        function editar($id) {
            $model = new Venda();
            $dados = $model->getById($id);
            $modelUsuario = new Usuario();
            $usuarios = $modelUsuario->getAll();
            $this->view('formulario_venda', compact('dados', 'usuarios'));
        }

        function excluir($id) {
            $model = new Venda();
            $model->delete($id);
            $this->redirect('venda/listar');
        }
    }

    
?>