document.addEventListener("DOMContentLoaded", function () {
    const form = document.getElementById("form-periodos");
    if (!form) return;
    const caixas = Array.from(form.querySelectorAll("input[name='periodos']"));
    const todos = document.getElementById("selecionar-todos");
    const contagem = document.getElementById("periodos-contagem");

    function atualizar() {
        const quantidade = caixas.filter(function (caixa) { return caixa.checked; }).length;
        contagem.textContent = quantidade;
        todos.checked = caixas.length > 0 && quantidade === caixas.length;
        todos.indeterminate = quantidade > 0 && quantidade < caixas.length;
        caixas.forEach(function (caixa) {
            caixa.closest("tr").classList.toggle("ui-period-selected", caixa.checked);
        });
    }

    caixas.forEach(function (caixa) { caixa.addEventListener("change", atualizar); });
    todos.addEventListener("change", function () {
        caixas.forEach(function (caixa) { caixa.checked = todos.checked; });
        atualizar();
    });
    document.getElementById("limpar-periodos").addEventListener("click", function () {
        caixas.forEach(function (caixa) { caixa.checked = false; });
        atualizar();
    });
    form.querySelectorAll("[data-period-row]").forEach(function (linha) {
        linha.addEventListener("click", function (evento) {
            if (evento.target.closest("input, label, a, button")) return;
            if (window.getSelection().toString()) return;
            const caixa = linha.querySelector("input[name='periodos']");
            caixa.checked = !caixa.checked;
            atualizar();
        });
    });
    atualizar();
});
