import React, { useState } from "react";
import CartaoProduto from "./CartaoProduto.jsx";
import DesenhoProduto from "./DesenhoProduto.jsx";

export default function Vitrine({ produtos, categorias = [], carregando, erro, aoRecarregar, aoAdicionar, aoDetalhar }) {
  const [busca, definirBusca] = useState("");
  const [categoria, definirCategoria] = useState("Todos");
  const visiveis = produtos.filter((produto) =>
    (categoria === "Todos" || produto.categoria === categoria) &&
    produto.nome.toLocaleLowerCase("pt-BR").includes(busca.toLocaleLowerCase("pt-BR"))
  );

  return (
    <>
      <section className="abertura">
        <div className="abertura-texto">
          <p className="sobretitulo"><span /> BICHINHOS MARINHOS</p>
          <h1>Um pedaço<br />do oceano<br /><em>com você</em></h1>
          <p>Pelúcias inspiradas na vida marinha</p>
          <a href="#catalogo" className="botao principal">Explorar a coleção <span>↗</span></a>
          <div className="nota-abertura">BLOOP <span>Produtos fictícios. Nenhuma cobrança real.</span></div>
        </div>
        <div className="abertura-visual">
          <span className="rotulo-visual">BLOOP / COLEÇÃO OCEANO</span>
          <div className="bolha bolha-um" /><div className="bolha bolha-dois" /><div className="bolha bolha-tres" />
          <div className="hero-placeholder">
         <DesenhoProduto produto={{ nome: "Lumine" }} grande />
          </div>
          <div className="destaque-produto">
            <div><strong>Encontre seu novo amigo</strong><span>De águas-vivas a tubarões-martelo!</span></div>
            <a href="#catalogo" aria-label="Ver coleção">↗</a>
          </div>
        </div>
      </section>
      <div className="beneficios">
        <p><b>01</b> Inspirado na vida marinha</p>
        <p><b>02</b> Uma coleção cheia de fofura</p>
        <p><b>03</b> Pagamento simulado</p>
      </div>
      <section id="catalogo" className="catalogo">
        <div className="titulo-catalogo">
          <div><p className="sobretitulo">ESCOLHA SEU NOVO COMPANHEIRO</p><h2>Quem vai nadar com você?</h2></div>
          <span>{visiveis.length} produtos</span>
        </div>
        <div className="ferramentas">
          <div className="categorias" aria-label="Filtrar por categoria">
            {["Todos", ...categorias.map((item) => item.nome)].map((item) => (
              <button key={item} aria-pressed={categoria === item} onClick={() => definirCategoria(item)}>{item}</button>
            ))}
          </div>
          <label className="busca"><span>Buscar</span><input value={busca} onChange={(evento) => definirBusca(evento.target.value)} placeholder="Qual animal você procura?" type="search" /></label>
        </div>
        {carregando ? <p role="status" className="estado">Preparando nosso oceano…</p> :
          erro ? <div role="alert" className="estado erro"><p>{erro}</p><button className="botao" onClick={aoRecarregar}>Tentar novamente</button></div> :
          visiveis.length ? <div className="grade-produtos">{visiveis.map((produto) => <CartaoProduto key={produto.id} produto={produto} aoAdicionar={aoAdicionar} aoDetalhar={aoDetalhar} />)}</div> :
          <p role="status" className="estado">Nenhum bichinho encontrado. Tente outro nome ou categoria.</p>}
      </section>
      <section id="sobre" className="sobre-bloop">
        <div><p className="sobretitulo">OLÁ, EXPLORADOR(A)!</p><h2>Companheiros<br /><em>Do Oceano</em></h2></div>
        <p>A BLOOP é uma loja que procura celebrar a diversidade ecológica marinha, trazendo diversas opções de bichinhos fofos inspirados em animais marinhos reais.</p>
      </section>
    </>
  );
}
