-- =========================================
-- BASE DE DATOS
-- =========================================
CREATE DATABASE IF NOT EXISTS proyecto_alfabeto
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE proyecto_alfabeto;

-- =========================================
-- TABLA: Alfabeto
-- =========================================
CREATE TABLE Alfabeto (
  id VARCHAR(50) NOT NULL,
  letter VARCHAR(10) NOT NULL,
  pronunciation VARCHAR(100) NOT NULL,
  type VARCHAR(50) NOT NULL,
  PRIMARY KEY (id),

  -- Índices
  INDEX idx_letter (letter),
  INDEX idx_type (type)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;

-- =========================================
-- TABLA: Ejemplos
-- =========================================
CREATE TABLE Ejemplos (
  id CHAR(36) NOT NULL,
  letter_id VARCHAR(50) NOT NULL,
  word VARCHAR(100) NOT NULL,
  image VARCHAR(255) NOT NULL,
  audio VARCHAR(255) NOT NULL,
  interpretation TEXT,
  PRIMARY KEY (id),

  -- Índices
  INDEX idx_letter_id (letter_id),
  INDEX idx_word (word),

  CONSTRAINT fk_ejemplos_alfabeto
    FOREIGN KEY (letter_id)
    REFERENCES Alfabeto(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;

-- =========================================
-- DATOS: Alfabeto
-- =========================================
INSERT INTO Alfabeto (id, letter, pronunciation, type) VALUES

-- CONSONANTES
('C-1','b','[ b ]','consonant'),
('C-2','ch','[ t͡ʃ ]','consonant'),
('C-3','d','[ d ]','consonant'),
('C-4','j','[ h ]','consonant'),
('C-5','k','[ k ]','consonant'),
('C-6','l','[ ɺ ]','consonant'),
('C-7','m','[ m ]','consonant'),
('C-8','n','[ n ]','consonant'),
('C-9','ñ','[ ɲ ]','consonant'),
('C-10','p','[ p ]','consonant'),
('C-11','r','[ ɾ ]','consonant'),
('C-12','rr','[ r ]','consonant'),
('C-13','s','[ s ]','consonant'),
('C-14','sh','[ ʃ ]','consonant'),
('C-15','t','[ t ]','consonant'),
('C-16','tk','[ tk, tc ]','consonant'),
('C-17','tch','[ tt͡ʃ ]','consonant'),
('C-18','ts','[ ts ]','consonant'),
('C-19','w','[ w ]','consonant'),
('C-20','y','[ d͡ʒ ]','consonant'),
('C-21','ˈ','[ ʔ ]','consonant'),

-- TONOS
('T-1','´','[ ̂ ]','tone'),
('T-2','`','[ ´ ]','tone'),
('T-3','ˆ','[ ̌ ]','tone'),

-- VOCALES
('V-1','a','[ a ]','vowel'),
('V-2','a̠','[ ã ]','vowel'),
('V-3','e','[ ɛ ]','vowel'),
('V-4','e̠','[ ɛ̃ ]','vowel'),
('V-5','ë','[ ɪ ]','vowel'),
('V-6','i','[ ɔ ]','vowel'),
('V-7','i̠','[ i̠ ]','vowel'),
('V-8','o','[ ɔ ]','vowel'),
('V-9','o̠','[ ɔ̃ ]','vowel'),
('V-10','ö','[ ʊ ]','vowel'),
('V-11','u','[ u ]','vowel'),
('V-12','u̠','[ ũ ]','vowel');

-- =========================================
-- DATOS: Ejemplos
-- =========================================

INSERT INTO Ejemplos (id, letter_id, word, image, audio, interpretation) VALUES
('03f4981d-bdf3-42d4-acde-ec19df9bebeb','C-13','só','uploads/imagenes/animales/so.png','uploads/audios/animales/so.wav','Camarón'),
('0a55fd25-8793-4cee-8f11-9a7f11a958f5','V-10','ö̀k','uploads/imagenes/animales/ok.png','uploads/audios/animales/ok.wav','Mono cariblanco'),
('0b8162d8-2f07-4a3b-820c-d3bda9eed62d','T-3','seˈ ulâtska','uploads/imagenes/cuerpohumano/ulatska.png','uploads/audios/cuerpohumano/dedo_de_la_mano.wav','Dedo de la mano'),
('0e6724c5-80da-4d3a-8819-9a73e69693aa','V-12','ù̠','uploads/imagenes/comida/u.png','uploads/audios/comida/u1.mp3','Olla'),
('0ead9ab6-94aa-48c0-b173-ffc4da154702','C-14','shulë̀','uploads/imagenes/animales/shule.png','uploads/audios/animales/shule.wav','Guatusa'),
('0f8f770b-1679-480a-86b4-eaaf74a7be6c','C-15','ditsö̀','uploads/imagenes/comida/ditso.png','uploads/audios/comida/ditsu.wav','Semilla'),
('117c3f95-2cbf-42aa-9d76-962804b49f58','C-9','ñà̠ko̠no̠','uploads/imagenes/animales/nnakono.png','uploads/audios/animales/nnakono.wav','Zopilote cabecirrojo'),
('149ef3ea-eaa0-42d0-b6f6-17616620cd72','C-5','dikó/dakó','uploads/imagenes/comida/dikodako.png','uploads/audios/comida/diko-dako.mp3','Pejibaye'),
('15397de2-7844-4cd1-8052-8c3b4bcab315','V-9','bakò̠m','uploads/imagenes/comida/bakom.png','uploads/audios/comida/bakom.mp3','Zapote negro'),
('173891a9-7815-438c-90a7-2015292b27f9','V-3','tabè','uploads/imagenes/comida/tabe.png','uploads/audios/comida/tabe1.mp3','Cuchillo, Machete'),
('1761ee6f-956f-487d-a45b-76b8d06f2035','V-6','wìm','uploads/imagenes/animales/wim.png','uploads/audios/animales/wim.wav','Mono congo'),
('1978243d-4b86-40f8-b43e-6d2f126764c9','C-1','sabák','uploads/imagenes/casa/sabak.png','uploads/audios/casa/sabak.wav','Tambor'),
('19f90ee4-2724-43c9-b8f9-a913c7b30040','T-2','tà̠/tò̠','uploads/imagenes/herramientas/tato.png','uploads/audios/herramientas/ta.wav','Maraca'),
('1a28551c-cded-4bd1-b3f1-0e5b535dc89e','C-2','kö̀chi','uploads/imagenes/animales/kochi.png','uploads/audios/animales/kochi.wav','Cerdo'),
('1bc732cf-99dc-432e-ae4e-3a72849690ae','V-12','seˈ ñá̠ù̠kabi','uploads/imagenes/cuerpohumano/sennaukabi.png','uploads/audios/cuerpohumano/estomago_2.wav','Estómago (órgano)'),
('1d3188c4-46dc-41c5-9e99-b194f12a6d9a','V-6','bùlali','uploads/imagenes/comida/bulali.png','uploads/audios/comida/bulali.wav','Miel de abeja'),
('2037ac1b-f177-4fe1-bfff-dcf46e7953a5','V-5','wë́m','uploads/imagenes/agricultura/wem.png','uploads/audios/agricultura/wem.wav','Hombre'),
('2037c4c2-6667-4a09-8711-d9cb1ebc6d01','C-7','seˈ mà̠wö/mò̠wö','uploads/imagenes/cuerpohumano/semawomowo.png','uploads/audios/cuerpohumano/ombligo_1.wav','Ombligo'),
('21b5a938-45c5-4447-b6e8-0de4670a26cd','V-8','oˈ','uploads/imagenes/herramientas/o.png','uploads/audios/herramientas/o.wav','Hacha'),
('2726fadc-717b-43d4-8401-5c5334919448','C-20','yulár','uploads/imagenes/comida/yular.png','uploads/audios/comida/yular_66_69.wav','Atol de maíz'),
('274b8721-1b84-413e-8709-c8df15ddbf78','V-8','saloˈ','uploads/imagenes/comida/salo.png','uploads/audios/comida/salo.wav','Cacao de monte'),
('297b0184-62f4-4954-8bd3-56b3762830a6','C-11','kàsir','uploads/imagenes/animales/kasir.png','uploads/audios/animales/kasir.wav','Saíno'),
('2c031322-282c-4275-88b2-01edbc3a9cb7','T-3','tsirûdiö̀','uploads/imagenes/comida/tsirudio.png','uploads/audios/comida/tsirudio1.mp3','Chocolate'),
('2d2bd56e-d5bd-4581-982e-35a10cfaf61d','C-4','ajkö́bite̠','uploads/imagenes/animales/ajkobite.png','uploads/audios/animales/ajkobite.wav','Ardilla jaspeada'),
('2e25a08d-d22f-4e52-ac0a-595929beb530','C-15','ta̠mà̠/to̠mò̠','uploads/imagenes/comida/tamatomo.png','uploads/audios/comida/tama-tomo.mp3','Guaba'),
('2f1cfd83-9a5c-40a6-8072-185c24a9f2ec','V-9','mò̠','uploads/imagenes/naturaleza/mo.png','uploads/audios/naturaleza/mo.mp3','Nube'),
('394bab1e-6b8b-4ef8-9f48-52af7bd58cc1','C-7','kalö́m','uploads/imagenes/comida/kalom.png','uploads/audios/comida/kalom.wav','Plátano'),
('3c358392-1fa4-40f6-8ecb-a8c1889cf69a','C-13','seˈ sulë̀wö','uploads/imagenes/cuerpohumano/sesulewo.png','uploads/audios/cuerpohumano/corazon.wav','Corazón'),
('3c99a2a0-fbeb-459e-bd98-caac2660328f','C-3','diˈ','uploads/imagenes/naturaleza/di.png','uploads/audios/comida/di1.mp3','Agua, Río'),
('3e46a94a-0a99-4826-8fdd-2322fb740d9f','V-4','seˈ é̠r/é̠n','uploads/imagenes/cuerpohumano/seeren.png','uploads/audios/cuerpohumano/higado_1.wav','Hígado'),
('408ec63e-e3c1-44b9-8e51-602289a6c1c2','C-7','dulámo̠k','uploads/imagenes/animales/dulamok.png','uploads/audios/animales/dulamok.wav','Búho crestado'),
('40a9ca60-ac1a-40e3-891b-3381884b107f','C-18','seˈ tsà̠/tsò̠','uploads/imagenes/cuerpohumano/setsatso.png','uploads/audios/cuerpohumano/pelo_1.wav','Pelo, Cabello'),
('43f77971-1c93-487e-b4ca-0984101e17d0','V-3','kaè','uploads/imagenes/animales/kae.png','uploads/audios/animales/kae.wav','Mantis religiosa'),
('4b2cf45d-a775-4179-b209-6b888d51b3dd','C-19','seˈ wö̀kir','uploads/imagenes/cuerpohumano/sewokir.png','uploads/audios/cuerpohumano/cabeza.wav','Cabeza'),
('4c80e21c-0dcf-499c-a25a-ccb3726f01fc','C-13','sawák','uploads/imagenes/comida/sawak.png','uploads/audios/comida/sawak.mp3','Chayote'),
('50860f8f-ad83-4dd2-b8a5-bc01357ad9b8','C-17','tcho̠ˈ','uploads/imagenes/comida/tcho.png','uploads/audios/comida/tcho.mp3','Guacal'),
('522c6865-2912-4a20-a13e-dceefbc020a0','C-21','bachëˈ','uploads/imagenes/animales/bache.png','uploads/audios/animales/bache.wav','Alacrán'),
('530b40e4-4e05-44da-8a70-721e4f2a63bd','C-5','kakò̠','uploads/imagenes/animales/kako.png','uploads/audios/animales/kako.wav','Tortuga baula'),
('57832c66-c279-43ff-9c71-2e7b9c948edc','C-3','dipaˈ','uploads/imagenes/comida/dipa.png','uploads/audios/comida/dipa.mp3','Chile dulce'),
('5870478e-d1b3-4964-b3b9-3f6cc4e2ba38','V-5','së̀lë','uploads/imagenes/animales/sele.png','uploads/audios/animales/seli-perezoso1.wav','Perezoso de tres dedos'),
('5a02ae64-7776-4d4d-afdb-3a7e5d450976','C-12','àrros','uploads/imagenes/comida/arros.png','uploads/audios/comida/arros1.mp3','Arroz'),
('5a3bb0df-5c92-4d7a-841e-f34d033b0493','C-20','yë̀chàwa','uploads/imagenes/animales/yechawa.png','uploads/audios/animales/yechawa.wav','Zorro cuatro ojos'),
('5ab3cf5d-9b37-4b05-aa18-2f05bb5ca574','V-1','ák','uploads/imagenes/naturaleza/ak.png','uploads/audios/naturaleza/ak.mp3','Piedra'),
('61e3936c-204b-46aa-8aa1-2995f8e240e3','C-6','ka̠lè̠m','uploads/imagenes/animales/kalem.png','uploads/audios/animales/kalem.wav','Pez barbudo'),
('6374a7c9-101e-42a5-8b14-c0b33af1437b','V-2','na̠i̠ˈ','uploads/imagenes/animales/nai.png','uploads/audios/animales/nai.wav','Danta'),
('64e50f82-ed72-4ad8-b4fe-e68c278a89d7','C-10','apì','uploads/imagenes/comida/api.png','uploads/audios/comida/api.mp3','Ayote'),
('67e72dfa-c1bf-492d-b85f-97ce223f317f','V-2','mà̠sawö','uploads/imagenes/comida/manawo.png','uploads/audios/comida/masawo.wav','Banano primitivo'),
('6a86e1f1-bfcb-46ff-a57d-5a305e8879bc','C-18','tsí','uploads/imagenes/animales/tsi.png','uploads/audios/animales/tsi.wav','Pizote'),
('799fdc7d-8f74-4658-b45b-4388033faac7','T-2','skuë̀','uploads/imagenes/animales/skue.png','uploads/audios/animales/skue.wav','Ratón'),
('79e98861-7904-4784-a58a-75942ba31e86','C-6','kulëˈ','uploads/imagenes/casa/kule.png','uploads/audios/casa/kule.wav','Batea'),
('7a6b347d-0890-4511-9260-f53e18d0a483','C-4','ja̠mo̠ˈ','uploads/imagenes/comida/jamo.png','uploads/audios/comida/jamo.wav','Aguacate'),
('7f9015b6-7edd-4ef9-a39f-c4971ce3bd4b','C-16','tkabë̀','uploads/imagenes/animales/tkabe.png','uploads/audios/animales/tkabe.wav','Serpiente'),
('80447122-92ac-46d5-b0d6-a4e372124b81','T-1','ajkö́/kö́','uploads/imagenes/casa/ajkoko.png','uploads/audios/casa/ajko.wav','Canasta'),
('80c08362-0bbf-4d72-8379-4831407c0488','C-16','tka̠ˈ','uploads/imagenes/comida/tka.png','uploads/audios/comida/tka.mp3','Guacal'),
('80fd0728-6ee5-41ac-93da-b9b1f9da42b1','C-12','dukúr rròs','uploads/imagenes/animales/dukurrros.png','uploads/audios/animales/dukurrros.wav','(pez) Guapote'),
('81e12fc7-87f6-4aa6-a814-d4c22ffd4791','C-2','seˈ kuchë́wö','uploads/imagenes/cuerpohumano/sekuchewo.png','uploads/audios/cuerpohumano/rodilla.wav','Rodilla'),
('823f44b2-623d-42e5-a279-b05b81c56709','V-5','wë̀röm','uploads/imagenes/comida/werom.png','uploads/audios/comida/werom.wav','“Teta negra” (especie de cacao de monte)'),
('83af6303-cf01-43b2-a042-783fb9f59f5b','V-3','ölö̀we','uploads/imagenes/casa/olowe.png','uploads/audios/casa/olowe.wav','Tipo de vivienda tradicional'),
('883c4a2a-d976-4512-b49f-1d2602aaa504','C-11','karòrò','uploads/imagenes/articulos/karoro.png','uploads/audios/articulos/karoro.mp3','Multicolor'),
('8a64a68b-5fd2-40ed-bac3-39a3a3e76a75','C-12','urrë̀k','uploads/imagenes/animales/urrek.png','uploads/audios/animales/urrek.wav','Tucán pico arcoíris'),
('8c20c2fc-2124-4d09-abeb-eaad0808b7ac','C-14','shka̠me̠','uploads/imagenes/herramientas/shkame.png','uploads/audios/herramientas/shkame.wav','Arco'),
('8e73f2c0-5fe1-4e08-93fc-b37fc085ceae','C-18','tsà̠wö/tsò̠wö','uploads/imagenes/comida/tsawotsowo.png','uploads/audios/comida/tsawo-tsowo1.mp3','Guanábana'),
('8ec3c230-4201-4633-bf97-b513264f43e0','C-2','cha̠mù̠li','uploads/imagenes/comida/chamuli.png','uploads/audios/comida/chamuli.wav','Banano maduro'),
('8ed68de4-d961-4a38-aeb4-423299868c79','C-8','má̠na̠wö','uploads/imagenes/comida/masawo.png','uploads/audios/comida/manawo.wav','Banano morado'),
('919b0000-de73-4937-abf8-d1bff1b51241','C-10','pulëˈ','uploads/imagenes/animales/pule.png','uploads/audios/animales/pule.wav','Hormiga zompopa'),
('9a350671-786e-49db-b655-3fb6972a0849','V-1','alabà','uploads/imagenes/comida/alaba.png','uploads/audios/comida/alaba.mp3','Camote'),
('9af89bed-7123-4c4d-9acc-cf898835700b','C-19','wàtak','uploads/imagenes/animales/watak.png','uploads/audios/animales/watak.wav','(Pez) Sábalo'),
('9b453093-d132-41d7-8613-68dd2389fc01','C-8','ka̠no̠ˈ','uploads/imagenes/animales/kano.png','uploads/audios/animales/kano.wav','Tepezcuintle'),
('9baa72ee-f7b7-4192-a7f9-7d31f8076659','V-7','seˈ tsì̠','uploads/imagenes/cuerpohumano/setsi.png','uploads/audios/cuerpohumano/espalda.wav','Espalda'),
('9c751946-917b-473b-9447-c5dc6a69e0f7','V-11','átu','uploads/imagenes/comida/atu.png','uploads/audios/comida/atu1.mp3','Frijoles'),
('9ed2fb94-510c-4c44-8203-c22f073fbd29','C-10','seˈ pë́/apë́','uploads/imagenes/cuerpohumano/sepeape.png','uploads/audios/cuerpohumano/sangre_1.wav','Sangre'),
('a0007317-cd7e-45d4-bf35-a396f453835e','C-1','bùlwak','uploads/imagenes/animales/bulwak.png','uploads/audios/animales/bulwak.wav','Aveja'),
('a31fcda4-dcf1-47f2-821a-98453cdf6f35','V-12','su̠li̠ˈ','uploads/imagenes/animales/suli.png','uploads/audios/animales/suli.wav','Venado'),
('a35244b1-8f07-4b99-a3b4-79f82b58d358','C-15','tuá','uploads/imagenes/animales/tua.png','uploads/audios/animales/tua.wav','Guadabarrancos'),
('a394df92-cfcf-4d15-a21f-f8c7ecec4100','C-16','íyi kuátkök','uploads/imagenes/agricultura/iyikuatkok.png','uploads/audios/agricultura/iyi-kuatkok.wav','Sembrar'),
('a3afc391-8bce-4ad6-b3dc-2a7cb0477d28','C-8','seˈ tke̠né̠/tche̠né̠','uploads/imagenes/cuerpohumano/setkenetchene.png','uploads/audios/cuerpohumano/costilla.wav','Costilla'),
('a51dd655-8861-4669-854e-f8644b6371db','V-8','dó','uploads/imagenes/animales/do.png','uploads/audios/animales/do.wav','Paloma morada'),
('a6265a23-2aee-4eff-8f09-f04446044fc2','C-14','àshali/áshali','uploads/imagenes/comida/ashaliashali.png','uploads/audios/comida/ashali2.wav','Naranja'),
('a761fb7b-a8cb-41b9-978d-de6428954dcf','C-20','seˈ yík','uploads/imagenes/cuerpohumano/seyik.png','uploads/audios/cuerpohumano/nariz.wav','Nariz'),
('a7aafd77-20fa-40a0-b882-68210c70ae0e','V-7', 'si̠ni̠''','uploads/imagenes/animales/sini.png','uploads/audios/animales/sini.wav','Chancho de monte'),
('a88a9ea2-340b-41f8-a5c6-d9fafb13eb4f','T-2','ikuö̀','uploads/imagenes/comida/ikuo.png','uploads/audios/comida/ikuo.mp3','Maíz'),
('a9d6ce15-7482-4257-8f2e-e015e98815c1','V-1','awaˈ','uploads/imagenes/animales/awa.png','uploads/audios/animales/awa.wav','Zorro hediondo'),
('b0869bd4-193e-4998-88b0-288ec215ef35','T-3','kuâkua','uploads/imagenes/animales/kuakua.png','uploads/audios/animales/kuakua.wav','Mariposa'),
('b416b8c0-3d2d-40f5-96e5-e3b8dff01102','C-4','seˈ ajkö̀/jkö̀','uploads/imagenes/cuerpohumano/seajkojko.png','uploads/audios/cuerpohumano/boca_1.wav','Boca'),
('b7978802-8b85-48e8-9c7e-c1325072a30b','C-9','ña̠là̠/ño̠lò̠','uploads/imagenes/casa/nalanolo.png','uploads/audios/naturaleza/nala-nolo.mp3','Camino'),
('b97c7c53-c3b8-4875-9cc6-80f0d59f9fb1','V-6','dìwö','uploads/imagenes/naturaleza/diwo.png','uploads/audios/naturaleza/diwo.mp3','Sol'),
('baa865da-12e6-4b89-9e9a-26cdbe9cf653','V-4','tsa̠nè̠','uploads/imagenes/animales/tsane.png','uploads/audios/animales/tsane.wav','Pájaro carpintero'),
('baee2296-5156-45ff-be2e-1486cce923b4','V-9','ku̠ko̠ˈ','uploads/imagenes/animales/kuko.png','uploads/audios/animales/kuko.wav','Lapa roja'),
('bf12f269-f5cb-4ffa-8b20-5f9427a122b1','V-10','kaköˈ','uploads/imagenes/comida/kako.png','uploads/audios/animales/kako.wav','Calabaza, recipiente para líquidos'),
('c361f6fc-eed9-4f8f-bd1e-3fb406e1ec85','C-17','tchabë̀','uploads/imagenes/animales/tchabe.png','uploads/audios/animales/tchabe.wav','Serpiente'),
('c3bee2d1-de8d-468c-b2d7-12586f88d437','V-10','seˈ kukuö̀','uploads/imagenes/cuerpohumano/sekukuo.png','uploads/audios/cuerpohumano/oreja_1.wav','Oreja'),
('c53639ef-ba3a-4b37-8661-25ca89d97ab2','C-21','seˈ kuliˈ','uploads/imagenes/cuerpohumano/sekuli.png','uploads/audios/cuerpohumano/cuello.wav','Cuello'),
('c58392c1-326c-4647-83ac-9ad5e6b34ad6','C-17','íyi kuátchök','uploads/imagenes/agricultura/iyikuatchok.png','uploads/audios/agricultura/iyi-kuatchok.wav','Sembrar'),
('ca57b6bb-976f-44f7-83a4-1e902ec7793d','C-1','balaˈ/blaˈ','uploads/imagenes/comida/balabla.png','uploads/audios/comida/bala_bla1.mp3','Jocote'),
('ce621ce7-cfa6-4743-ac34-475712151855','C-6','aliˈ/liˈ','uploads/imagenes/comida/alili.png','uploads/audios/comida/ali.wav','Yuca'),
('d081fb7f-b47c-4fa5-bfdd-2a58e2db2cba','V-4','páköl mu̠le̠','uploads/imagenes/comida/pakolmule.png','uploads/audios/comida/pakol-mule1.mp3','Azúcar'),
('d377e5e8-1cf2-4c90-82b1-bbb9edcc80d3','C-19','wë̀shwö','uploads/imagenes/comida/weshwo.png','uploads/audios/comida/weshwo.wav','Cacao de ardilla'),
('d477eb8b-a054-4205-89ab-1257cccca6ed','C-21','kichöˈ','uploads/imagenes/comida/kicho.png','uploads/audios/comida/kicho1.mp3','Papaya'),
('d972dd59-96a6-44e1-b698-e72c5cfceefc','C-11','tsiruˈ/tsuru','uploads/imagenes/comida/tsirutsuru.png','uploads/audios/comida/tsirutsuru.wav','Cacao'),
('de1e8ade-af2f-4dea-aef3-43c5323d0342','V-11','skuˈ','uploads/imagenes/articulos/sku.png','uploads/audios/articulos/sku.wav','Chácara, bolso de red pequeño'),
('dfbeba7a-c0ca-4898-b32b-0ff1e80cd427','V-2','seˈ ñà̠wi','uploads/imagenes/cuerpohumano/sennawi.png','uploads/audios/cuerpohumano/estomago_1.wav','Estómago (parte externa)'),
('e65409eb-dd16-4fc1-984e-b8a2fdb82119','V-11','bulùr','uploads/imagenes/animales/bulur.png','uploads/audios/animales/bulur.wav','Armadillo pelón'),
('edb5f405-e869-4f5c-8018-29a23a549485','T-1','kápi','uploads/imagenes/comida/kapi.png','uploads/audios/comida/kapi1.mp3','Café'),
('ee13636b-bee9-4ac4-af31-aa414ee1bad3','T-1','kabék','uploads/imagenes/animales/kabek.png','uploads/audios/animales/kabek.wav','Quetzal'),
('f0a3a04d-b247-4e8d-926b-96a19e301cf1','C-5','kulaˈ','uploads/imagenes/casa/kula.png','uploads/audios/casa/kula.wav','Asiento'),
('f16bc968-9c0e-43c5-9320-3f10a7b95226','C-9','seˈ kàwí̠ña̠k','uploads/imagenes/cuerpohumano/sekawinnak.png','uploads/audios/cuerpohumano/muela.wav','Muela'),
('f37e1892-0b48-4ee2-a5cd-78034c12335f','C-3','dulë́kalöm','uploads/imagenes/animales/dulekalom.png','uploads/audios/animales/dulekalem.wav','Jaguar'),
('f3e1efb7-a67f-4912-8960-342f80322f08','V-7','sí̠','uploads/imagenes/comida/si.png','uploads/audios/comida/si.wav','Palmito');
