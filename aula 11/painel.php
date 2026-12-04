<?php
session_start();

// se o usuario não estiver com o login correto,
// voltar para tela de login
if (!isset($_SESSION["usuario_id"])){
    header("Location: login.php");
    exit;
}
?>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Painel - Boas Festas</title>
    <link rel="stylesheet" href="style.css">
</head>
<body class="tema-natal">
    <main class="container">
        <h1>Bem-vindo, <?php echo htmlspecialchars($_SESSION["nome"] ?? "Usuário"); ?>!</h1>
        <p>Você está logado no sistema.</p>
        <form action="logout.php" method="post">
            <button>Sair</button>
        </form>
    </main>

    <section class="caixa">
        <h2>🎄 Feliz Natal!</h2>
        
        <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQJVMtJdDluLWmLGx6UDTjkSwhGe85RPrp63jDpi0NiqyoKO50mLp3nPgHE&s=10" alt="Árvore de Natal iluminada com enfeites dourados e vermelhos" class="img-natal">
        
        <p> 
            Que o próximo ano seja repleto de novas conquistas e aprendizados.
        </p>
    </section>
</body>
</html>