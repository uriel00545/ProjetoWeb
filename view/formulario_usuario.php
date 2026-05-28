<h1>Cadastro de Usuário</h1>
<form action="<?php echo APP.'/usuario/gravar'; ?>" method="POST" enctype="multipart/form-data">
    <input type="hidden" name='foto' value='<?php echo $dados['foto']; ?>'>
<?php
        $caminho = APP;
        if ($dados['foto'] != "") {
            $imagem = "<img src='$caminho/imagens/{$dados['foto']}' style='width: 200px; height: 200px; object-fit: cover'>";
        } else {
            $imagem = "<img src='$caminho/imagens/anonimo.jpeg' style='width: 200px; height: 200px; object-fit: cover'>";
        }

        echo $imagem;
?>
    

    <div class="mb-3">
        <label for="id" class="form-label">ID</label>
        <input readonly type="text" class="form-control" id="id" name="id" value="<?php echo $dados['id']; ?>">
    </div>

    <div class="mb-3">
        <label for="nome" class="form-label">Nome</label>
        <input type="text" class="form-control" id="nome" name="nome" value="<?php echo $dados['nome']; ?>">
    </div>


    
    <div class="mb-3">
        <label for="email" class="form-label">E-mail</label>
        <input type="email" class="form-control" id="email" name="email" value="<?php echo $dados['email']; ?>">
    </div>
    <div class="mb-3">
        <label for="telefone" class="form-label">Telefone</label>
        <input type="text" class="form-control" id="telefone" name="telefone" value="<?php echo $dados['telefone']; ?>">
    </div>
    <div class="mb-3">
        <label for="tipo" class="form-label">Tipo</label>
        <select class="form-select" id="tipo" name="tipo">
            <option <?php echo $dados['tipo'] == 'Leitor'? 'selected': ''; ?> value="Leitor">Leitor</option>
            <option <?php echo $dados['tipo'] == 'Publicador'? 'selected': ''; ?> value="Publicador">Publicador</option>
        </select>
    </div>

    <div class="mb-3">
        <label for="tipo" class="form-label">Categoria</label>
        <select class="form-select" id="categoria_id" name="categoria_id">
            <?php
                foreach($categorias as $categoria) {
                    $selected = $categoria['id']==$dados['categoria_id']?'selected':'';
                    echo "<option $selected value='{$categoria['id']}'>{$categoria['descricao']}</option>";        
                }
            ?>
            
        </select>


    </div>

    <div class="mb-3">
        <label for="arquivo" class="form-label">Foto</label>
        <input type="file" class="form-control" id="arquivo" name="arquivo" >
    </div>
    <button type="submit" class="btn btn-primary">Gravar</button>
</form>