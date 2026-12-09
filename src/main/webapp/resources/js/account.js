document.addEventListener("DOMContentLoaded", function () {
    const botoes = document.querySelectorAll(".account-tabs [data-bs-toggle='tab']");
    botoes.forEach(function (botao) {
        if (location.hash && botao.getAttribute("data-bs-target") === location.hash) bootstrap.Tab.getOrCreateInstance(botao).show();
        botao.addEventListener("shown.bs.tab", function () {
            history.replaceState(null, "", botao.getAttribute("data-bs-target"));
        });
    });
});
