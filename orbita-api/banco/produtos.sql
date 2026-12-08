USE orbita_simples;

INSERT INTO categorias (id, nome) VALUES
(1, 'Cnidários'),
(2, 'Moluscos'),
(3, 'Mamíferos marinhos'),
(4, 'Répteis marinhos'),
(5, 'Peixes cartilaginosos'),
(6, 'Peixes');

INSERT INTO produtos
(id,nome,categoria_id,preco_centavos,estoque,desenho,cor,descricao) VALUES
(1,'Jelly',1,7990,12,'','#BBA9EA','Pelúcia de água-viva, macia e cheia de personalidade. Uma companhia delicada inspirada nos cnidários.'),
(2,'Octo',2,8990,8,'','#F5A5C8','Pelúcia de polvo com inspiração nos moluscos. Um abraço de oito tentáculos para a sua coleção.'),
(3,'Bubbles',3,9990,15,'','#58C5D8','Pelúcia de baleia para quem ama os gigantes gentis do oceano.'),
(4,'Shelly',4,8490,9,'','#A5E4D7','Pelúcia de tartaruga-marinha inspirada nos répteis que atravessam os oceanos.'),
(5,'Flappy',5,7490,10,'','#BBA9EA','Pelúcia de arraia com formato suave, inspirada nos peixes cartilaginosos.'),
(6,'Nemo',6,5990,20,'','#FFE18B','Pelúcia de peixe-palhaço, pequena e colorida, inspirada nos recifes de coral.'),
(7,'Mochi',3,6990,14,'','#A5E4D7','Pelúcia de foca, perfeita para deixar qualquer cantinho mais aconchegante.'),
(8,'Hammer',5,9490,5,'','#58C5D8','Pelúcia de tubarão-martelo para fãs dos animais mais curiosos do mar.'),
(9,'Sunny',6,6490,18,'','#FFE18B','Pelúcia de cavalo-marinho, um pequeno destaque para sua coleção oceânica.'),
(10,'Inky',2,8990,0,'','#F5A5C8','Pelúcia de lula inspirada nos moluscos. Item temporariamente sem estoque.');
