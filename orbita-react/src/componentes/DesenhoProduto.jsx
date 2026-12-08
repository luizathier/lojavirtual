
import React from "react";

const ilustracoes = {
  Lumine: "/imagens/lumine.jfif",
  Octo: "/imagens/octo.jfif",
  Willy: "/imagens/willy.jfif",
  "Coco-Jambo": "/imagens/cocojambo.jfif",
  Disco: "/imagens/disco.jfif",
  Nemo: "/imagens/nemo.jfif",
  "Yo-Chan": "/imagens/yochan.jfif",
  Mako: "/imagens/mako.jfif",
  Coral: "/imagens/coral.jfif",
  Luly: "/imagens/luly.jfif",
};

export default function DesenhoProduto({ produto, grande = false }) {
  const imagem = ilustracoes[produto?.nome];

  return (
    <div
      className={`espaco-ilustracao${grande ? " grande" : ""}`}
      aria-label={`Ilustração de ${produto?.nome || "produto"}`}
    >
      {imagem ? (
        <img src={imagem} alt={produto.nome} />
      ) : (
        <span>SUA ILUSTRAÇÃO AQUI</span>
      )}
    </div>
  );
}

