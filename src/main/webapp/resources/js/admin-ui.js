document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll("[data-row-link]").forEach(function (linha) {
        linha.addEventListener("click", function (evento) {
            if (evento.target.closest("a, button, input, select, textarea, label, form")) return;
            if (window.getSelection().toString()) return;
            const link = linha.querySelector("[data-primary-link]");
            if (link) link.click();
        });
    });
    const botoes = document.querySelectorAll("[data-bs-toggle='tab']");
    botoes.forEach(function (botao) {
        botao.addEventListener("shown.bs.tab", function () {
            const alvo = botao.getAttribute("data-bs-target");
            if (alvo) history.replaceState(null, "", alvo);
        });
    });
    const alvo = location.hash;
    botoes.forEach(function (botao) {
        if (alvo && botao.getAttribute("data-bs-target") === alvo) bootstrap.Tab.getOrCreateInstance(botao).show();
    });
});
