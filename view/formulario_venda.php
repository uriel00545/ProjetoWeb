<h1>Cadastro de Venda</h1>
<form action="<?php echo APP.'/venda/gravar'; ?>" method="POST">
    <div class="mb-3">
        <label for="id" class="form-label">ID</label>
        <input readonly type="text" class="form-control" id="id" name="id" value="<?php echo $dados['id']; ?>">
    </div>

    <div class="mb-3">
        <label for="documento" class="form-label">Documento</label>
        <input type="text" class="form-control" id="documento" name="documento" value="<?php echo $dados['documento']; ?>">
    </div>


    
    <div class="mb-3">
        <label for="data" class="form-label">Data</label>
        <input type="date" class="form-control" id="data" name="data" value="<?php echo $dados['data']; ?>">
    </div>
    

    <div class="mb-3">
        <label for="usuario_id" class="form-label">Usuario</label>
        <select class="form-select" id="usuario_id" name="usuario_id">
            <?php
                foreach($usuarios as $usuario) {
                    $selected = $usuario['id']==$dados['usuario_id']?'selected':'';
                    echo "<option $selected value='{$usuario['id']}'>{$usuario['nome']}</option>";        
                }
            ?>
            
        </select>


    </div>

    <button type="submit" class="btn btn-primary">Gravar</button>
</form>