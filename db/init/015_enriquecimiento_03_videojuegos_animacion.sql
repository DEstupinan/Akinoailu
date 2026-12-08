-- ============================================================
-- 015_enriquecimiento_03_videojuegos_animacion.sql
-- Tercera tanda: perfiles de animación y videojuegos.
--
-- Solo añade relaciones afirmativas usando atributos existentes.
-- No se modifican entidades, atributos ni el esquema; no se infieren
-- relaciones negativas. Las relaciones repetidas se ignoran.
-- ============================================================

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Animación
    -- Videojuegos
    (21, 15), -- Homer Simpson
    (30, 15), -- Homer Simpson
    (22, 15), -- Homer Simpson
    (4, 15), -- Homer Simpson
    (13, 15), -- Homer Simpson
    (3259, 15), -- Homer Simpson
    (21, 29), -- Bart Simpson
    (30, 29), -- Bart Simpson
    (22, 29), -- Bart Simpson
    (4, 29), -- Bart Simpson
    (14, 29), -- Bart Simpson
    (1171, 29), -- Bart Simpson
    (21, 30), -- Bob Esponja
    (30, 30), -- Bob Esponja
    (22, 30), -- Bob Esponja
    (21, 42), -- Shrek
    (30, 42), -- Shrek
    (23, 42), -- Shrek
    (8, 42), -- Shrek
    (13, 42), -- Shrek
    (3409, 42), -- Shrek
    (21, 44), -- Bugs Bunny
    (30, 44), -- Bugs Bunny
    (22, 44), -- Bugs Bunny
    (5, 44), -- Bugs Bunny
    (3257, 44), -- Bugs Bunny
    (21, 66), -- Elsa (Frozen)
    (30, 66), -- Elsa (Frozen)
    (23, 66), -- Elsa (Frozen)
    (4, 66), -- Elsa (Frozen)
    (13, 66), -- Elsa (Frozen)
    (36, 66), -- Elsa (Frozen)
    (21, 80), -- Pato Donald
    (30, 80), -- Pato Donald
    (23, 80), -- Pato Donald
    (5, 80), -- Pato Donald
    (3257, 80), -- Pato Donald
    (21, 94), -- Buzz Lightyear
    (30, 94), -- Buzz Lightyear
    (23, 94), -- Buzz Lightyear
    (3593, 94), -- Buzz Lightyear
    (3252, 94), -- Buzz Lightyear
    (21, 117), -- Simba (El rey león)
    (30, 117), -- Simba (El rey león)
    (23, 117), -- Simba (El rey león)
    (5, 117), -- Simba (El rey león)
    (3588, 117), -- Simba (El rey león)
    (13, 117), -- Simba (El rey león)
    (39, 117), -- Simba (El rey león)
    (21, 120), -- Woody (Toy Story)
    (30, 120), -- Woody (Toy Story)
    (23, 120), -- Woody (Toy Story)
    (3593, 120), -- Woody (Toy Story)
    (39, 120), -- Woody (Toy Story)
    (3252, 120), -- Woody (Toy Story)
    (21, 149), -- Lisa Simpson
    (30, 149), -- Lisa Simpson
    (22, 149), -- Lisa Simpson
    (4, 149), -- Lisa Simpson
    (14, 149), -- Lisa Simpson
    (1171, 149), -- Lisa Simpson
    (21, 256), -- Stitch
    (30, 256), -- Stitch
    (23, 256), -- Stitch
    (10, 256), -- Stitch
    (8, 256), -- Stitch
    (3409, 256), -- Stitch
    (3252, 256), -- Stitch
    (21, 324), -- Baymax
    (30, 324), -- Baymax
    (23, 324), -- Baymax
    (9, 324), -- Baymax
    (3252, 324), -- Baymax
    (73, 324), -- Baymax
    (21, 344), -- Judy Hopps
    (30, 344), -- Judy Hopps
    (23, 344), -- Judy Hopps
    (5, 344), -- Judy Hopps
    (3585, 344), -- Judy Hopps
    (3263, 344), -- Judy Hopps
    (21, 355), -- Nick Wilde
    (30, 355), -- Nick Wilde
    (23, 355), -- Nick Wilde
    (5, 355), -- Nick Wilde
    (3586, 355), -- Nick Wilde
    (3263, 355), -- Nick Wilde
    (21, 662), -- Aang (Avatar: La leyenda de Aang)
    (30, 662), -- Aang (Avatar: La leyenda de Aang)
    (22, 662), -- Aang (Avatar: La leyenda de Aang)
    (4, 662), -- Aang (Avatar: La leyenda de Aang)
    (14, 662), -- Aang (Avatar: La leyenda de Aang)
    (36, 662), -- Aang (Avatar: La leyenda de Aang)
    (38, 662), -- Aang (Avatar: La leyenda de Aang)
    (21, 686), -- Chimuelo (Cómo entrenar a tu dragón)
    (30, 686), -- Chimuelo (Cómo entrenar a tu dragón)
    (23, 686), -- Chimuelo (Cómo entrenar a tu dragón)
    (8, 686), -- Chimuelo (Cómo entrenar a tu dragón)
    (101, 686), -- Chimuelo (Cómo entrenar a tu dragón)
    (3409, 686), -- Chimuelo (Cómo entrenar a tu dragón)
    (21, 706), -- Hipo (Cómo entrenar a tu dragón)
    (30, 706), -- Hipo (Cómo entrenar a tu dragón)
    (23, 706), -- Hipo (Cómo entrenar a tu dragón)
    (4, 706), -- Hipo (Cómo entrenar a tu dragón)
    (14, 706), -- Hipo (Cómo entrenar a tu dragón)
    (38, 706), -- Hipo (Cómo entrenar a tu dragón)
    (21, 964), -- Rick Sanchez
    (30, 964), -- Rick Sanchez
    (22, 964), -- Rick Sanchez
    (4, 964), -- Rick Sanchez
    (13, 964), -- Rick Sanchez
    (3244, 964), -- Rick Sanchez
    (21, 1101), -- Ben Tennyson
    (30, 1101), -- Ben Tennyson
    (22, 1101), -- Ben Tennyson
    (4, 1101), -- Ben Tennyson
    (14, 1101), -- Ben Tennyson
    (36, 1101), -- Ben Tennyson
    (3404, 1101), -- Ben Tennyson
    (24, 4), -- Mario (Super Mario)
    (30, 4), -- Mario (Super Mario)
    (31, 4), -- Mario (Super Mario)
    (4, 4), -- Mario (Super Mario)
    (13, 4), -- Mario (Super Mario)
    (24, 28), -- Sonic (Sonic the Hedgehog)
    (30, 28), -- Sonic (Sonic the Hedgehog)
    (31, 28), -- Sonic (Sonic the Hedgehog)
    (5, 28), -- Sonic (Sonic the Hedgehog)
    (3215, 28), -- Sonic (Sonic the Hedgehog)
    (24, 36), -- Link (The Legend of Zelda)
    (30, 36), -- Link (The Legend of Zelda)
    (31, 36), -- Link (The Legend of Zelda)
    (4, 36), -- Link (The Legend of Zelda)
    (38, 36), -- Link (The Legend of Zelda)
    (3454, 36), -- Link (The Legend of Zelda)
    (3453, 36), -- Link (The Legend of Zelda)
    (24, 37), -- Luigi (Super Mario)
    (30, 37), -- Luigi (Super Mario)
    (31, 37), -- Luigi (Super Mario)
    (4, 37), -- Luigi (Super Mario)
    (13, 37), -- Luigi (Super Mario)
    (24, 43), -- Bowser (Super Mario)
    (30, 43), -- Bowser (Super Mario)
    (32, 43), -- Bowser (Super Mario)
    (33, 43), -- Bowser (Super Mario)
    (39, 43), -- Bowser (Super Mario)
    (3409, 43), -- Bowser (Super Mario)
    (24, 71), -- Lara Croft
    (30, 71), -- Lara Croft
    (31, 71), -- Lara Croft
    (4, 71), -- Lara Croft
    (13, 71), -- Lara Croft
    (3451, 71), -- Lara Croft
    (3452, 71), -- Lara Croft
    (24, 82), -- Princesa Peach
    (30, 82), -- Princesa Peach
    (4, 82), -- Princesa Peach
    (13, 82), -- Princesa Peach
    (39, 82), -- Princesa Peach
    (24, 96), -- Donkey Kong
    (30, 96), -- Donkey Kong
    (31, 96), -- Donkey Kong
    (5, 96), -- Donkey Kong
    (3594, 96), -- Donkey Kong
    (3409, 96), -- Donkey Kong
    (24, 109), -- Princesa Zelda
    (30, 109), -- Princesa Zelda
    (4, 109), -- Princesa Zelda
    (13, 109), -- Princesa Zelda
    (39, 109), -- Princesa Zelda
    (24, 121), -- Yoshi (Super Mario)
    (30, 121), -- Yoshi (Super Mario)
    (5, 121), -- Yoshi (Super Mario)
    (3252, 121), -- Yoshi (Super Mario)
    (24, 141), -- Geralt de Rivia
    (30, 141), -- Geralt de Rivia
    (4, 141), -- Geralt de Rivia
    (13, 141), -- Geralt de Rivia
    (38, 141), -- Geralt de Rivia
    (3454, 141), -- Geralt de Rivia
    (24, 146), -- Kratos
    (30, 146), -- Kratos
    (4, 146), -- Kratos
    (38, 146), -- Kratos
    (3454, 146), -- Kratos
    (3409, 146), -- Kratos
    (36, 146), -- Kratos
    (24, 254), -- Steve (Minecraft)
    (30, 254), -- Steve (Minecraft)
    (4, 254), -- Steve (Minecraft)
    (31, 254), -- Steve (Minecraft)
    (24, 217), -- Creeper (Minecraft)
    (30, 217), -- Creeper (Minecraft)
    (8, 217), -- Creeper (Minecraft)
    (32, 217), -- Creeper (Minecraft)
    (24, 223), -- Enderman (Minecraft)
    (30, 223), -- Enderman (Minecraft)
    (8, 223), -- Enderman (Minecraft)
    (3562, 223), -- Enderman (Minecraft)
    (24, 310), -- Sans (Undertale)
    (30, 310), -- Sans (Undertale)
    (8, 310), -- Sans (Undertale)
    (36, 310), -- Sans (Undertale)
    (3418, 310), -- Sans (Undertale)
    (3282, 310), -- Sans (Undertale)
    (24, 282), -- Freddy Fazbear
    (30, 282), -- Freddy Fazbear
    (9, 282), -- Freddy Fazbear
    (32, 282), -- Freddy Fazbear
    (24, 441), -- Kirby
    (30, 441), -- Kirby
    (36, 441), -- Kirby
    (3404, 441), -- Kirby
    (3409, 441), -- Kirby
    (24, 407), -- Crash Bandicoot
    (30, 407), -- Crash Bandicoot
    (5, 407), -- Crash Bandicoot
    (31, 407), -- Crash Bandicoot
    (24, 404), -- Cloud Strife
    (30, 404), -- Cloud Strife
    (4, 404), -- Cloud Strife
    (38, 404), -- Cloud Strife
    (3454, 404), -- Cloud Strife
    (24, 478), -- Spyro
    (30, 478), -- Spyro
    (8, 478), -- Spyro
    (101, 478), -- Spyro
    (3409, 478), -- Spyro
    (24, 506), -- Clank
    (30, 506), -- Clank
    (9, 506), -- Clank
    (3252, 506), -- Clank
    (24, 556), -- Ness
    (30, 556), -- Ness
    (4, 556), -- Ness
    (14, 556), -- Ness
    (36, 556), -- Ness
    (3418, 556), -- Ness
    (24, 522), -- Fox McCloud
    (30, 522), -- Fox McCloud
    (5, 522), -- Fox McCloud
    (3586, 522), -- Fox McCloud
    (31, 522), -- Fox McCloud
    (3260, 522) -- Fox McCloud
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

COMMIT;
