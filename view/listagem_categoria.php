<h1>Listagem de Categorias</h1>
<a class="btn btn-primary" href="novo">Novo</a>    
<table class="table">
    <thead>
        <tr>
            <th scope="col">ID</th>
            <th scope="col">Descrição</th>
            <th scope="col">Excluir</th>
            <th scope="col">Editar</th>
        </tr>
    </thead>
    <tbody>
        <?php
            foreach($categorias as $categoria) {
                echo "
                    <tr>
                        <th>{$categoria['id']}</th>
                        <th>{$categoria['descricao']}</th>
                        <td><a class='btn btn-danger' href='excluir/{$categoria['id']}'>x</a></td>
                        <td><a class='btn btn-primary' href='editar/{$categoria['id']}'>+</a></td>
                        
                    </tr>
                ";
            }   
            
        ?>
    </tbody>
</table>
