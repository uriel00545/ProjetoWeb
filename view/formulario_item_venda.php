<div class='row'>
<div class="col mb-3">
        <label for="id" class="form-label">ID</label>
        <input readonly type="text" class="form-control" id="id" name="id" value="<?php echo $venda['id']; ?>">
    </div>

    <div class="col mb-3">
        <label for="documento" class="form-label">Documento</label>
        <input type="text" readonly class="form-control" id="documento" name="documento" value="<?php echo $venda['documento']; ?>">
    </div>


    
    <div class="col mb-3">
        <label for="data" class="form-label">Data</label>
        <input readonly type="date" class="form-control" id="data" name="data" value="<?php echo $venda['data']; ?>">
    </div>
    

    <div class="col mb-3">
        <label for="usuario_id" class="form-label">Usuario</label>
        <input readonly type="text" class="form-control" id="usuario" name="usuario" value="<?php echo $usuario['nome']; ?>">
    </div>

    <div class="col mb-3">
        <label for="valor_venda" class="form-label">Valor</label>
        <input readonly type="text" class="form-control" id="valor_venda" name="valor_venda" value="<?php echo $venda['valor']; ?>">
    </div>


</div>


<h1>Cadastro de Itens da Venda</h1>
<form action="<?php echo APP.'/venda/gravarItem'; ?>" method="POST">
    <input type="hidden" name="venda_id" value="<?php echo $venda['id'] ?>">
    <div class="row">
    <div class="col mb-3">
        <label for="quantidade" class="form-label">Quantidade</label>
        <input type="number" class="form-control" id="quantidade" name="quantidade" value="1">
    </div>


    
    <div class="col mb-3">
        <label for="usuario_id" class="form-label">Produto</label>
        <select class="form-select" id="produto_id" name="produto_id">
            <?php
                foreach($produtos as $produto) {
                    $selected = $produto['id']==$dados['produto_id']?'selected':'';
                    echo "<option $selected value='{$produto['id']}'>{$produto['descricao']} - {$produto['valor_venda']}</option>";        
                }
            ?>
            
        </select>


    </div>
    <div class='col'>
        <button type="submit" class="btn btn-primary">Gravar</button>

    </div>

    </div>
</form>


<h1>Itens da Venda</h1>
<table class="table">
    <thead>
        <tr>
            <th scope="col">Produto</th>
            <th scope="col">Quantidade</th>
            <th scope="col">Vr. Unit.</th>
            <th scope="col">Vr. Total</th>
            <th scope="col">Excluir</th>
       </tr>
    </thead>
    <tbody>
        <?php
            $caminho = APP;
            foreach($itens_venda as $item) {
                echo "
                    <tr>
                        <th>{$item['produto_descricao']}</th>
                        <th>{$item['quantidade']}</th>
                        <th>{$item['valor_unitario']}</th>
                        <th>{$item['valor_total']}</th>
                        <td><a class='btn btn-danger' href='$caminho/venda/excluirItem/{$item['id']}'>x</a></td>
                      
                    </tr>
                ";
            }   
            
        ?>
    </tbody>
</table>

<div>
    <a class="btn btn-primary" href="<?php echo APP.'/venda/listar'; ?>">Voltar</a>
</div>
