import React from "react";

export default function Cabecalho({ quantidade, aoAbrirCarrinho }) {
  return (
    <>
      <div className="faixa">UM OCEANO DE FOFURA </div>
      <header className="cabecalho">
        <a className="marca" href="/" aria-label="BLOOP início">
          <span className="simbolo">◌</span> bloop
        </a>
        <nav aria-label="Navegação principal">
          <a href="#catalogo">Conheça a coleção</a>
          <a href="#sobre">Sobre a loja</a>
          <button className="botao-carrinho" onClick={aoAbrirCarrinho}>Sacola <span>{quantidade}</span></button>
        </nav>
      </header>
    </>
  );
}
