<h1>Listagem de Usuários</h1>
<a class="btn btn-primary" href="novo">Novo</a>    
<table class="table">
    <thead>
        <tr>
            <th scope="col">ID</th>
            <th scope="col">Nome</th>
            <th scope="col">Foto</th>
            <th scope="col">Fone</th>
            <th scope="col">E-mail</th>
            <th scope="col">Tipo</th>
            <th scope="col">Categoria</th>
            <th scope="col">Excluir</th>
            <th scope="col">Editar</th>
        </tr>
    </thead>
    <tbody>
        
        <?php
            foreach($usuarios as $usuario) {
                $caminho = APP;
                if ($usuario['foto'] != "") {
                    $imagem = "<img src='$caminho/imagens/{$usuario['foto']}' style='width: 100px; height: 100px; object-fit: cover'>";
                } else {
                    $imagem = "<img src='$caminho/imagens/anonimo.jpeg' style='width: 100px; height: 100px; object-fit: cover'>";
                }
                echo "
                    <tr>
                        <th>{$usuario['id']}</th>
                        <th>{$usuario['nome']}</th>
                        <th>$imagem</th>
                        <td>{$usuario['telefone']}</td>
                        <td>{$usuario['email']}</td>
                        <td>{$usuario['tipo']}</td>
                        <td>{$usuario['categoria_descricao']}</td>
                        <td><a class='btn btn-danger' href='excluir/{$usuario['id']}'>x</a></td>
                        <td><a class='btn btn-primary' href='editar/{$usuario['id']}'>+</a></td>
                        
                    </tr>
                ";
            }   
            
        ?>
    </tbody>
</table>