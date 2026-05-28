<h1>Listagem de Vendas</h1>
<a class="btn btn-primary" href="novo">Novo</a>    
<table class="table">
    <thead>
        <tr>
            <th scope="col">ID</th>
            <th scope="col">Data</th>
            <th scope="col">Documento</th>
            <th scope="col">Cliente</th>
            <th scope="col">Valor</th>
            <th scope="col">Excluir</th>
            <th scope="col">Editar</th>
        </tr>
    </thead>
    <tbody>
        <?php
            foreach($vendas as $venda) {
                echo "
                    <tr>
                        <th>{$venda['id']}</th>
                        <th>{$venda['data']}</th>
                        <th>{$venda['documento']}</th>
                        <th>{$venda['usuario_nome']}</th>
                        <th>{$venda['valor']}</th>
                        <td><a class='btn btn-danger' href='excluir/{$venda['id']}'>x</a></td>
                        <td><a class='btn btn-primary' href='editar/{$venda['id']}'>+</a></td>
                        <td><a class='btn btn-primary' href='item/{$venda['id']}'>item</a></td>
                        
                    </tr>
                ";
            }   
            
        ?>
    </tbody>
</table>
