%% ============================================================
%% CAPA DE PRESENTACIÓN
%% Única responsabilidad: traducir atributos a texto legible.
%% ============================================================

%% Los predicados de esta capa no forman parte del razonamiento.

%% texto_pregunta(+Atributo, -Texto)
texto_pregunta(Attr, Texto) :-
    ( atributo(Attr, Texto) -> true ; Texto = Attr ).

%% ------------------------------------------------------------
%% TEXTOS DE ATRIBUTOS
%% ------------------------------------------------------------
atributo(hombre,      '¿Es hombre?').
atributo(mujer,       '¿Es mujer?').
atributo(vivo,        '¿Está vivo?').
atributo(muerto,      '¿Está muerto?').
atributo(deportista,  '¿Es deportista?').
atributo(cantante,    '¿Es cantante?').
atributo(cientifico,  '¿Es científico?').
atributo(pintor,      '¿Es pintor?').
atributo(gobernante,  '¿Fue gobernante?').
atributo(musico,      '¿Es músico?').
atributo(escritor,    '¿Es escritor?').
atributo(actor,       '¿Es actor?').
atributo(famoso,      '¿Es famoso?').
atributo(futbolista,  '¿Es futbolista?').
atributo(tenista,     '¿Es tenista?').
atributo(baloncestista, '¿Es baloncestista?').
atributo(argentino,   '¿Es argentino?').
atributo(portugues,   '¿Es portugués?').
atributo(colombiano,  '¿Es colombiano?').
atributo(estadounidense, '¿Es estadounidense?').
atributo(aleman,      '¿Es alemán?').
atributo(ingles,      '¿Es inglés?').
atributo(polaco,      '¿Es polaco?').
atributo(mexicano,    '¿Es mexicano?').
atributo(espanol,     '¿Es español?').
atributo(holandes,    '¿Es holandés?').
atributo(italiano,    '¿Es italiano?').
atributo(egipcio,     '¿Es egipcio?').
atributo(frances,     '¿Es francés?').
atributo(romano,      '¿Es romano?').
atributo(indio,       '¿Es indio?').
atributo(britanico,   '¿Es británico?').
atributo(fisico,      '¿Es físico?').
atributo(quimico,     '¿Es químico?').
atributo(matematico,  '¿Es matemático?').
atributo(clasico,     '¿Es música clásica?').
atributo(pop,         '¿Es música pop?').