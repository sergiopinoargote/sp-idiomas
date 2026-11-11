INSERT INTO courses (id, title, source_language, target_language, metadata) VALUES
('course-it-es', 'Italiano para hispanohablantes', 'es', 'it', '{"language_name":"Italiano"}'::jsonb),
('course-en-es', 'Inglés para hispanohablantes', 'es', 'en', '{"language_name":"Inglés"}'::jsonb),
('course-pt-es', 'Portugués para hispanohablantes', 'es', 'pt', '{"language_name":"Portugués"}'::jsonb),
('course-es-es', 'Español para hispanohablantes', 'es', 'es', '{"language_name":"Español"}'::jsonb),
('course-fr-es', 'Francés para hispanohablantes', 'es', 'fr', '{"language_name":"Francés"}'::jsonb),
('course-de-es', 'Alemán para hispanohablantes', 'es', 'de', '{"language_name":"Alemán"}'::jsonb),
('course-zh-es', 'Mandarín para hispanohablantes', 'es', 'zh', '{"language_name":"Mandarín"}'::jsonb),
('course-ja-es', 'Japonés para hispanohablantes', 'es', 'ja', '{"language_name":"Japonés"}'::jsonb),
('course-ar-es', 'Árabe para hispanohablantes', 'es', 'ar', '{"language_name":"Árabe"}'::jsonb),
('course-hi-es', 'Hindi para hispanohablantes', 'es', 'hi', '{"language_name":"Hindi"}'::jsonb)
ON CONFLICT (id) DO NOTHING;
INSERT INTO levels (id, course_id, code, orden, metadata) VALUES
('course-it-es-a1', 'course-it-es', 'A1', 1, '{"audience":"Hispanohablantes que empiezan desde cero","estimated_minutes":195,"design":"Ocho unidades progresivas con comunicación, gramática, pronunciación, léxico y práctica","content_note":"La pronunciación debe ofrecerse con audio y repetición lenta; la escritura aproximada del español no sustituye al audio."}'::jsonb),
('course-en-es-a1', 'course-en-es', 'A1', 1, '{"audience":"Hispanohablantes que empiezan desde cero","estimated_minutes":203,"design":"Ocho unidades progresivas con comunicación, gramática, pronunciación, léxico y práctica","content_note":""}'::jsonb),
('course-pt-es-a1', 'course-pt-es', 'A1', 1, '{"audience":"Hispanohablantes que empiezan a comunicarse en portugués brasileño","estimated_minutes":174,"design":"","content_note":""}'::jsonb),
('course-es-es-a1', 'course-es-es', 'A1', 1, '{"audience":"Personas que ya conocen lo básico y quieren consolidar el español elemental como segunda lengua","estimated_minutes":174,"design":"","content_note":""}'::jsonb),
('course-fr-es-a1', 'course-fr-es', 'A1', 1, '{"audience":"Hispanohablantes que empiezan desde cero","estimated_minutes":203,"design":"","content_note":""}'::jsonb),
('course-de-es-a1', 'course-de-es', 'A1', 1, '{"audience":"Hispanohablantes que empiezan desde cero","estimated_minutes":203,"design":"","content_note":""}'::jsonb),
('course-zh-es-a1', 'course-zh-es', 'A1', 1, '{"audience":"Hispanohablantes que empiezan a estudiar chino mandarín","estimated_minutes":203,"design":"","content_note":""}'::jsonb),
('course-ja-es-a1', 'course-ja-es', 'A1', 1, '{"audience":"Hispanohablantes que empiezan a estudiar japonés","estimated_minutes":203,"design":"","content_note":""}'::jsonb),
('course-ar-es-a1', 'course-ar-es', 'A1', 1, '{"audience":"Hispanohablantes principiantes; los ejemplos enseñan árabe estándar moderno y señalan las formas de tratamiento.","estimated_minutes":232,"design":"","content_note":""}'::jsonb),
('course-hi-es-a1', 'course-hi-es', 'A1', 1, '{"audience":"Hispanohablantes principiantes; se enseña hindi estándar con devanagari, marcas de género y formas respetuosas.","estimated_minutes":232,"design":"","content_note":""}'::jsonb),
('course-en-es-a2', 'course-en-es', 'A2', 2, '{"audience":"Hispanohablantes que ya completaron los fundamentos A1","estimated_minutes":560,"design":"Siete unidades temáticas con objetivos comunicativos, vocabulario, gramática en contexto, práctica, producción y evaluación formativa","content_note":"Material original de nivel A2 alineado con objetivos comunicativos del MCER; no reproduce libros de texto."}'::jsonb),
('course-es-es-a2', 'course-es-es', 'A2', 2, '{"audience":"Hispanohablantes que ya completaron los fundamentos A1","estimated_minutes":560,"design":"Siete unidades temáticas con objetivos comunicativos, vocabulario, gramática en contexto, práctica, producción y evaluación formativa","content_note":"Material original de nivel A2 alineado con objetivos comunicativos del MCER; no reproduce libros de texto."}'::jsonb),
('course-pt-es-a2', 'course-pt-es', 'A2', 2, '{"audience":"Hispanohablantes que ya completaron los fundamentos A1","estimated_minutes":560,"design":"Siete unidades temáticas con objetivos comunicativos, vocabulario, gramática en contexto, práctica, producción y evaluación formativa","content_note":"Material original de nivel A2 alineado con objetivos comunicativos del MCER; no reproduce libros de texto."}'::jsonb),
('course-fr-es-a2', 'course-fr-es', 'A2', 2, '{"audience":"Hispanohablantes que ya completaron los fundamentos A1","estimated_minutes":560,"design":"Siete unidades temáticas con objetivos comunicativos, vocabulario, gramática en contexto, práctica, producción y evaluación formativa","content_note":"Material original de nivel A2 alineado con objetivos comunicativos del MCER; no reproduce libros de texto."}'::jsonb),
('course-de-es-a2', 'course-de-es', 'A2', 2, '{"audience":"Hispanohablantes que ya completaron los fundamentos A1","estimated_minutes":560,"design":"Siete unidades temáticas con objetivos comunicativos, vocabulario, gramática en contexto, práctica, producción y evaluación formativa","content_note":"Material original de nivel A2 alineado con objetivos comunicativos del MCER; no reproduce libros de texto."}'::jsonb),
('course-zh-es-a2', 'course-zh-es', 'A2', 2, '{"audience":"Hispanohablantes que ya completaron los fundamentos A1","estimated_minutes":560,"design":"Siete unidades temáticas con objetivos comunicativos, vocabulario, gramática en contexto, práctica, producción y evaluación formativa","content_note":"Material original de nivel A2 alineado con objetivos comunicativos del MCER; no reproduce libros de texto."}'::jsonb),
('course-ja-es-a2', 'course-ja-es', 'A2', 2, '{"audience":"Hispanohablantes que ya completaron los fundamentos A1","estimated_minutes":560,"design":"Siete unidades temáticas con objetivos comunicativos, vocabulario, gramática en contexto, práctica, producción y evaluación formativa","content_note":"Material original de nivel A2 alineado con objetivos comunicativos del MCER; no reproduce libros de texto."}'::jsonb),
('course-ar-es-a2', 'course-ar-es', 'A2', 2, '{"audience":"Hispanohablantes que ya completaron los fundamentos A1","estimated_minutes":560,"design":"Siete unidades temáticas con objetivos comunicativos, vocabulario, gramática en contexto, práctica, producción y evaluación formativa","content_note":"Material original de nivel A2 alineado con objetivos comunicativos del MCER; no reproduce libros de texto."}'::jsonb),
('course-hi-es-a2', 'course-hi-es', 'A2', 2, '{"audience":"Hispanohablantes que ya completaron los fundamentos A1","estimated_minutes":560,"design":"Siete unidades temáticas con objetivos comunicativos, vocabulario, gramática en contexto, práctica, producción y evaluación formativa","content_note":"Material original de nivel A2 alineado con objetivos comunicativos del MCER; no reproduce libros de texto."}'::jsonb),
('course-it-es-a2', 'course-it-es', 'A2', 2, '{"audience":"Hispanohablantes que ya completaron los fundamentos A1","estimated_minutes":520,"design":"Siete unidades con situaciones cotidianas, gramática en contexto, práctica guiada, producción y evaluación formativa","content_note":"Currículo original inspirado en los objetivos temáticos y gramaticales de Facile Facile A2. Los textos, ejemplos y actividades son propios."}'::jsonb),
('course-it-es-b1', 'course-it-es', 'B1', 3, '{"audience":"Hispanohablantes con bases A2 que desean desenvolverse con autonomía en situaciones conocidas","estimated_minutes":760,"design":"Siete unidades de narración, interacción, argumentación y producción autónoma con práctica y evaluación formativa","content_note":"Material original de nivel B1 alineado con objetivos comunicativos del MCER; adaptar ejemplos regionales y validar con docentes."}'::jsonb),
('course-en-es-b1', 'course-en-es', 'B1', 3, '{"audience":"Hispanohablantes con bases A2 que desean desenvolverse con autonomía en situaciones conocidas","estimated_minutes":760,"design":"Siete unidades de narración, interacción, argumentación y producción autónoma con práctica y evaluación formativa","content_note":"Material original de nivel B1 alineado con objetivos comunicativos del MCER; adaptar ejemplos regionales y validar con docentes."}'::jsonb),
('course-es-es-b1', 'course-es-es', 'B1', 3, '{"audience":"Hispanohablantes con bases A2 que desean desenvolverse con autonomía en situaciones conocidas","estimated_minutes":760,"design":"Siete unidades de narración, interacción, argumentación y producción autónoma con práctica y evaluación formativa","content_note":"Material original de nivel B1 alineado con objetivos comunicativos del MCER; adaptar ejemplos regionales y validar con docentes."}'::jsonb),
('course-pt-es-b1', 'course-pt-es', 'B1', 3, '{"audience":"Hispanohablantes con bases A2 que desean desenvolverse con autonomía en situaciones conocidas","estimated_minutes":760,"design":"Siete unidades de narración, interacción, argumentación y producción autónoma con práctica y evaluación formativa","content_note":"Material original de nivel B1 alineado con objetivos comunicativos del MCER; adaptar ejemplos regionales y validar con docentes."}'::jsonb),
('course-fr-es-b1', 'course-fr-es', 'B1', 3, '{"audience":"Hispanohablantes con bases A2 que desean desenvolverse con autonomía en situaciones conocidas","estimated_minutes":760,"design":"Siete unidades de narración, interacción, argumentación y producción autónoma con práctica y evaluación formativa","content_note":"Material original de nivel B1 alineado con objetivos comunicativos del MCER; adaptar ejemplos regionales y validar con docentes."}'::jsonb),
('course-de-es-b1', 'course-de-es', 'B1', 3, '{"audience":"Hispanohablantes con bases A2 que desean desenvolverse con autonomía en situaciones conocidas","estimated_minutes":760,"design":"Siete unidades de narración, interacción, argumentación y producción autónoma con práctica y evaluación formativa","content_note":"Material original de nivel B1 alineado con objetivos comunicativos del MCER; adaptar ejemplos regionales y validar con docentes."}'::jsonb),
('course-zh-es-b1', 'course-zh-es', 'B1', 3, '{"audience":"Hispanohablantes con bases A2 que desean desenvolverse con autonomía en situaciones conocidas","estimated_minutes":760,"design":"Siete unidades de narración, interacción, argumentación y producción autónoma con práctica y evaluación formativa","content_note":"Material original de nivel B1 alineado con objetivos comunicativos del MCER; adaptar ejemplos regionales y validar con docentes."}'::jsonb),
('course-ja-es-b1', 'course-ja-es', 'B1', 3, '{"audience":"Hispanohablantes con bases A2 que desean desenvolverse con autonomía en situaciones conocidas","estimated_minutes":760,"design":"Siete unidades de narración, interacción, argumentación y producción autónoma con práctica y evaluación formativa","content_note":"Material original de nivel B1 alineado con objetivos comunicativos del MCER; adaptar ejemplos regionales y validar con docentes."}'::jsonb),
('course-ar-es-b1', 'course-ar-es', 'B1', 3, '{"audience":"Hispanohablantes con bases A2 que desean desenvolverse con autonomía en situaciones conocidas","estimated_minutes":760,"design":"Siete unidades de narración, interacción, argumentación y producción autónoma con práctica y evaluación formativa","content_note":"Material original de nivel B1 alineado con objetivos comunicativos del MCER; adaptar ejemplos regionales y validar con docentes."}'::jsonb),
('course-hi-es-b1', 'course-hi-es', 'B1', 3, '{"audience":"Hispanohablantes con bases A2 que desean desenvolverse con autonomía en situaciones conocidas","estimated_minutes":760,"design":"Siete unidades de narración, interacción, argumentación y producción autónoma con práctica y evaluación formativa","content_note":"Material original de nivel B1 alineado con objetivos comunicativos del MCER; adaptar ejemplos regionales y validar con docentes."}'::jsonb),
('course-it-es-b2', 'course-it-es', 'B2', 4, '{"audience":"Hispanohablantes B1 que quieren interactuar con fluidez, argumentar y comprender textos complejos.","estimated_minutes":840,"design":"Siete módulos espirales sobre argumentación, trabajo, cultura, sociedad, tecnología, sostenibilidad y decisiones.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas B2; los ejemplos lingüísticos deben validarse con docentes de cada idioma."}'::jsonb),
('course-it-es-c1', 'course-it-es', 'C1', 5, '{"audience":"Hispanohablantes B2 que necesitan usar el idioma con flexibilidad en contextos académicos, sociales y profesionales.","estimated_minutes":900,"design":"Siete módulos de precisión, síntesis, registro, mediación, discurso académico y liderazgo.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C1; adaptar registro y convenciones a cada variedad lingüística."}'::jsonb),
('course-it-es-c2', 'course-it-es', 'C2', 6, '{"audience":"Hispanohablantes C1 que buscan dominio flexible, estilístico y cultural del idioma.","estimated_minutes":960,"design":"Siete módulos de interpretación, estilo, síntesis, deliberación y producción integradora.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C2; requiere validación experta de matices culturales y estilísticos."}'::jsonb),
('course-en-es-b2', 'course-en-es', 'B2', 4, '{"audience":"Hispanohablantes B1 que quieren interactuar con fluidez, argumentar y comprender textos complejos.","estimated_minutes":840,"design":"Siete módulos espirales sobre argumentación, trabajo, cultura, sociedad, tecnología, sostenibilidad y decisiones.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas B2; los ejemplos lingüísticos deben validarse con docentes de cada idioma."}'::jsonb),
('course-en-es-c1', 'course-en-es', 'C1', 5, '{"audience":"Hispanohablantes B2 que necesitan usar el idioma con flexibilidad en contextos académicos, sociales y profesionales.","estimated_minutes":900,"design":"Siete módulos de precisión, síntesis, registro, mediación, discurso académico y liderazgo.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C1; adaptar registro y convenciones a cada variedad lingüística."}'::jsonb),
('course-en-es-c2', 'course-en-es', 'C2', 6, '{"audience":"Hispanohablantes C1 que buscan dominio flexible, estilístico y cultural del idioma.","estimated_minutes":960,"design":"Siete módulos de interpretación, estilo, síntesis, deliberación y producción integradora.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C2; requiere validación experta de matices culturales y estilísticos."}'::jsonb),
('course-es-es-b2', 'course-es-es', 'B2', 4, '{"audience":"Hispanohablantes B1 que quieren interactuar con fluidez, argumentar y comprender textos complejos.","estimated_minutes":840,"design":"Siete módulos espirales sobre argumentación, trabajo, cultura, sociedad, tecnología, sostenibilidad y decisiones.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas B2; los ejemplos lingüísticos deben validarse con docentes de cada idioma."}'::jsonb),
('course-es-es-c1', 'course-es-es', 'C1', 5, '{"audience":"Hispanohablantes B2 que necesitan usar el idioma con flexibilidad en contextos académicos, sociales y profesionales.","estimated_minutes":900,"design":"Siete módulos de precisión, síntesis, registro, mediación, discurso académico y liderazgo.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C1; adaptar registro y convenciones a cada variedad lingüística."}'::jsonb),
('course-es-es-c2', 'course-es-es', 'C2', 6, '{"audience":"Hispanohablantes C1 que buscan dominio flexible, estilístico y cultural del idioma.","estimated_minutes":960,"design":"Siete módulos de interpretación, estilo, síntesis, deliberación y producción integradora.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C2; requiere validación experta de matices culturales y estilísticos."}'::jsonb),
('course-pt-es-b2', 'course-pt-es', 'B2', 4, '{"audience":"Hispanohablantes B1 que quieren interactuar con fluidez, argumentar y comprender textos complejos.","estimated_minutes":840,"design":"Siete módulos espirales sobre argumentación, trabajo, cultura, sociedad, tecnología, sostenibilidad y decisiones.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas B2; los ejemplos lingüísticos deben validarse con docentes de cada idioma."}'::jsonb),
('course-pt-es-c1', 'course-pt-es', 'C1', 5, '{"audience":"Hispanohablantes B2 que necesitan usar el idioma con flexibilidad en contextos académicos, sociales y profesionales.","estimated_minutes":900,"design":"Siete módulos de precisión, síntesis, registro, mediación, discurso académico y liderazgo.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C1; adaptar registro y convenciones a cada variedad lingüística."}'::jsonb),
('course-pt-es-c2', 'course-pt-es', 'C2', 6, '{"audience":"Hispanohablantes C1 que buscan dominio flexible, estilístico y cultural del idioma.","estimated_minutes":960,"design":"Siete módulos de interpretación, estilo, síntesis, deliberación y producción integradora.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C2; requiere validación experta de matices culturales y estilísticos."}'::jsonb),
('course-fr-es-b2', 'course-fr-es', 'B2', 4, '{"audience":"Hispanohablantes B1 que quieren interactuar con fluidez, argumentar y comprender textos complejos.","estimated_minutes":840,"design":"Siete módulos espirales sobre argumentación, trabajo, cultura, sociedad, tecnología, sostenibilidad y decisiones.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas B2; los ejemplos lingüísticos deben validarse con docentes de cada idioma."}'::jsonb),
('course-fr-es-c1', 'course-fr-es', 'C1', 5, '{"audience":"Hispanohablantes B2 que necesitan usar el idioma con flexibilidad en contextos académicos, sociales y profesionales.","estimated_minutes":900,"design":"Siete módulos de precisión, síntesis, registro, mediación, discurso académico y liderazgo.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C1; adaptar registro y convenciones a cada variedad lingüística."}'::jsonb),
('course-fr-es-c2', 'course-fr-es', 'C2', 6, '{"audience":"Hispanohablantes C1 que buscan dominio flexible, estilístico y cultural del idioma.","estimated_minutes":960,"design":"Siete módulos de interpretación, estilo, síntesis, deliberación y producción integradora.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C2; requiere validación experta de matices culturales y estilísticos."}'::jsonb),
('course-de-es-b2', 'course-de-es', 'B2', 4, '{"audience":"Hispanohablantes B1 que quieren interactuar con fluidez, argumentar y comprender textos complejos.","estimated_minutes":840,"design":"Siete módulos espirales sobre argumentación, trabajo, cultura, sociedad, tecnología, sostenibilidad y decisiones.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas B2; los ejemplos lingüísticos deben validarse con docentes de cada idioma."}'::jsonb),
('course-de-es-c1', 'course-de-es', 'C1', 5, '{"audience":"Hispanohablantes B2 que necesitan usar el idioma con flexibilidad en contextos académicos, sociales y profesionales.","estimated_minutes":900,"design":"Siete módulos de precisión, síntesis, registro, mediación, discurso académico y liderazgo.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C1; adaptar registro y convenciones a cada variedad lingüística."}'::jsonb),
('course-de-es-c2', 'course-de-es', 'C2', 6, '{"audience":"Hispanohablantes C1 que buscan dominio flexible, estilístico y cultural del idioma.","estimated_minutes":960,"design":"Siete módulos de interpretación, estilo, síntesis, deliberación y producción integradora.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C2; requiere validación experta de matices culturales y estilísticos."}'::jsonb),
('course-zh-es-b2', 'course-zh-es', 'B2', 4, '{"audience":"Hispanohablantes B1 que quieren interactuar con fluidez, argumentar y comprender textos complejos.","estimated_minutes":840,"design":"Siete módulos espirales sobre argumentación, trabajo, cultura, sociedad, tecnología, sostenibilidad y decisiones.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas B2; los ejemplos lingüísticos deben validarse con docentes de cada idioma."}'::jsonb),
('course-zh-es-c1', 'course-zh-es', 'C1', 5, '{"audience":"Hispanohablantes B2 que necesitan usar el idioma con flexibilidad en contextos académicos, sociales y profesionales.","estimated_minutes":900,"design":"Siete módulos de precisión, síntesis, registro, mediación, discurso académico y liderazgo.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C1; adaptar registro y convenciones a cada variedad lingüística."}'::jsonb),
('course-zh-es-c2', 'course-zh-es', 'C2', 6, '{"audience":"Hispanohablantes C1 que buscan dominio flexible, estilístico y cultural del idioma.","estimated_minutes":960,"design":"Siete módulos de interpretación, estilo, síntesis, deliberación y producción integradora.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C2; requiere validación experta de matices culturales y estilísticos."}'::jsonb),
('course-ja-es-b2', 'course-ja-es', 'B2', 4, '{"audience":"Hispanohablantes B1 que quieren interactuar con fluidez, argumentar y comprender textos complejos.","estimated_minutes":840,"design":"Siete módulos espirales sobre argumentación, trabajo, cultura, sociedad, tecnología, sostenibilidad y decisiones.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas B2; los ejemplos lingüísticos deben validarse con docentes de cada idioma."}'::jsonb),
('course-ja-es-c1', 'course-ja-es', 'C1', 5, '{"audience":"Hispanohablantes B2 que necesitan usar el idioma con flexibilidad en contextos académicos, sociales y profesionales.","estimated_minutes":900,"design":"Siete módulos de precisión, síntesis, registro, mediación, discurso académico y liderazgo.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C1; adaptar registro y convenciones a cada variedad lingüística."}'::jsonb),
('course-ja-es-c2', 'course-ja-es', 'C2', 6, '{"audience":"Hispanohablantes C1 que buscan dominio flexible, estilístico y cultural del idioma.","estimated_minutes":960,"design":"Siete módulos de interpretación, estilo, síntesis, deliberación y producción integradora.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C2; requiere validación experta de matices culturales y estilísticos."}'::jsonb),
('course-ar-es-b2', 'course-ar-es', 'B2', 4, '{"audience":"Hispanohablantes B1 que quieren interactuar con fluidez, argumentar y comprender textos complejos.","estimated_minutes":840,"design":"Siete módulos espirales sobre argumentación, trabajo, cultura, sociedad, tecnología, sostenibilidad y decisiones.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas B2; los ejemplos lingüísticos deben validarse con docentes de cada idioma."}'::jsonb),
('course-ar-es-c1', 'course-ar-es', 'C1', 5, '{"audience":"Hispanohablantes B2 que necesitan usar el idioma con flexibilidad en contextos académicos, sociales y profesionales.","estimated_minutes":900,"design":"Siete módulos de precisión, síntesis, registro, mediación, discurso académico y liderazgo.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C1; adaptar registro y convenciones a cada variedad lingüística."}'::jsonb),
('course-ar-es-c2', 'course-ar-es', 'C2', 6, '{"audience":"Hispanohablantes C1 que buscan dominio flexible, estilístico y cultural del idioma.","estimated_minutes":960,"design":"Siete módulos de interpretación, estilo, síntesis, deliberación y producción integradora.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C2; requiere validación experta de matices culturales y estilísticos."}'::jsonb),
('course-hi-es-b2', 'course-hi-es', 'B2', 4, '{"audience":"Hispanohablantes B1 que quieren interactuar con fluidez, argumentar y comprender textos complejos.","estimated_minutes":840,"design":"Siete módulos espirales sobre argumentación, trabajo, cultura, sociedad, tecnología, sostenibilidad y decisiones.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas B2; los ejemplos lingüísticos deben validarse con docentes de cada idioma."}'::jsonb),
('course-hi-es-c1', 'course-hi-es', 'C1', 5, '{"audience":"Hispanohablantes B2 que necesitan usar el idioma con flexibilidad en contextos académicos, sociales y profesionales.","estimated_minutes":900,"design":"Siete módulos de precisión, síntesis, registro, mediación, discurso académico y liderazgo.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C1; adaptar registro y convenciones a cada variedad lingüística."}'::jsonb),
('course-hi-es-c2', 'course-hi-es', 'C2', 6, '{"audience":"Hispanohablantes C1 que buscan dominio flexible, estilístico y cultural del idioma.","estimated_minutes":960,"design":"Siete módulos de interpretación, estilo, síntesis, deliberación y producción integradora.","content_note":"Material original de práctica avanzada orientado a funciones comunicativas C2; requiere validación experta de matices culturales y estilísticos."}'::jsonb)
ON CONFLICT (id) DO NOTHING;
INSERT INTO units (id, level_id, titulo, orden, can_do, metadata) VALUES
('course-it-es-a1-saludos', 'course-it-es-a1', 'Saludos y presentaciones', 1, 'Saludar, presentarte, deletrear tu nombre y manejar intercambios breves.', '{"grammar":"pronombres singulares; essere y chiamarsi","sounds":"alfabeto y sonido C","vocabulary":"saludos, días de la semana y números del 1 al 10","activity":"reto de nombres y números"}'::jsonb),
('course-it-es-a1-datos', 'course-it-es-a1', '¿Cómo estás? Presentaciones y vida diaria', 2, 'Hablar de cómo te sientes, tu origen, la hora y fechas sencillas.', '{"grammar":"pronombres plurales; essere, avere, chiamarsi y stare","sounds":"sonidos G, gli y gn","vocabulary":"números hasta 999, meses, estaciones y colores","activity":"calendario y reloj"}'::jsonb),
('course-it-es-a1-familia', 'course-it-es-a1', 'La familia y los lugares', 3, 'Presentar a tu familia, decir de dónde eres y dónde vives.', '{"grammar":"presente de los verbos en -are; andare y venire","sounds":"sonido SC","vocabulary":"familia, domicilio y datos de identidad","activity":"árbol familiar"}'::jsonb),
('course-it-es-a1-lavoro', 'course-it-es-a1', '¿A qué te dedicas?', 4, 'Hablar de oficios, estudios, tareas, horarios y preferencias.', '{"grammar":"fare; c''è/ci sono; verbos en -are, -ere e -ire; piacere","sounds":"sonido QU","vocabulary":"profesiones, lugares de trabajo y estudio","activity":"mímica de profesiones"}'::jsonb),
('course-it-es-a1-casa', 'course-it-es-a1', 'La casa y dónde están las cosas', 5, 'Describir una vivienda, ubicar objetos y expresar necesidades.', '{"grammar":"dovere, potere, volere; verbos en -isc; artículos indeterminados","sounds":"acento de las palabras","vocabulary":"habitaciones, muebles y anuncios de vivienda","activity":"adivina el objeto"}'::jsonb),
('course-it-es-a1-transporte', 'course-it-es-a1', 'Desplazamientos y transporte', 6, 'Moverte en autobús o tren, preguntar por un billete y describir una rutina.', '{"grammar":"verbos reflexivos; sapere, rimanere, uscire y bere; stare + gerundio","sounds":"consonantes dobles","vocabulary":"estación, billetes y medios de transporte","activity":"crucigrama de viajes"}'::jsonb),
('course-it-es-a1-compras', 'course-it-es-a1', 'Compras, comida y ropa', 7, 'Comprar alimentos o ropa, pedir en un bar y seguir una receta sencilla.', '{"grammar":"adjetivos calificativos y demostrativos","sounds":"ritmo y acentuación en frases cotidianas","vocabulary":"alimentos, medidas, prendas y tienda","activity":"menú y receta"}'::jsonb),
('course-it-es-a1-storia', 'course-it-es-a1', 'Historias, pasado y cultura italiana', 8, 'Contar hechos pasados sencillos y hablar de personas y lugares.', '{"grammar":"passato prossimo, participios irregulares y posesivos","sounds":"entonación y fluidez en una narración breve","vocabulary":"familia, regiones, ciudades y escuela","activity":"relato encadenado"}'::jsonb),
('course-en-es-a1-en-greetings', 'course-en-es-a1', 'Saludos y presentaciones', 1, 'Saludar, presentarte, deletrear tu nombre y manejar intercambios breves.', '{"grammar":"pronombres personales y verbo be","sounds":"alfabeto y sonidos frecuentes","vocabulary":"saludos, cortesía y números del 1 al 10","activity":"reto de nombres y números"}'::jsonb),
('course-en-es-a1-en-details', 'course-en-es-a1', 'Datos personales y vida diaria', 2, 'Hablar de tu origen, dirección, estado de ánimo, horarios y fechas.', '{"grammar":"preguntas con be, posesivos y preposiciones de tiempo","sounds":"entonación de preguntas","vocabulary":"números, meses, direcciones y formularios","activity":"calendario y reloj"}'::jsonb),
('course-en-es-a1-en-family', 'course-en-es-a1', 'La familia y los lugares', 3, 'Presentar a tu familia y decir de dónde eres y dónde vives.', '{"grammar":"have/has, posesivos y presente simple","sounds":"terminaciones frecuentes","vocabulary":"familia, países y domicilio","activity":"árbol familiar"}'::jsonb),
('course-en-es-a1-en-work', 'course-en-es-a1', '¿A qué te dedicas?', 4, 'Hablar de profesiones, estudios, tareas, horarios y preferencias.', '{"grammar":"presente simple, imperativos, can y like + -ing","sounds":"ritmo y acento de frase","vocabulary":"profesiones, lugares de trabajo y estudio","activity":"mímica de profesiones"}'::jsonb),
('course-en-es-a1-en-home', 'course-en-es-a1', 'La casa y dónde están las cosas', 5, 'Describir una vivienda, ubicar objetos y expresar necesidades.', '{"grammar":"there is/are, artículos, preposiciones y want to","sounds":"acento de las palabras","vocabulary":"habitaciones, muebles y vivienda","activity":"adivina el objeto"}'::jsonb),
('course-en-es-a1-en-travel', 'course-en-es-a1', 'Desplazamientos y transporte', 6, 'Moverte en autobús o tren, preguntar por un billete y describir una rutina.', '{"grammar":"presente simple y continuo; can/could","sounds":"consonantes finales","vocabulary":"estación, billetes y medios de transporte","activity":"crucigrama de viajes"}'::jsonb),
('course-en-es-a1-en-shopping', 'course-en-es-a1', 'Compras, comida y ropa', 7, 'Comprar alimentos o ropa, pedir en un bar y hablar de cantidades.', '{"grammar":"some/any, contables e incontables, this/these","sounds":"ritmo en frases cotidianas","vocabulary":"alimentos, medidas, prendas y tienda","activity":"menú y receta"}'::jsonb),
('course-en-es-a1-en-stories', 'course-en-es-a1', 'Historias, pasado y cultura', 8, 'Contar hechos pasados sencillos y hablar de personas y lugares.', '{"grammar":"was/were, pasado simple y posesivos","sounds":"entonación y fluidez narrativa","vocabulary":"familia, ciudades y escuela","activity":"relato encadenado"}'::jsonb),
('course-pt-es-a1-pt-chegadas', 'course-pt-es-a1', 'Saludos y primeros encuentros', 1, 'Saludar, despedirte, presentarte y pedir que repitan algo.', '{"grammar":"pronombres, ser y formas de cortesía","sounds":"vocales nasales y ritmo brasileño","vocabulary":"saludos, nombres y cortesía","activity":"rueda de presentaciones"}'::jsonb),
('course-pt-es-a1-pt-identidade', 'course-pt-es-a1', 'Datos personales y tiempo', 2, 'Dar tu origen y contacto, decir la edad y entender fechas sencillas.', '{"grammar":"ser, ter, preguntas y contracciones","sounds":"vocales abiertas y cerradas","vocabulary":"países, números, días y meses","activity":"ficha de datos"}'::jsonb),
('course-pt-es-a1-pt-familia', 'course-pt-es-a1', 'Familia y descripción', 3, 'Presentar a personas cercanas y describirlas con frases simples.', '{"grammar":"artículos, género, plural y posesivos","sounds":"nasales ão, em y ãe","vocabulary":"familia y adjetivos básicos","activity":"álbum familiar"}'::jsonb),
('course-pt-es-a1-pt-rotina', 'course-pt-es-a1', 'Estudio, trabajo y rutina', 4, 'Hablar de ocupación, horarios, actividades y gustos.', '{"grammar":"presente regular e irregular, negación y gostar de","sounds":"nh, lh y r","vocabulary":"profesiones, estudio y rutinas","activity":"agenda del día"}'::jsonb),
('course-pt-es-a1-pt-casa', 'course-pt-es-a1', 'La casa y los objetos', 5, 'Nombrar espacios y ubicar objetos en una vivienda.', '{"grammar":"estar, ter, hay/está y preposiciones de lugar","sounds":"s final y contracciones","vocabulary":"habitaciones, muebles y objetos","activity":"búsqueda en casa"}'::jsonb),
('course-pt-es-a1-pt-cidade', 'course-pt-es-a1', 'La ciudad y los desplazamientos', 6, 'Preguntar por lugares, indicar cómo llegar y usar transporte.', '{"grammar":"ir, poder, imperativo frecuente y a + artículo","sounds":"d y t antes de i","vocabulary":"lugares, transporte y direcciones","activity":"mapa del barrio"}'::jsonb),
('course-pt-es-a1-pt-comida', 'course-pt-es-a1', 'Comida, compras y pedidos', 7, 'Pedir comida, preguntar precios y expresar cantidades sencillas.', '{"grammar":"artículos, este/esse, querer y cuantificadores","sounds":"nasalización y entonación de petición","vocabulary":"alimentos, bebidas y dinero","activity":"menú de cafetería"}'::jsonb),
('course-pt-es-a1-pt-planos', 'course-pt-es-a1', 'Tiempo libre, salud y planes', 8, 'Hablar de actividades recientes, preferencias y planes inmediatos.', '{"grammar":"pretérito perfecto simple frecuente, ir + infinitivo y dever","sounds":"contraste entre vocales y habla enlazada","vocabulary":"ocio, clima y bienestar","activity":"plan de fin de semana"}'::jsonb),
('course-es-es-a1-es-encuentros', 'course-es-es-a1', 'Saludos y presentaciones', 1, 'Saludar, presentarte, deletrear tu nombre y resolver intercambios breves.', '{"grammar":"ser, llamarse, pronombres y cortesía","sounds":"vocales claras, jota y ritmo","vocabulary":"saludos, nombres y expresiones de clase","activity":"rueda de presentaciones"}'::jsonb),
('course-es-es-a1-es-datos', 'course-es-es-a1', 'Datos personales y tiempo', 2, 'Compartir datos básicos, indicar origen, edad, horarios y fechas.', '{"grammar":"ser/estar/tener, preguntas y género","sounds":"entonación interrogativa y acento","vocabulary":"países, números, días y meses","activity":"ficha de datos"}'::jsonb),
('course-es-es-a1-es-familia', 'course-es-es-a1', 'Familia y descripción', 3, 'Presentar a personas cercanas y describirlas con frases sencillas.', '{"grammar":"artículos, plural, adjetivos y posesivos","sounds":"r y rr; sílabas tónicas","vocabulary":"familia y rasgos personales","activity":"álbum familiar"}'::jsonb),
('course-es-es-a1-es-rutina', 'course-es-es-a1', 'Estudio, trabajo y rutina', 4, 'Hablar de ocupación, horarios, actividades y preferencias.', '{"grammar":"presente, verbos irregulares y gustar","sounds":"consonantes finales y ritmo","vocabulary":"profesiones, estudio y hábitos","activity":"agenda del día"}'::jsonb),
('course-es-es-a1-es-casa', 'course-es-es-a1', 'La casa y los objetos', 5, 'Nombrar espacios y ubicar objetos en una vivienda.', '{"grammar":"hay/estar, posesivos y preposiciones de lugar","sounds":"b/v y enlace entre palabras","vocabulary":"habitaciones, muebles y objetos","activity":"búsqueda en casa"}'::jsonb),
('course-es-es-a1-es-ciudad', 'course-es-es-a1', 'La ciudad y los desplazamientos', 6, 'Preguntar por lugares, entender indicaciones y hablar de transporte.', '{"grammar":"ir, poder, imperativo y contracciones","sounds":"distinción z/c y s según la zona","vocabulary":"lugares, transporte y direcciones","activity":"mapa del barrio"}'::jsonb),
('course-es-es-a1-es-comida', 'course-es-es-a1', 'Comida, compras y pedidos', 7, 'Pedir en un bar, preguntar precios y expresar cantidades sencillas.', '{"grammar":"artículos, querer, demostrativos y cantidades","sounds":"entonación de petición","vocabulary":"alimentos, bebidas y dinero","activity":"menú de cafetería"}'::jsonb),
('course-es-es-a1-es-planes', 'course-es-es-a1', 'Tiempo libre, salud y planes', 8, 'Contar algo reciente, expresar preferencias y proponer planes.', '{"grammar":"pretérito frecuente, ir a + infinitivo y tener que","sounds":"acento de palabra y habla enlazada","vocabulary":"ocio, clima y bienestar","activity":"plan de fin de semana"}'::jsonb),
('course-fr-es-a1-fr-saludos', 'course-fr-es-a1', 'Saludos y presentaciones', 1, 'Saludar, presentarte, decir de dónde eres y manejar intercambios breves.', '{"grammar":"Pronombres sujeto, être, artículos y cortesía","sounds":"Alfabeto, vocales nasales y enlaces frecuentes","vocabulary":"Saludos, identidad, países y expresiones de cortesía","activity":"Reto de saludos y nombres"}'::jsonb),
('course-fr-es-a1-fr-datos', 'course-fr-es-a1', 'Datos personales y vida diaria', 2, 'Dar datos básicos, hablar de edad y horarios, y preguntar información sencilla.', '{"grammar":"Preguntas, avoir, números y expresiones de tiempo","sounds":"Números, acento de frase y consonantes finales","vocabulary":"Edad, teléfono, fechas, días y hora","activity":"Calendario y reloj"}'::jsonb),
('course-fr-es-a1-fr-familia', 'course-fr-es-a1', 'La familia y la rutina', 3, 'Presentar a tu familia, describir personas y hablar de actividades cotidianas.', '{"grammar":"Artículos y género, posesivos y presente de verbos regulares","sounds":"Vocales finales y consonantes que no se pronuncian","vocabulary":"Familia, descripciones y actividades diarias","activity":"Árbol familiar"}'::jsonb),
('course-fr-es-a1-fr-etudes', 'course-fr-es-a1', 'Estudios, trabajo y preferencias', 4, 'Decir a qué te dedicas, hablar de horarios y expresar gustos y capacidades.', '{"grammar":"C''est / il est, negación, preguntas y verbos modales","sounds":"Ritmo, vocales nasales y entonación","vocabulary":"Profesiones, estudios, tareas y preferencias","activity":"Adivina la profesión"}'::jsonb),
('course-fr-es-a1-fr-maison', 'course-fr-es-a1', 'La casa y la ciudad', 5, 'Describir dónde vives, ubicar lugares y hablar de objetos cotidianos.', '{"grammar":"Il y a, preposiciones de lugar y concordancia de adjetivos","sounds":"Enlaces, vocales nasales y terminaciones silenciosas","vocabulary":"Casa, muebles, barrio y lugares de la ciudad","activity":"Plano del barrio"}'::jsonb),
('course-fr-es-a1-fr-repas', 'course-fr-es-a1', 'Comida y cafetería', 6, 'Pedir una bebida o comida, expresar preferencias y hablar de cantidades simples.', '{"grammar":"Artículos partitivos, aimer y expresiones de cantidad","sounds":"Vocales nasales en alimentos y ritmo en pedidos","vocabulary":"Comida, bebidas, pedidos y cantidades","activity":"Menú de cafetería"}'::jsonb),
('course-fr-es-a1-fr-achats', 'course-fr-es-a1', 'Compras y desplazamientos', 7, 'Preguntar precios, comprar algo, pedir indicaciones y hablar de desplazamientos.', '{"grammar":"Demostrativos, aller, artículos y preguntas de cortesía","sounds":"Enlaces en los números y vocales nasales","vocabulary":"Precios, ropa, transporte y direcciones","activity":"Mercado y mapa"}'::jsonb),
('course-fr-es-a1-fr-loisirs', 'course-fr-es-a1', 'Tiempo libre, clima y planes', 8, 'Hablar del tiempo, contar una actividad reciente y proponer un plan sencillo.', '{"grammar":"Expresiones impersonales, passé composé y futur proche","sounds":"Entonación narrativa, sonidos nasales y ritmo","vocabulary":"Clima, ocio, días y planes","activity":"Plan para el fin de semana"}'::jsonb),
('course-de-es-a1-de-saludos', 'course-de-es-a1', 'Saludos y presentaciones', 1, 'Saludar, presentarte, decir tu nombre y manejar intercambios breves.', '{"grammar":"Pronombres sujeto, sein, heißen y trato formal e informal","sounds":"Alfabeto, vocales largas y cortas, ich-Laut y ach-Laut","vocabulary":"Saludos, identidad, cortesía y países","activity":"Reto de saludos y nombres"}'::jsonb),
('course-de-es-a1-de-datos', 'course-de-es-a1', 'Datos personales y vida diaria', 2, 'Dar datos personales, decir la edad y el teléfono, y hablar de días y horarios.', '{"grammar":"Preguntas W, haben, números y expresiones de tiempo","sounds":"Números, acento de palabra y consonantes finales","vocabulary":"Edad, teléfono, dirección, días y hora","activity":"Calendario y reloj"}'::jsonb),
('course-de-es-a1-de-familia', 'course-de-es-a1', 'La familia y la rutina', 3, 'Presentar a tu familia, describir personas y hablar de actividades cotidianas.', '{"grammar":"Género y artículos, posesivos, presente y negación","sounds":"Vocales finales, diéresis y consonantes finales","vocabulary":"Familia, descripciones y rutina","activity":"Árbol familiar"}'::jsonb),
('course-de-es-a1-de-estudios', 'course-de-es-a1', 'Estudios, trabajo y preferencias', 4, 'Hablar de profesiones, idiomas, horarios y capacidades.', '{"grammar":"Profesiones, orden verbal, können y preguntas cerradas","sounds":"Acento de frase, ch y vocales con diéresis","vocabulary":"Profesiones, escuela, idiomas y actividades","activity":"Adivina la profesión"}'::jsonb),
('course-de-es-a1-de-casa', 'course-de-es-a1', 'La casa y la ciudad', 5, 'Describir una vivienda, ubicar objetos y preguntar por lugares del barrio.', '{"grammar":"Es gibt con acusativo, preposiciones de lugar y pronombres demostrativos","sounds":"Consonantes compuestas, ch y vocales largas","vocabulary":"Habitaciones, muebles y lugares de la ciudad","activity":"Plano del barrio"}'::jsonb),
('course-de-es-a1-de-comida', 'course-de-es-a1', 'Comida y cafetería', 6, 'Nombrar alimentos, pedir en un café y expresar gustos y cantidades sencillas.', '{"grammar":"Acusativo, möchten y nombres de medidas","sounds":"Vocales largas y cortas, ü y ö","vocabulary":"Alimentos, bebidas, pedidos y cantidades","activity":"Menú de cafetería"}'::jsonb),
('course-de-es-a1-de-compras', 'course-de-es-a1', 'Compras y desplazamientos', 7, 'Preguntar precios, comprar ropa o billetes y pedir indicaciones sencillas.', '{"grammar":"Dieser, acusativo, verbos separables y movimiento frente a ubicación","sounds":"Números, consonantes y acento de compuestos","vocabulary":"Precios, ropa, transporte y direcciones","activity":"Mercado y mapa"}'::jsonb),
('course-de-es-a1-de-freizeit', 'course-de-es-a1', 'Tiempo libre, clima y planes', 8, 'Hablar del clima, contar actividades pasadas y proponer planes sencillos.', '{"grammar":"Expresiones del clima, Perfekt y verbos modales","sounds":"Entonación narrativa, consonantes y acento verbal","vocabulary":"Clima, ocio, días y actividades","activity":"Plan para el fin de semana"}'::jsonb),
('course-zh-es-a1-zh-greetings', 'course-zh-es-a1', 'Saludos y presentaciones', 1, 'Saludar, despedirte, decir tu nombre y tener un primer intercambio.', '{"grammar":"pronombres, 是, 吗 y saludos sin verbo","sounds":"tonos, iniciales y saludo 你好 (nǐ hǎo)","vocabulary":"saludos, cortesía y nombres","activity":"encuentra a tu compañero"}'::jsonb),
('course-zh-es-a1-zh-details', 'course-zh-es-a1', 'Datos personales y números', 2, 'Preguntar por nombre, nacionalidad, edad, teléfono y fecha.', '{"grammar":"preguntas con 什么 y 几, números, 个 y 的","sounds":"números tonales y sílabas claras","vocabulary":"países, idiomas, números y calendario","activity":"bingo de números"}'::jsonb),
('course-zh-es-a1-zh-family', 'course-zh-es-a1', 'Familia y vida diaria', 3, 'Presentar a tu familia, decir qué tienes y hablar de rutinas sencillas.', '{"grammar":"有/没有, 的, 都 y presente con verbos frecuentes","sounds":"ritmo de frases y tonos en palabras bisílabas","vocabulary":"familia, casa y actividades cotidianas","activity":"árbol familiar"}'::jsonb),
('course-zh-es-a1-zh-work', 'course-zh-es-a1', 'Estudio, trabajo y gustos', 4, 'Hablar de ocupación, habilidades, horarios y preferencias.', '{"grammar":"在, 会/能/可以, 喜欢 y 想","sounds":"entonación de preguntas y pausas","vocabulary":"estudios, profesiones, horarios y aficiones","activity":"entrevista por parejas"}'::jsonb),
('course-zh-es-a1-zh-home', 'course-zh-es-a1', 'Mi casa y dónde están las cosas', 5, 'Nombrar habitaciones y ubicar objetos con frases sencillas.', '{"grammar":"在 para ubicación, 这/那, measure words y 有","sounds":"pronunciación de números y clasificadores","vocabulary":"habitaciones, muebles y objetos","activity":"¿dónde está?"}'::jsonb),
('course-zh-es-a1-zh-travel', 'course-zh-es-a1', 'Moverse por la ciudad', 6, 'Preguntar dónde queda un lugar, pedir indicaciones y usar transporte.', '{"grammar":"preguntas con 哪儿, 往, 从 y 能/可以","sounds":"entonación ascendente en preguntas","vocabulary":"lugares, direcciones y transporte","activity":"mapa de la ciudad"}'::jsonb),
('course-zh-es-a1-zh-shopping', 'course-zh-es-a1', 'Comida, compras y restaurante', 7, 'Pedir comida, preguntar precios y comprar cantidades sencillas.', '{"grammar":"cuánto 多少, clasificadores, 想要 y 不要","sounds":"tonos en cantidades y expresiones corteses","vocabulary":"comida, bebidas, precios y cantidades","activity":"mercado de clase"}'::jsonb),
('course-zh-es-a1-zh-stories', 'course-zh-es-a1', 'Planes, tiempo y experiencias', 8, 'Hablar de planes inmediatos, el tiempo, una salida y algo que hiciste.', '{"grammar":"了 para acciones terminadas, 过 introductorio y conectores","sounds":"entonación narrativa y pausas","vocabulary":"tiempo, ocio, lugares y expresiones temporales","activity":"plan de fin de semana"}'::jsonb),
('course-ja-es-a1-ja-greetings', 'course-ja-es-a1', 'Saludos y presentaciones', 1, 'Saludar, presentarte, decir de dónde eres y tener un primer intercambio.', '{"grammar":"です, は, か y despedidas","sounds":"vocales, ritmo silábico y saludos","vocabulary":"saludos, cortesía y nombres","activity":"parejas de presentación"}'::jsonb),
('course-ja-es-a1-ja-details', 'course-ja-es-a1', 'Datos personales y números', 2, 'Preguntar por nombre, país, edad, teléfono y fecha.', '{"grammar":"preguntas con 何/どこ, números y の","sounds":"números y vocales largas","vocabulary":"países, idiomas, números y calendario","activity":"bingo de números"}'::jsonb),
('course-ja-es-a1-ja-family', 'course-ja-es-a1', 'Familia y vida diaria', 3, 'Presentar a tu familia y hablar de lo que haces durante el día.', '{"grammar":"これ/それ, の, います y verbos en ます","sounds":"ritmo de frases y vocales","vocabulary":"familia, personas y actividades cotidianas","activity":"árbol familiar"}'::jsonb),
('course-ja-es-a1-ja-work', 'course-ja-es-a1', 'Estudio, trabajo y gustos', 4, 'Hablar de ocupación, habilidades, horarios y preferencias.', '{"grammar":"で, に, できます, 好きです y たいです","sounds":"entonación de preguntas y ritmo","vocabulary":"estudios, profesiones, horarios y aficiones","activity":"entrevista por parejas"}'::jsonb),
('course-ja-es-a1-ja-home', 'course-ja-es-a1', 'Mi casa y dónde están las cosas', 5, 'Nombrar habitaciones y ubicar objetos y personas.', '{"grammar":"あります/います y partículas de lugar","sounds":"lectura de kana y palabras compuestas","vocabulary":"habitaciones, muebles y objetos","activity":"¿dónde está?"}'::jsonb),
('course-ja-es-a1-ja-travel', 'course-ja-es-a1', 'Moverse por la ciudad', 6, 'Preguntar dónde queda un lugar, pedir indicaciones y usar transporte.', '{"grammar":"へ, で, から, まで y ください","sounds":"entonación ascendente en preguntas","vocabulary":"lugares, direcciones y transporte","activity":"mapa de la ciudad"}'::jsonb),
('course-ja-es-a1-ja-shopping', 'course-ja-es-a1', 'Comida, compras y restaurante', 7, 'Pedir comida, preguntar precios y comprar cantidades sencillas.', '{"grammar":"contadores básicos, を, いくら y ほしいです","sounds":"ritmo cortés y vocales largas","vocabulary":"comida, bebidas, precios y cantidades","activity":"mercado de clase"}'::jsonb),
('course-ja-es-a1-ja-stories', 'course-ja-es-a1', 'Planes, tiempo y experiencias', 8, 'Hablar del tiempo, proponer un plan y contar una actividad pasada.', '{"grammar":"ました, ませんでした, たいです y conectores","sounds":"entonación narrativa y pausas","vocabulary":"tiempo, ocio, lugares y expresiones temporales","activity":"plan de fin de semana"}'::jsonb),
('course-ar-es-a1-ar-greetings', 'course-ar-es-a1', 'Saludos y presentaciones', 1, 'Saludar, presentarte, deletrear tu nombre y manejar intercambios breves.', '{"grammar":"pronombres, frases nominales, preguntas básicas y género","sounds":"dirección de escritura, alfabeto, vocales breves y sonidos árabes","vocabulary":"saludos, cortesía, nombres y números básicos","activity":"reto de saludos y nombres"}'::jsonb),
('course-ar-es-a1-ar-details', 'course-ar-es-a1', 'Datos personales y vida diaria', 2, 'Decir de dónde eres, qué idiomas hablas, datos de contacto sencillos y la hora.', '{"grammar":"preguntas con مِنْ/أَيْنَ, preposiciones y números","sounds":"pronunciación de consonantes enfáticas y ritmo interrogativo","vocabulary":"países, idiomas, números, calendario y momentos del día","activity":"entrevista de datos y calendario"}'::jsonb),
('course-ar-es-a1-ar-family', 'course-ar-es-a1', 'La familia y los lugares', 3, 'Presentar a tu familia, describir relaciones y decir dónde vives y de dónde eres.', '{"grammar":"género y concordancia, posesivos, demostrativos y negación sencilla","sounds":"artículos definidos y consonantes solares y lunares","vocabulary":"familia, nacionalidades, ciudades y hogar","activity":"árbol familiar y mapa"}'::jsonb),
('course-ar-es-a1-ar-work', 'course-ar-es-a1', '¿A qué te dedicas?', 4, 'Nombrar profesiones, hablar de horarios, tareas, estudios y preferencias.', '{"grammar":"frases nominales, presente habitual, negación y gustar","sounds":"vocales, ritmo de frase y consonantes enfáticas","vocabulary":"profesiones, estudios, tareas y tiempo","activity":"mímica de profesiones y horarios"}'::jsonb),
('course-ar-es-a1-ar-home', 'course-ar-es-a1', 'La casa y dónde están las cosas', 5, 'Nombrar espacios y muebles, ubicar objetos y expresar necesidades básicas.', '{"grammar":"demostrativos, preposiciones de lugar, género y existencia con هُنَاكَ","sounds":"artículo definido y letras solares y lunares","vocabulary":"habitaciones, muebles y objetos cotidianos","activity":"ubica los objetos de la casa"}'::jsonb),
('course-ar-es-a1-ar-travel', 'course-ar-es-a1', 'Desplazamientos y transporte', 6, 'Nombrar medios de transporte, preguntar por un billete y comprender horarios.', '{"grammar":"preposiciones de dirección, preguntas de cantidad y presente","sounds":"consonantes finales y ritmo de instrucciones","vocabulary":"estaciones, transporte, billetes y direcciones","activity":"planifica un viaje corto"}'::jsonb),
('course-ar-es-a1-ar-shopping', 'course-ar-es-a1', 'Compras, comida y ropa', 7, 'Preguntar precios, comprar alimentos, indicar cantidades y pedir prendas o bebidas.', '{"grammar":"demostrativos, singular y plural, cuantificadores y petición cortés","sounds":"sonidos de letras solares y lunares y pronunciación de palabras","vocabulary":"precios, alimentos, cantidades, ropa y tienda","activity":"mercado y menú"}'::jsonb),
('course-ar-es-a1-ar-stories', 'course-ar-es-a1', 'Historias, pasado y cultura', 8, 'Hablar de ayer con expresiones memorizadas y describir personas, lugares y estudios.', '{"grammar":"pasado frecuente, posesivos, conectores y adjetivos","sounds":"ritmo narrativo y pronunciación de palabras vocalizadas","vocabulary":"actividades pasadas, familia, lugares y escuela","activity":"relato encadenado de un día"}'::jsonb),
('course-hi-es-a1-hi-greetings', 'course-hi-es-a1', 'Saludos y presentaciones', 1, 'Saludar, presentarte, deletrear tu nombre y manejar intercambios breves.', '{"grammar":"pronombres, presente de होना, preguntas y formas respetuosas","sounds":"escritura devanagari, vocales, मात्रा y sonidos aspirados","vocabulary":"saludos, cortesía, nombres y números básicos","activity":"reto de saludos y nombres"}'::jsonb),
('course-hi-es-a1-hi-details', 'course-hi-es-a1', 'Datos personales y vida diaria', 2, 'Decir de dónde eres, qué idiomas hablas, datos de contacto sencillos y la hora.', '{"grammar":"postposiciones से/में, posesivos, preguntas और marcadores de tiempo","sounds":"entonación interrogativa y aspiración","vocabulary":"países, idiomas, números, calendario y momentos del día","activity":"entrevista de datos y calendario"}'::jsonb),
('course-hi-es-a1-hi-family', 'course-hi-es-a1', 'La familia y los lugares', 3, 'Presentar a tu familia, describir relaciones y decir dónde vives y de dónde eres.', '{"grammar":"género y concordancia, posesivos, demostrativos y postposiciones","sounds":"matras y acento de palabras familiares","vocabulary":"familia, países, nacionalidades y domicilio","activity":"árbol familiar y mapa"}'::jsonb),
('course-hi-es-a1-hi-work', 'course-hi-es-a1', '¿A qué te dedicas?', 4, 'Nombrar profesiones, hablar de horarios, tareas, estudios y preferencias.', '{"grammar":"frases con होना, habitual -ता/-ती, imperativos y पसंद","sounds":"consonantes aspiradas y ritmo de frase","vocabulary":"profesiones, estudios, tareas y tiempo","activity":"mímica de profesiones y horarios"}'::jsonb),
('course-hi-es-a1-hi-home', 'course-hi-es-a1', 'La casa y dónde están las cosas', 5, 'Nombrar espacios y muebles, ubicar objetos y expresar necesidades básicas.', '{"grammar":"demostrativos, होना, postposiciones y चाहिए","sounds":"vocales largas y sonidos aspirados en vocabulario doméstico","vocabulary":"habitaciones, muebles y objetos cotidianos","activity":"ubica los objetos de la casa"}'::jsonb),
('course-hi-es-a1-hi-travel', 'course-hi-es-a1', 'Desplazamientos y transporte', 6, 'Nombrar medios de transporte, preguntar por un billete y comprender horarios.', '{"grammar":"destinos con पर, medio con से, preguntas de horario y habitual","sounds":"consonantes aspiradas y pronunciación de grupos consonánticos","vocabulary":"estaciones, transporte, billetes y direcciones","activity":"planifica un viaje corto"}'::jsonb),
('course-hi-es-a1-hi-shopping', 'course-hi-es-a1', 'Compras, comida y ropa', 7, 'Preguntar precios, comprar alimentos, indicar cantidades y pedir prendas o bebidas.', '{"grammar":"preguntas con कितना, género, clasificadores y पसंद","sounds":"pronunciación de números y ritmo en frases de compra","vocabulary":"precios, alimentos, cantidades, ropa y tienda","activity":"mercado y menú"}'::jsonb),
('course-hi-es-a1-hi-stories', 'course-hi-es-a1', 'Historias, pasado y cultura', 8, 'Hablar de ayer con expresiones sencillas y describir personas, lugares y estudios.', '{"grammar":"pasado básico, marcadores de tiempo, posesivos y concordancia","sounds":"entonación narrativa y pronunciación de grupos consonánticos","vocabulary":"actividades pasadas, familia, lugares y escuela","activity":"relato encadenado de un día"}'::jsonb),
('course-en-es-a2-a2-city', 'course-en-es-a2', 'Personas, trabajo y vida en la ciudad', 1, 'Describir la vivienda, la rutina laboral y los desplazamientos.', '{"grammar":"Present simple and present continuous","sounds":"Practica el contraste entre /ɪ/ y /iː/, el ritmo de las palabras y la reducción de vocales átonas.","vocabulary":"barrio, apartamento, trabajo, desplazamiento, horario, compañero/a, alquiler, ocupado/a, cerca, buscar","activity":"Una entrevista en el barrio"}'::jsonb),
('course-en-es-a2-a2-memories', 'course-en-es-a2', 'Recuerdos y experiencias de infancia', 2, 'Describir hábitos pasados y narrar un recuerdo sencillo.', '{"grammar":"Past simple and past continuous","sounds":"Practica el contraste entre /ɪ/ y /iː/, el ritmo de las palabras y la reducción de vocales átonas.","vocabulary":"infancia, escuela, patio, recordar, crecer, verano, normalmente, una vez, cuando, recuerdo","activity":"Juegos de infancia"}'::jsonb),
('course-en-es-a2-a2-contacts', 'course-en-es-a2', 'Paquetes, mensajes y contactos', 3, 'Pedir información, dejar un mensaje y resolver una incidencia sencilla.', '{"grammar":"Present perfect for experience","sounds":"Practica el contraste entre /ɪ/ y /iː/, el ritmo de las palabras y la reducción de vocales átonas.","vocabulary":"paquete, dirección, remitente, entrega, mensaje, recibo, seguimiento, retrasado/a, llamar, responder","activity":"Completo un envío"}'::jsonb),
('course-en-es-a2-a2-instructions', 'course-en-es-a2', 'Instrucciones, recetas y servicios', 4, 'Dar y seguir instrucciones sencillas en casa, un restaurante o un alojamiento.', '{"grammar":"Imperatives and sequencing","sounds":"Practica el contraste entre /ɪ/ y /iː/, el ritmo de las palabras y la reducción de vocales átonas.","vocabulary":"cocina, receta, ingrediente, mezclar, hervir, cortar, con cuidado, primero, después, limpio/a","activity":"Una receta sencilla"}'::jsonb),
('course-en-es-a2-a2-travel', 'course-en-es-a2', 'Fiestas, planes y viajes', 5, 'Hablar de planes, organizar un viaje y hacer una reserva sencilla.', '{"grammar":"Future plans and predictions","sounds":"Practica el contraste entre /ɪ/ y /iː/, el ritmo de las palabras y la reducción de vocales átonas.","vocabulary":"viaje, billete, estación, andén, equipaje, salida, llegada, reservar, la semana que viene, quizá","activity":"En la estación"}'::jsonb),
('course-en-es-a2-a2-requests', 'course-en-es-a2', 'Deseos, peticiones y gestiones', 6, 'Pedir ayuda e información con cortesía y completar una gestión cotidiana.', '{"grammar":"Could and would for polite requests","sounds":"Practica el contraste entre /ɪ/ y /iː/, el ritmo de las palabras y la reducción de vocales átonas.","vocabulary":"formulario, cita, documento, oficina, solicitud, permiso, firma, plazo, rellenar, explicar","activity":"Cambio una cita"}'::jsonb),
('course-en-es-a2-a2-health', 'course-en-es-a2', 'Salud, bienestar y vida cotidiana', 7, 'Describir molestias comunes, pedir ayuda y entender indicaciones generales.', '{"grammar":"Should and health advice","sounds":"Practica el contraste entre /ɪ/ y /iː/, el ritmo de las palabras y la reducción de vocales átonas.","vocabulary":"dolor de cabeza, garganta, tos, fiebre, dolor, farmacia, cita, descansar, medicina, sentirse mejor","activity":"No me siento bien"}'::jsonb),
('course-es-es-a2-a2-city', 'course-es-es-a2', 'Personas, trabajo y vida en la ciudad', 1, 'Describir la vivienda, la rutina laboral y los desplazamientos.', '{"grammar":"Pretérito e imperfecto","sounds":"Pronuncia las cinco vocales con claridad y practica el ritmo de las frases, la entonación y la unión entre palabras.","vocabulary":"barrio, apartamento, trabajo, desplazamiento, horario, compañero/a, alquiler, ocupado/a, cerca, buscar","activity":"Una entrevista en el barrio"}'::jsonb),
('course-es-es-a2-a2-memories', 'course-es-es-a2', 'Recuerdos y experiencias de infancia', 2, 'Describir hábitos pasados y narrar un recuerdo sencillo.', '{"grammar":"Imperfecto y pretérito en narraciones","sounds":"Pronuncia las cinco vocales con claridad y practica el ritmo de las frases, la entonación y la unión entre palabras.","vocabulary":"infancia, escuela, patio, recordar, crecer, verano, normalmente, una vez, cuando, recuerdo","activity":"Juegos de infancia"}'::jsonb),
('course-es-es-a2-a2-contacts', 'course-es-es-a2', 'Paquetes, mensajes y contactos', 3, 'Pedir información, dejar un mensaje y resolver una incidencia sencilla.', '{"grammar":"Pretérito perfecto y marcadores temporales","sounds":"Pronuncia las cinco vocales con claridad y practica el ritmo de las frases, la entonación y la unión entre palabras.","vocabulary":"paquete, dirección, remitente, entrega, mensaje, recibo, seguimiento, retrasado/a, llamar, responder","activity":"Completo un envío"}'::jsonb),
('course-es-es-a2-a2-instructions', 'course-es-es-a2', 'Instrucciones, recetas y servicios', 4, 'Dar y seguir instrucciones sencillas en casa, un restaurante o un alojamiento.', '{"grammar":"Imperativo y conectores","sounds":"Pronuncia las cinco vocales con claridad y practica el ritmo de las frases, la entonación y la unión entre palabras.","vocabulary":"cocina, receta, ingrediente, mezclar, hervir, cortar, con cuidado, primero, después, limpio/a","activity":"Una receta sencilla"}'::jsonb),
('course-es-es-a2-a2-travel', 'course-es-es-a2', 'Fiestas, planes y viajes', 5, 'Hablar de planes, organizar un viaje y hacer una reserva sencilla.', '{"grammar":"Planes con ir a y futuro","sounds":"Pronuncia las cinco vocales con claridad y practica el ritmo de las frases, la entonación y la unión entre palabras.","vocabulary":"viaje, billete, estación, andén, equipaje, salida, llegada, reservar, la semana que viene, quizá","activity":"En la estación"}'::jsonb),
('course-es-es-a2-a2-requests', 'course-es-es-a2', 'Deseos, peticiones y gestiones', 6, 'Pedir ayuda e información con cortesía y completar una gestión cotidiana.', '{"grammar":"Condicional para pedir con cortesía","sounds":"Pronuncia las cinco vocales con claridad y practica el ritmo de las frases, la entonación y la unión entre palabras.","vocabulary":"formulario, cita, documento, oficina, solicitud, permiso, firma, plazo, rellenar, explicar","activity":"Cambio una cita"}'::jsonb),
('course-es-es-a2-a2-health', 'course-es-es-a2', 'Salud, bienestar y vida cotidiana', 7, 'Describir molestias comunes, pedir ayuda y entender indicaciones generales.', '{"grammar":"Consejos y obligaciones","sounds":"Pronuncia las cinco vocales con claridad y practica el ritmo de las frases, la entonación y la unión entre palabras.","vocabulary":"dolor de cabeza, garganta, tos, fiebre, dolor, farmacia, cita, descansar, medicina, sentirse mejor","activity":"No me siento bien"}'::jsonb),
('course-pt-es-a2-a2-city', 'course-pt-es-a2', 'Personas, trabajo y vida en la ciudad', 1, 'Describir la vivienda, la rutina laboral y los desplazamientos.', '{"grammar":"Presente e estar + gerúndio","sounds":"Pratica las vocales nasales y la reducción de vocales átonas; la pronunciación cambia entre Brasil y Portugal.","vocabulary":"barrio, apartamento, trabajo, desplazamiento, horario, compañero/a, alquiler, ocupado/a, cerca, buscar","activity":"Una entrevista en el barrio"}'::jsonb),
('course-pt-es-a2-a2-memories', 'course-pt-es-a2', 'Recuerdos y experiencias de infancia', 2, 'Describir hábitos pasados y narrar un recuerdo sencillo.', '{"grammar":"Pretérito perfeito e imperfeito","sounds":"Pratica las vocales nasales y la reducción de vocales átonas; la pronunciación cambia entre Brasil y Portugal.","vocabulary":"infancia, escuela, patio, recordar, crecer, verano, normalmente, una vez, cuando, recuerdo","activity":"Juegos de infancia"}'::jsonb),
('course-pt-es-a2-a2-contacts', 'course-pt-es-a2', 'Paquetes, mensajes y contactos', 3, 'Pedir información, dejar un mensaje y resolver una incidencia sencilla.', '{"grammar":"Pretérito perfeito em experiências","sounds":"Pratica las vocales nasales y la reducción de vocales átonas; la pronunciación cambia entre Brasil y Portugal.","vocabulary":"paquete, dirección, remitente, entrega, mensaje, recibo, seguimiento, retrasado/a, llamar, responder","activity":"Completo un envío"}'::jsonb),
('course-pt-es-a2-a2-instructions', 'course-pt-es-a2', 'Instrucciones, recetas y servicios', 4, 'Dar y seguir instrucciones sencillas en casa, un restaurante o un alojamiento.', '{"grammar":"Imperativo e instruções","sounds":"Pratica las vocales nasales y la reducción de vocales átonas; la pronunciación cambia entre Brasil y Portugal.","vocabulary":"cocina, receta, ingrediente, mezclar, hervir, cortar, con cuidado, primero, después, limpio/a","activity":"Una receta sencilla"}'::jsonb),
('course-pt-es-a2-a2-travel', 'course-pt-es-a2', 'Fiestas, planes y viajes', 5, 'Hablar de planes, organizar un viaje y hacer una reserva sencilla.', '{"grammar":"Planos e futuro","sounds":"Pratica las vocales nasales y la reducción de vocales átonas; la pronunciación cambia entre Brasil y Portugal.","vocabulary":"viaje, billete, estación, andén, equipaje, salida, llegada, reservar, la semana que viene, quizá","activity":"En la estación"}'::jsonb),
('course-pt-es-a2-a2-requests', 'course-pt-es-a2', 'Deseos, peticiones y gestiones', 6, 'Pedir ayuda e información con cortesía y completar una gestión cotidiana.', '{"grammar":"Poderia e gostaria para cortesía","sounds":"Pratica las vocales nasales y la reducción de vocales átonas; la pronunciación cambia entre Brasil y Portugal.","vocabulary":"formulario, cita, documento, oficina, solicitud, permiso, firma, plazo, rellenar, explicar","activity":"Cambio una cita"}'::jsonb),
('course-pt-es-a2-a2-health', 'course-pt-es-a2', 'Salud, bienestar y vida cotidiana', 7, 'Describir molestias comunes, pedir ayuda y entender indicaciones generales.', '{"grammar":"Conselhos e obrigação","sounds":"Pratica las vocales nasales y la reducción de vocales átonas; la pronunciación cambia entre Brasil y Portugal.","vocabulary":"dolor de cabeza, garganta, tos, fiebre, dolor, farmacia, cita, descansar, medicina, sentirse mejor","activity":"No me siento bien"}'::jsonb),
('course-fr-es-a2-a2-city', 'course-fr-es-a2', 'Personas, trabajo y vida en la ciudad', 1, 'Describir la vivienda, la rutina laboral y los desplazamientos.', '{"grammar":"Présent et être en train de","sounds":"Practica /y/ frente a /u/, las vocales nasales y los enlaces; muchas consonantes finales no se pronuncian.","vocabulary":"barrio, apartamento, trabajo, desplazamiento, horario, compañero/a, alquiler, ocupado/a, cerca, buscar","activity":"Una entrevista en el barrio"}'::jsonb),
('course-fr-es-a2-a2-memories', 'course-fr-es-a2', 'Recuerdos y experiencias de infancia', 2, 'Describir hábitos pasados y narrar un recuerdo sencillo.', '{"grammar":"Passé composé et imparfait","sounds":"Practica /y/ frente a /u/, las vocales nasales y los enlaces; muchas consonantes finales no se pronuncian.","vocabulary":"infancia, escuela, patio, recordar, crecer, verano, normalmente, una vez, cuando, recuerdo","activity":"Juegos de infancia"}'::jsonb),
('course-fr-es-a2-a2-contacts', 'course-fr-es-a2', 'Paquetes, mensajes y contactos', 3, 'Pedir información, dejar un mensaje y resolver una incidencia sencilla.', '{"grammar":"Passé composé et expériences","sounds":"Practica /y/ frente a /u/, las vocales nasales y los enlaces; muchas consonantes finales no se pronuncian.","vocabulary":"paquete, dirección, remitente, entrega, mensaje, recibo, seguimiento, retrasado/a, llamar, responder","activity":"Completo un envío"}'::jsonb),
('course-fr-es-a2-a2-instructions', 'course-fr-es-a2', 'Instrucciones, recetas y servicios', 4, 'Dar y seguir instrucciones sencillas en casa, un restaurante o un alojamiento.', '{"grammar":"Impératif et étapes","sounds":"Practica /y/ frente a /u/, las vocales nasales y los enlaces; muchas consonantes finales no se pronuncian.","vocabulary":"cocina, receta, ingrediente, mezclar, hervir, cortar, con cuidado, primero, después, limpio/a","activity":"Una receta sencilla"}'::jsonb),
('course-fr-es-a2-a2-travel', 'course-fr-es-a2', 'Fiestas, planes y viajes', 5, 'Hablar de planes, organizar un viaje y hacer una reserva sencilla.', '{"grammar":"Futur proche et futur simple","sounds":"Practica /y/ frente a /u/, las vocales nasales y los enlaces; muchas consonantes finales no se pronuncian.","vocabulary":"viaje, billete, estación, andén, equipaje, salida, llegada, reservar, la semana que viene, quizá","activity":"En la estación"}'::jsonb),
('course-fr-es-a2-a2-requests', 'course-fr-es-a2', 'Deseos, peticiones y gestiones', 6, 'Pedir ayuda e información con cortesía y completar una gestión cotidiana.', '{"grammar":"Conditionnel de politesse","sounds":"Practica /y/ frente a /u/, las vocales nasales y los enlaces; muchas consonantes finales no se pronuncian.","vocabulary":"formulario, cita, documento, oficina, solicitud, permiso, firma, plazo, rellenar, explicar","activity":"Cambio una cita"}'::jsonb),
('course-fr-es-a2-a2-health', 'course-fr-es-a2', 'Salud, bienestar y vida cotidiana', 7, 'Describir molestias comunes, pedir ayuda y entender indicaciones generales.', '{"grammar":"Conseils avec devoir","sounds":"Practica /y/ frente a /u/, las vocales nasales y los enlaces; muchas consonantes finales no se pronuncian.","vocabulary":"dolor de cabeza, garganta, tos, fiebre, dolor, farmacia, cita, descansar, medicina, sentirse mejor","activity":"No me siento bien"}'::jsonb),
('course-de-es-a2-a2-city', 'course-de-es-a2', 'Personas, trabajo y vida en la ciudad', 1, 'Describir la vivienda, la rutina laboral y los desplazamientos.', '{"grammar":"Präsens: rutina y acción actual","sounds":"Distingue ich-Laut /ç/ y ach-Laut /x/, practica vocales largas y cortas y respeta el acento de las palabras.","vocabulary":"barrio, apartamento, trabajo, desplazamiento, horario, compañero/a, alquiler, ocupado/a, cerca, buscar","activity":"Una entrevista en el barrio"}'::jsonb),
('course-de-es-a2-a2-memories', 'course-de-es-a2', 'Recuerdos y experiencias de infancia', 2, 'Describir hábitos pasados y narrar un recuerdo sencillo.', '{"grammar":"Perfekt y Präteritum en el pasado","sounds":"Distingue ich-Laut /ç/ y ach-Laut /x/, practica vocales largas y cortas y respeta el acento de las palabras.","vocabulary":"infancia, escuela, patio, recordar, crecer, verano, normalmente, una vez, cuando, recuerdo","activity":"Juegos de infancia"}'::jsonb),
('course-de-es-a2-a2-contacts', 'course-de-es-a2', 'Paquetes, mensajes y contactos', 3, 'Pedir información, dejar un mensaje y resolver una incidencia sencilla.', '{"grammar":"Perfekt y marcadores de experiencia","sounds":"Distingue ich-Laut /ç/ y ach-Laut /x/, practica vocales largas y cortas y respeta el acento de las palabras.","vocabulary":"paquete, dirección, remitente, entrega, mensaje, recibo, seguimiento, retrasado/a, llamar, responder","activity":"Completo un envío"}'::jsonb),
('course-de-es-a2-a2-instructions', 'course-de-es-a2', 'Instrucciones, recetas y servicios', 4, 'Dar y seguir instrucciones sencillas en casa, un restaurante o un alojamiento.', '{"grammar":"Imperativ e instrucciones","sounds":"Distingue ich-Laut /ç/ y ach-Laut /x/, practica vocales largas y cortas y respeta el acento de las palabras.","vocabulary":"cocina, receta, ingrediente, mezclar, hervir, cortar, con cuidado, primero, después, limpio/a","activity":"Una receta sencilla"}'::jsonb),
('course-de-es-a2-a2-travel', 'course-de-es-a2', 'Fiestas, planes y viajes', 5, 'Hablar de planes, organizar un viaje y hacer una reserva sencilla.', '{"grammar":"Planes con Präsens y werden","sounds":"Distingue ich-Laut /ç/ y ach-Laut /x/, practica vocales largas y cortas y respeta el acento de las palabras.","vocabulary":"viaje, billete, estación, andén, equipaje, salida, llegada, reservar, la semana que viene, quizá","activity":"En la estación"}'::jsonb),
('course-de-es-a2-a2-requests', 'course-de-es-a2', 'Deseos, peticiones y gestiones', 6, 'Pedir ayuda e información con cortesía y completar una gestión cotidiana.', '{"grammar":"Konjunktiv II para peticiones","sounds":"Distingue ich-Laut /ç/ y ach-Laut /x/, practica vocales largas y cortas y respeta el acento de las palabras.","vocabulary":"formulario, cita, documento, oficina, solicitud, permiso, firma, plazo, rellenar, explicar","activity":"Cambio una cita"}'::jsonb),
('course-de-es-a2-a2-health', 'course-de-es-a2', 'Salud, bienestar y vida cotidiana', 7, 'Describir molestias comunes, pedir ayuda y entender indicaciones generales.', '{"grammar":"Consejos con sollen y müssen","sounds":"Distingue ich-Laut /ç/ y ach-Laut /x/, practica vocales largas y cortas y respeta el acento de las palabras.","vocabulary":"dolor de cabeza, garganta, tos, fiebre, dolor, farmacia, cita, descansar, medicina, sentirse mejor","activity":"No me siento bien"}'::jsonb),
('course-zh-es-a2-a2-city', 'course-zh-es-a2', 'Personas, trabajo y vida en la ciudad', 1, 'Describir la vivienda, la rutina laboral y los desplazamientos.', '{"grammar":"正在与日常活动","sounds":"Escucha los tonos antes de leer el pinyin; practica los tonos en sílabas y en frases completas.","vocabulary":"barrio, apartamento, trabajo, desplazamiento, horario, compañero/a, alquiler, ocupado/a, cerca, buscar","activity":"Una entrevista en el barrio"}'::jsonb),
('course-zh-es-a2-a2-memories', 'course-zh-es-a2', 'Recuerdos y experiencias de infancia', 2, 'Describir hábitos pasados y narrar un recuerdo sencillo.', '{"grammar":"了与过去的背景","sounds":"Escucha los tonos antes de leer el pinyin; practica los tonos en sílabas y en frases completas.","vocabulary":"infancia, escuela, patio, recordar, crecer, verano, normalmente, una vez, cuando, recuerdo","activity":"Juegos de infancia"}'::jsonb),
('course-zh-es-a2-a2-contacts', 'course-zh-es-a2', 'Paquetes, mensajes y contactos', 3, 'Pedir información, dejar un mensaje y resolver una incidencia sencilla.', '{"grammar":"过表示经历","sounds":"Escucha los tonos antes de leer el pinyin; practica los tonos en sílabas y en frases completas.","vocabulary":"paquete, dirección, remitente, entrega, mensaje, recibo, seguimiento, retrasado/a, llamar, responder","activity":"Completo un envío"}'::jsonb),
('course-zh-es-a2-a2-instructions', 'course-zh-es-a2', 'Instrucciones, recetas y servicios', 4, 'Dar y seguir instrucciones sencillas en casa, un restaurante o un alojamiento.', '{"grammar":"祈使句与步骤","sounds":"Escucha los tonos antes de leer el pinyin; practica los tonos en sílabas y en frases completas.","vocabulary":"cocina, receta, ingrediente, mezclar, hervir, cortar, con cuidado, primero, después, limpio/a","activity":"Una receta sencilla"}'::jsonb),
('course-zh-es-a2-a2-travel', 'course-zh-es-a2', 'Fiestas, planes y viajes', 5, 'Hablar de planes, organizar un viaje y hacer una reserva sencilla.', '{"grammar":"计划与将来","sounds":"Escucha los tonos antes de leer el pinyin; practica los tonos en sílabas y en frases completas.","vocabulary":"viaje, billete, estación, andén, equipaje, salida, llegada, reservar, la semana que viene, quizá","activity":"En la estación"}'::jsonb),
('course-zh-es-a2-a2-requests', 'course-zh-es-a2', 'Deseos, peticiones y gestiones', 6, 'Pedir ayuda e información con cortesía y completar una gestión cotidiana.', '{"grammar":"礼貌请求与可以","sounds":"Escucha los tonos antes de leer el pinyin; practica los tonos en sílabas y en frases completas.","vocabulary":"formulario, cita, documento, oficina, solicitud, permiso, firma, plazo, rellenar, explicar","activity":"Cambio una cita"}'::jsonb),
('course-zh-es-a2-a2-health', 'course-zh-es-a2', 'Salud, bienestar y vida cotidiana', 7, 'Describir molestias comunes, pedir ayuda y entender indicaciones generales.', '{"grammar":"应该与建议","sounds":"Escucha los tonos antes de leer el pinyin; practica los tonos en sílabas y en frases completas.","vocabulary":"dolor de cabeza, garganta, tos, fiebre, dolor, farmacia, cita, descansar, medicina, sentirse mejor","activity":"No me siento bien"}'::jsonb),
('course-ja-es-a2-a2-city', 'course-ja-es-a2', 'Personas, trabajo y vida en la ciudad', 1, 'Describir la vivienda, la rutina laboral y los desplazamientos.', '{"grammar":"現在形と〜ている","sounds":"Practica el ritmo por moras, las vocales largas y cortas, y la entonación sin acento fuerte del español.","vocabulary":"barrio, apartamento, trabajo, desplazamiento, horario, compañero/a, alquiler, ocupado/a, cerca, buscar","activity":"Una entrevista en el barrio"}'::jsonb),
('course-ja-es-a2-a2-memories', 'course-ja-es-a2', 'Recuerdos y experiencias de infancia', 2, 'Describir hábitos pasados y narrar un recuerdo sencillo.', '{"grammar":"過去形と〜ていた","sounds":"Practica el ritmo por moras, las vocales largas y cortas, y la entonación sin acento fuerte del español.","vocabulary":"infancia, escuela, patio, recordar, crecer, verano, normalmente, una vez, cuando, recuerdo","activity":"Juegos de infancia"}'::jsonb),
('course-ja-es-a2-a2-contacts', 'course-ja-es-a2', 'Paquetes, mensajes y contactos', 3, 'Pedir información, dejar un mensaje y resolver una incidencia sencilla.', '{"grammar":"〜たことがある","sounds":"Practica el ritmo por moras, las vocales largas y cortas, y la entonación sin acento fuerte del español.","vocabulary":"paquete, dirección, remitente, entrega, mensaje, recibo, seguimiento, retrasado/a, llamar, responder","activity":"Completo un envío"}'::jsonb),
('course-ja-es-a2-a2-instructions', 'course-ja-es-a2', 'Instrucciones, recetas y servicios', 4, 'Dar y seguir instrucciones sencillas en casa, un restaurante o un alojamiento.', '{"grammar":"依頼と手順","sounds":"Practica el ritmo por moras, las vocales largas y cortas, y la entonación sin acento fuerte del español.","vocabulary":"cocina, receta, ingrediente, mezclar, hervir, cortar, con cuidado, primero, después, limpio/a","activity":"Una receta sencilla"}'::jsonb),
('course-ja-es-a2-a2-travel', 'course-ja-es-a2', 'Fiestas, planes y viajes', 5, 'Hablar de planes, organizar un viaje y hacer una reserva sencilla.', '{"grammar":"予定とつもり","sounds":"Practica el ritmo por moras, las vocales largas y cortas, y la entonación sin acento fuerte del español.","vocabulary":"viaje, billete, estación, andén, equipaje, salida, llegada, reservar, la semana que viene, quizá","activity":"En la estación"}'::jsonb),
('course-ja-es-a2-a2-requests', 'course-ja-es-a2', 'Deseos, peticiones y gestiones', 6, 'Pedir ayuda e información con cortesía y completar una gestión cotidiana.', '{"grammar":"丁寧な依頼","sounds":"Practica el ritmo por moras, las vocales largas y cortas, y la entonación sin acento fuerte del español.","vocabulary":"formulario, cita, documento, oficina, solicitud, permiso, firma, plazo, rellenar, explicar","activity":"Cambio una cita"}'::jsonb),
('course-ja-es-a2-a2-health', 'course-ja-es-a2', 'Salud, bienestar y vida cotidiana', 7, 'Describir molestias comunes, pedir ayuda y entender indicaciones generales.', '{"grammar":"助言とほうがいい","sounds":"Practica el ritmo por moras, las vocales largas y cortas, y la entonación sin acento fuerte del español.","vocabulary":"dolor de cabeza, garganta, tos, fiebre, dolor, farmacia, cita, descansar, medicina, sentirse mejor","activity":"No me siento bien"}'::jsonb),
('course-ar-es-a2-a2-city', 'course-ar-es-a2', 'Personas, trabajo y vida en la ciudad', 1, 'Describir la vivienda, la rutina laboral y los desplazamientos.', '{"grammar":"المضارع والتعبير عن العادة","sounds":"Distingue ح /ħ/, ه /h/, ع /ʕ/ y ء /ʔ/. La transliteración orienta, pero el audio y la escritura son esenciales.","vocabulary":"barrio, apartamento, trabajo, desplazamiento, horario, compañero/a, alquiler, ocupado/a, cerca, buscar","activity":"Una entrevista en el barrio"}'::jsonb),
('course-ar-es-a2-a2-memories', 'course-ar-es-a2', 'Recuerdos y experiencias de infancia', 2, 'Describir hábitos pasados y narrar un recuerdo sencillo.', '{"grammar":"الماضي والسياق","sounds":"Distingue ح /ħ/, ه /h/, ع /ʕ/ y ء /ʔ/. La transliteración orienta, pero el audio y la escritura son esenciales.","vocabulary":"infancia, escuela, patio, recordar, crecer, verano, normalmente, una vez, cuando, recuerdo","activity":"Juegos de infancia"}'::jsonb),
('course-ar-es-a2-a2-contacts', 'course-ar-es-a2', 'Paquetes, mensajes y contactos', 3, 'Pedir información, dejar un mensaje y resolver una incidencia sencilla.', '{"grammar":"الماضي والخبرة","sounds":"Distingue ح /ħ/, ه /h/, ع /ʕ/ y ء /ʔ/. La transliteración orienta, pero el audio y la escritura son esenciales.","vocabulary":"paquete, dirección, remitente, entrega, mensaje, recibo, seguimiento, retrasado/a, llamar, responder","activity":"Completo un envío"}'::jsonb),
('course-ar-es-a2-a2-instructions', 'course-ar-es-a2', 'Instrucciones, recetas y servicios', 4, 'Dar y seguir instrucciones sencillas en casa, un restaurante o un alojamiento.', '{"grammar":"الأمر وترتيب الخطوات","sounds":"Distingue ح /ħ/, ه /h/, ع /ʕ/ y ء /ʔ/. La transliteración orienta, pero el audio y la escritura son esenciales.","vocabulary":"cocina, receta, ingrediente, mezclar, hervir, cortar, con cuidado, primero, después, limpio/a","activity":"Una receta sencilla"}'::jsonb),
('course-ar-es-a2-a2-travel', 'course-ar-es-a2', 'Fiestas, planes y viajes', 5, 'Hablar de planes, organizar un viaje y hacer una reserva sencilla.', '{"grammar":"الخطط والمستقبل","sounds":"Distingue ح /ħ/, ه /h/, ع /ʕ/ y ء /ʔ/. La transliteración orienta, pero el audio y la escritura son esenciales.","vocabulary":"viaje, billete, estación, andén, equipaje, salida, llegada, reservar, la semana que viene, quizá","activity":"En la estación"}'::jsonb),
('course-ar-es-a2-a2-requests', 'course-ar-es-a2', 'Deseos, peticiones y gestiones', 6, 'Pedir ayuda e información con cortesía y completar una gestión cotidiana.', '{"grammar":"الطلب بأدب","sounds":"Distingue ح /ħ/, ه /h/, ع /ʕ/ y ء /ʔ/. La transliteración orienta, pero el audio y la escritura son esenciales.","vocabulary":"formulario, cita, documento, oficina, solicitud, permiso, firma, plazo, rellenar, explicar","activity":"Cambio una cita"}'::jsonb),
('course-ar-es-a2-a2-health', 'course-ar-es-a2', 'Salud, bienestar y vida cotidiana', 7, 'Describir molestias comunes, pedir ayuda y entender indicaciones generales.', '{"grammar":"النصيحة والحاجة","sounds":"Distingue ح /ħ/, ه /h/, ع /ʕ/ y ء /ʔ/. La transliteración orienta, pero el audio y la escritura son esenciales.","vocabulary":"dolor de cabeza, garganta, tos, fiebre, dolor, farmacia, cita, descansar, medicina, sentirse mejor","activity":"No me siento bien"}'::jsonb),
('course-hi-es-a2-a2-city', 'course-hi-es-a2', 'Personas, trabajo y vida en la ciudad', 1, 'Describir la vivienda, la rutina laboral y los desplazamientos.', '{"grammar":"वर्तमान और जारी काम","sounds":"Distingue consonantes dentales y retroflejas, aspiradas y no aspiradas; practica la vocal schwa y el ritmo.","vocabulary":"barrio, apartamento, trabajo, desplazamiento, horario, compañero/a, alquiler, ocupado/a, cerca, buscar","activity":"Una entrevista en el barrio"}'::jsonb),
('course-hi-es-a2-a2-memories', 'course-hi-es-a2', 'Recuerdos y experiencias de infancia', 2, 'Describir hábitos pasados y narrar un recuerdo sencillo.', '{"grammar":"भूतकाल और आदत","sounds":"Distingue consonantes dentales y retroflejas, aspiradas y no aspiradas; practica la vocal schwa y el ritmo.","vocabulary":"infancia, escuela, patio, recordar, crecer, verano, normalmente, una vez, cuando, recuerdo","activity":"Juegos de infancia"}'::jsonb),
('course-hi-es-a2-a2-contacts', 'course-hi-es-a2', 'Paquetes, mensajes y contactos', 3, 'Pedir información, dejar un mensaje y resolver una incidencia sencilla.', '{"grammar":"पूर्ण भूतकाल और ने","sounds":"Distingue consonantes dentales y retroflejas, aspiradas y no aspiradas; practica la vocal schwa y el ritmo.","vocabulary":"paquete, dirección, remitente, entrega, mensaje, recibo, seguimiento, retrasado/a, llamar, responder","activity":"Completo un envío"}'::jsonb),
('course-hi-es-a2-a2-instructions', 'course-hi-es-a2', 'Instrucciones, recetas y servicios', 4, 'Dar y seguir instrucciones sencillas en casa, un restaurante o un alojamiento.', '{"grammar":"आदेश और निर्देश","sounds":"Distingue consonantes dentales y retroflejas, aspiradas y no aspiradas; practica la vocal schwa y el ritmo.","vocabulary":"cocina, receta, ingrediente, mezclar, hervir, cortar, con cuidado, primero, después, limpio/a","activity":"Una receta sencilla"}'::jsonb),
('course-hi-es-a2-a2-travel', 'course-hi-es-a2', 'Fiestas, planes y viajes', 5, 'Hablar de planes, organizar un viaje y hacer una reserva sencilla.', '{"grammar":"योजनाएँ और भविष्य","sounds":"Distingue consonantes dentales y retroflejas, aspiradas y no aspiradas; practica la vocal schwa y el ritmo.","vocabulary":"viaje, billete, estación, andén, equipaje, salida, llegada, reservar, la semana que viene, quizá","activity":"En la estación"}'::jsonb),
('course-hi-es-a2-a2-requests', 'course-hi-es-a2', 'Deseos, peticiones y gestiones', 6, 'Pedir ayuda e información con cortesía y completar una gestión cotidiana.', '{"grammar":"विनम्र अनुरोध","sounds":"Distingue consonantes dentales y retroflejas, aspiradas y no aspiradas; practica la vocal schwa y el ritmo.","vocabulary":"formulario, cita, documento, oficina, solicitud, permiso, firma, plazo, rellenar, explicar","activity":"Cambio una cita"}'::jsonb),
('course-hi-es-a2-a2-health', 'course-hi-es-a2', 'Salud, bienestar y vida cotidiana', 7, 'Describir molestias comunes, pedir ayuda y entender indicaciones generales.', '{"grammar":"सलाह और चाहिए","sounds":"Distingue consonantes dentales y retroflejas, aspiradas y no aspiradas; practica la vocal schwa y el ritmo.","vocabulary":"dolor de cabeza, garganta, tos, fiebre, dolor, farmacia, cita, descansar, medicina, sentirse mejor","activity":"No me siento bien"}'::jsonb),
('course-it-es-a2-a2-citta', 'course-it-es-a2', 'Personas, trabajo y vida en la ciudad', 1, 'Describir una situación actual, contar hechos recientes y orientarte en una ciudad.', '{"grammar":"presente irregular; stare + gerundio; passato prossimo; artículos y preposiciones","sounds":"consonantes dobles y ritmo de frases descriptivas","vocabulary":"ciudad, residencia, trabajo, servicios y transporte","activity":"entrevista a una persona recién llegada"}'::jsonb),
('course-it-es-a2-a2-infanzia', 'course-it-es-a2', 'Recuerdos y experiencias de infancia', 2, 'Describir hábitos pasados, contar un recuerdo y distinguir contexto de acontecimiento.', '{"grammar":"imperfetto; contraste con passato prossimo; pronombres directos","sounds":"entonación narrativa y acento de las formas verbales","vocabulary":"familia, escuela, juegos, infancia y medios","activity":"adivina el recuerdo"}'::jsonb),
('course-it-es-a2-a2-contatti', 'course-it-es-a2', 'Paquetes, mensajes y contactos', 3, 'Gestionar un envío, explicar una incidencia y referirte a personas u objetos con pronombres.', '{"grammar":"pronombres directos con passato prossimo; indirectos; pronombres con infinitivo","sounds":"grupos consonánticos y expresiones telefónicas","vocabulary":"correo, paquetes, formularios, teléfono y trámites","activity":"resolver una entrega"}'::jsonb),
('course-it-es-a2-a2-istruzioni', 'course-it-es-a2', 'Instrucciones, recetas y servicios', 4, 'Dar y seguir instrucciones sencillas en casa, en un restaurante o en un hotel.', '{"grammar":"imperativo afirmativo y negativo; formas tu, Lei, noi y voi; pronombres unidos","sounds":"ritmo de instrucciones y acento imperativo","vocabulary":"ingredientes, cocina, limpieza, hotel y seguridad","activity":"ordena los pasos"}'::jsonb),
('course-it-es-a2-a2-futuro', 'course-it-es-a2', 'Fiestas, planes y viajes', 5, 'Hablar de planes, hacer una reserva y explicar dónde o cuánto tiempo hace falta.', '{"grammar":"futuro semplice; verbos irregulares frecuentes; usos de ci y ci vuole/ci vogliono","sounds":"terminaciones del futuro y entonación al reservar","vocabulary":"festividades, transporte, alojamiento y vacaciones","activity":"organiza una escapada"}'::jsonb),
('course-it-es-a2-a2-condizionale', 'course-it-es-a2', 'Deseos, hipótesis y peticiones corteses', 6, 'Expresar deseos y posibilidades, y pedir información con cortesía en una oficina.', '{"grammar":"condizionale presente regular e irregular; peticiones y situaciones hipotéticas","sounds":"formas condicionales y entonación cortés","vocabulary":"municipio, documentos, familia, residencia y proyectos","activity":"simulación en una oficina pública"}'::jsonb),
('course-it-es-a2-a2-salute', 'course-it-es-a2', 'Salud, farmacia y pronombres combinados', 7, 'Describir síntomas, entender indicaciones y explicar a quién entregas algo.', '{"grammar":"pronomi doppi; combinaciones con ne, passato prossimo, infinitivo e imperativo","sounds":"claridad al explicar síntomas y nombres de medicamentos","vocabulary":"cuerpo, síntomas, farmacia y servicios sanitarios","activity":"prepara una consulta médica"}'::jsonb),
('course-it-es-b1-b1-experiences', 'course-it-es-b1', 'Experiencias y relatos personales', 1, 'Narrar una experiencia con orden, detalle y contraste entre contexto y acontecimientos.', '{"grammar":"Contrasto entre passato prossimo e imperfetto","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"experiencia, acontecimiento, recuerdo, decisión, por casualidad, de repente, mientras, al final, acostumbrarse, darse cuenta","activity":"Una experiencia que me cambió"}'::jsonb),
('course-it-es-b1-b1-travel', 'course-it-es-b1', 'Viajes, incidencias y soluciones', 2, 'Resolver problemas habituales durante un viaje y explicar opciones y consecuencias.', '{"grammar":"Pronombres relativos y conectores","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"conexión, retraso, reembolso, alternativa, alojamiento, reserva, recorrido, equipaje, reclamar, solucionar","activity":"Cambio de alojamiento"}'::jsonb),
('course-it-es-b1-b1-opinions', 'course-it-es-b1', 'Opiniones, medios y cultura', 3, 'Expresar una opinión, resumir una obra o noticia y responder respetuosamente a otra postura.', '{"grammar":"Opinión, duda y congiuntivo presente","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"opinión, argumento, fuente, titular, reseña, personaje, trama, aunque, sin embargo, estar de acuerdo","activity":"Dos puntos de vista"}'::jsonb),
('course-it-es-b1-b1-work', 'course-it-es-b1', 'Estudios, trabajo y proyectos', 4, 'Describir responsabilidades, explicar un proceso y participar en una conversación de trabajo o estudio.', '{"grammar":"Discurso indirecto y secuencia temporal","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"responsabilidad, experiencia laboral, plazo, objetivo, habilidad, formación, entregar, coordinar, mejorar, tener en cuenta","activity":"Una entrevista de trabajo"}'::jsonb),
('course-it-es-b1-b1-community', 'course-it-es-b1', 'Comunidad, servicios y convivencia', 5, 'Describir un problema comunitario, proponer medidas y participar en una conversación vecinal.', '{"grammar":"Condicional para propuestas y negociación","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"vecindario, convivencia, propuesta, beneficio, preocupación, acuerdo, participar, ruido, espacio público, por lo tanto","activity":"Resolver un desacuerdo"}'::jsonb),
('course-it-es-b1-b1-wellbeing', 'course-it-es-b1', 'Bienestar, hábitos y medioambiente', 6, 'Describir hábitos, explicar causas y consecuencias y plantear cambios realistas.', '{"grammar":"Causa, consecuencia y concesión","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"bienestar, hábito, consecuencia, residuo, consumo, ahorrar, reutilizar, contaminación, depender de, a largo plazo","activity":"Un entorno más saludable"}'::jsonb),
('course-it-es-b1-b1-future', 'course-it-es-b1', 'Planes, hipótesis y decisiones', 7, 'Hablar de proyectos futuros, formular hipótesis sencillas y explicar condiciones y consecuencias.', '{"grammar":"Periodo ipotetico de posibilidad y cortesía","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"posibilidad, condición, consecuencia, meta, prioridad, presupuesto, arriesgarse, depender, siempre que, en caso de","activity":"Si tuviera la oportunidad"}'::jsonb),
('course-en-es-b1-b1-experiences', 'course-en-es-b1', 'Experiencias y relatos personales', 1, 'Narrar una experiencia con orden, detalle y contraste entre contexto y acontecimientos.', '{"grammar":"Narrative past: past simple and past continuous","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"experiencia, acontecimiento, recuerdo, decisión, por casualidad, de repente, mientras, al final, acostumbrarse, darse cuenta","activity":"Una experiencia que me cambió"}'::jsonb),
('course-en-es-b1-b1-travel', 'course-en-es-b1', 'Viajes, incidencias y soluciones', 2, 'Resolver problemas habituales durante un viaje y explicar opciones y consecuencias.', '{"grammar":"Relative clauses and linking words","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"conexión, retraso, reembolso, alternativa, alojamiento, reserva, recorrido, equipaje, reclamar, solucionar","activity":"Cambio de alojamiento"}'::jsonb),
('course-en-es-b1-b1-opinions', 'course-en-es-b1', 'Opiniones, medios y cultura', 3, 'Expresar una opinión, resumir una obra o noticia y responder respetuosamente a otra postura.', '{"grammar":"Reported speech and reporting verbs","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"opinión, argumento, fuente, titular, reseña, personaje, trama, aunque, sin embargo, estar de acuerdo","activity":"Dos puntos de vista"}'::jsonb),
('course-en-es-b1-b1-work', 'course-en-es-b1', 'Estudios, trabajo y proyectos', 4, 'Describir responsabilidades, explicar un proceso y participar en una conversación de trabajo o estudio.', '{"grammar":"Present perfect and past simple in discussion","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"responsabilidad, experiencia laboral, plazo, objetivo, habilidad, formación, entregar, coordinar, mejorar, tener en cuenta","activity":"Una entrevista de trabajo"}'::jsonb),
('course-en-es-b1-b1-community', 'course-en-es-b1', 'Comunidad, servicios y convivencia', 5, 'Describir un problema comunitario, proponer medidas y participar en una conversación vecinal.', '{"grammar":"Modals for proposals and negotiation","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"vecindario, convivencia, propuesta, beneficio, preocupación, acuerdo, participar, ruido, espacio público, por lo tanto","activity":"Resolver un desacuerdo"}'::jsonb),
('course-en-es-b1-b1-wellbeing', 'course-en-es-b1', 'Bienestar, hábitos y medioambiente', 6, 'Describir hábitos, explicar causas y consecuencias y plantear cambios realistas.', '{"grammar":"Cause, result and concession","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"bienestar, hábito, consecuencia, residuo, consumo, ahorrar, reutilizar, contaminación, depender de, a largo plazo","activity":"Un entorno más saludable"}'::jsonb),
('course-en-es-b1-b1-future', 'course-en-es-b1', 'Planes, hipótesis y decisiones', 7, 'Hablar de proyectos futuros, formular hipótesis sencillas y explicar condiciones y consecuencias.', '{"grammar":"Second conditional and future possibility","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"posibilidad, condición, consecuencia, meta, prioridad, presupuesto, arriesgarse, depender, siempre que, en caso de","activity":"Si tuviera la oportunidad"}'::jsonb),
('course-es-es-b1-b1-experiences', 'course-es-es-b1', 'Experiencias y relatos personales', 1, 'Narrar una experiencia con orden, detalle y contraste entre contexto y acontecimientos.', '{"grammar":"Contraste narrativo: pretérito e imperfecto","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"experiencia, acontecimiento, recuerdo, decisión, por casualidad, de repente, mientras, al final, acostumbrarse, darse cuenta","activity":"Una experiencia que me cambió"}'::jsonb),
('course-es-es-b1-b1-travel', 'course-es-es-b1', 'Viajes, incidencias y soluciones', 2, 'Resolver problemas habituales durante un viaje y explicar opciones y consecuencias.', '{"grammar":"Oraciones de relativo y conectores","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"conexión, retraso, reembolso, alternativa, alojamiento, reserva, recorrido, equipaje, reclamar, solucionar","activity":"Cambio de alojamiento"}'::jsonb),
('course-es-es-b1-b1-opinions', 'course-es-es-b1', 'Opiniones, medios y cultura', 3, 'Expresar una opinión, resumir una obra o noticia y responder respetuosamente a otra postura.', '{"grammar":"Estilo indirecto","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"opinión, argumento, fuente, titular, reseña, personaje, trama, aunque, sin embargo, estar de acuerdo","activity":"Dos puntos de vista"}'::jsonb),
('course-es-es-b1-b1-work', 'course-es-es-b1', 'Estudios, trabajo y proyectos', 4, 'Describir responsabilidades, explicar un proceso y participar en una conversación de trabajo o estudio.', '{"grammar":"Subjuntivo para opinión y valoración","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"responsabilidad, experiencia laboral, plazo, objetivo, habilidad, formación, entregar, coordinar, mejorar, tener en cuenta","activity":"Una entrevista de trabajo"}'::jsonb),
('course-es-es-b1-b1-community', 'course-es-es-b1', 'Comunidad, servicios y convivencia', 5, 'Describir un problema comunitario, proponer medidas y participar en una conversación vecinal.', '{"grammar":"Condicional para propuestas","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"vecindario, convivencia, propuesta, beneficio, preocupación, acuerdo, participar, ruido, espacio público, por lo tanto","activity":"Resolver un desacuerdo"}'::jsonb),
('course-es-es-b1-b1-wellbeing', 'course-es-es-b1', 'Bienestar, hábitos y medioambiente', 6, 'Describir hábitos, explicar causas y consecuencias y plantear cambios realistas.', '{"grammar":"Causa, consecuencia y concesión","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"bienestar, hábito, consecuencia, residuo, consumo, ahorrar, reutilizar, contaminación, depender de, a largo plazo","activity":"Un entorno más saludable"}'::jsonb),
('course-es-es-b1-b1-future', 'course-es-es-b1', 'Planes, hipótesis y decisiones', 7, 'Hablar de proyectos futuros, formular hipótesis sencillas y explicar condiciones y consecuencias.', '{"grammar":"Hipótesis con si","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"posibilidad, condición, consecuencia, meta, prioridad, presupuesto, arriesgarse, depender, siempre que, en caso de","activity":"Si tuviera la oportunidad"}'::jsonb),
('course-pt-es-b1-b1-experiences', 'course-pt-es-b1', 'Experiencias y relatos personales', 1, 'Narrar una experiencia con orden, detalle y contraste entre contexto y acontecimientos.', '{"grammar":"Pretérito perfeito e imperfeito","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"experiencia, acontecimiento, recuerdo, decisión, por casualidad, de repente, mientras, al final, acostumbrarse, darse cuenta","activity":"Una experiencia que me cambió"}'::jsonb),
('course-pt-es-b1-b1-travel', 'course-pt-es-b1', 'Viajes, incidencias y soluciones', 2, 'Resolver problemas habituales durante un viaje y explicar opciones y consecuencias.', '{"grammar":"Orações relativas e conectores","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"conexión, retraso, reembolso, alternativa, alojamiento, reserva, recorrido, equipaje, reclamar, solucionar","activity":"Cambio de alojamiento"}'::jsonb),
('course-pt-es-b1-b1-opinions', 'course-pt-es-b1', 'Opiniones, medios y cultura', 3, 'Expresar una opinión, resumir una obra o noticia y responder respetuosamente a otra postura.', '{"grammar":"Discurso indireto","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"opinión, argumento, fuente, titular, reseña, personaje, trama, aunque, sin embargo, estar de acuerdo","activity":"Dos puntos de vista"}'::jsonb),
('course-pt-es-b1-b1-work', 'course-pt-es-b1', 'Estudios, trabajo y proyectos', 4, 'Describir responsabilidades, explicar un proceso y participar en una conversación de trabajo o estudio.', '{"grammar":"Subjuntivo em opinião e possibilidade","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"responsabilidad, experiencia laboral, plazo, objetivo, habilidad, formación, entregar, coordinar, mejorar, tener en cuenta","activity":"Una entrevista de trabajo"}'::jsonb),
('course-pt-es-b1-b1-community', 'course-pt-es-b1', 'Comunidad, servicios y convivencia', 5, 'Describir un problema comunitario, proponer medidas y participar en una conversación vecinal.', '{"grammar":"Condicional para propostas","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"vecindario, convivencia, propuesta, beneficio, preocupación, acuerdo, participar, ruido, espacio público, por lo tanto","activity":"Resolver un desacuerdo"}'::jsonb),
('course-pt-es-b1-b1-wellbeing', 'course-pt-es-b1', 'Bienestar, hábitos y medioambiente', 6, 'Describir hábitos, explicar causas y consecuencias y plantear cambios realistas.', '{"grammar":"Causa, consequência e concessão","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"bienestar, hábito, consecuencia, residuo, consumo, ahorrar, reutilizar, contaminación, depender de, a largo plazo","activity":"Un entorno más saludable"}'::jsonb),
('course-pt-es-b1-b1-future', 'course-pt-es-b1', 'Planes, hipótesis y decisiones', 7, 'Hablar de proyectos futuros, formular hipótesis sencillas y explicar condiciones y consecuencias.', '{"grammar":"Hipóteses com se","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"posibilidad, condición, consecuencia, meta, prioridad, presupuesto, arriesgarse, depender, siempre que, en caso de","activity":"Si tuviera la oportunidad"}'::jsonb),
('course-fr-es-b1-b1-experiences', 'course-fr-es-b1', 'Experiencias y relatos personales', 1, 'Narrar una experiencia con orden, detalle y contraste entre contexto y acontecimientos.', '{"grammar":"Passé composé et imparfait","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"experiencia, acontecimiento, recuerdo, decisión, por casualidad, de repente, mientras, al final, acostumbrarse, darse cuenta","activity":"Una experiencia que me cambió"}'::jsonb),
('course-fr-es-b1-b1-travel', 'course-fr-es-b1', 'Viajes, incidencias y soluciones', 2, 'Resolver problemas habituales durante un viaje y explicar opciones y consecuencias.', '{"grammar":"Pronoms relatifs et connecteurs","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"conexión, retraso, reembolso, alternativa, alojamiento, reserva, recorrido, equipaje, reclamar, solucionar","activity":"Cambio de alojamiento"}'::jsonb),
('course-fr-es-b1-b1-opinions', 'course-fr-es-b1', 'Opiniones, medios y cultura', 3, 'Expresar una opinión, resumir una obra o noticia y responder respetuosamente a otra postura.', '{"grammar":"Discours indirect","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"opinión, argumento, fuente, titular, reseña, personaje, trama, aunque, sin embargo, estar de acuerdo","activity":"Dos puntos de vista"}'::jsonb),
('course-fr-es-b1-b1-work', 'course-fr-es-b1', 'Estudios, trabajo y proyectos', 4, 'Describir responsabilidades, explicar un proceso y participar en una conversación de trabajo o estudio.', '{"grammar":"Subjonctif après opinion et nécessité","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"responsabilidad, experiencia laboral, plazo, objetivo, habilidad, formación, entregar, coordinar, mejorar, tener en cuenta","activity":"Una entrevista de trabajo"}'::jsonb),
('course-fr-es-b1-b1-community', 'course-fr-es-b1', 'Comunidad, servicios y convivencia', 5, 'Describir un problema comunitario, proponer medidas y participar en una conversación vecinal.', '{"grammar":"Conditionnel pour proposer","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"vecindario, convivencia, propuesta, beneficio, preocupación, acuerdo, participar, ruido, espacio público, por lo tanto","activity":"Resolver un desacuerdo"}'::jsonb),
('course-fr-es-b1-b1-wellbeing', 'course-fr-es-b1', 'Bienestar, hábitos y medioambiente', 6, 'Describir hábitos, explicar causas y consecuencias y plantear cambios realistas.', '{"grammar":"Cause, conséquence et concession","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"bienestar, hábito, consecuencia, residuo, consumo, ahorrar, reutilizar, contaminación, depender de, a largo plazo","activity":"Un entorno más saludable"}'::jsonb),
('course-fr-es-b1-b1-future', 'course-fr-es-b1', 'Planes, hipótesis y decisiones', 7, 'Hablar de proyectos futuros, formular hipótesis sencillas y explicar condiciones y consecuencias.', '{"grammar":"Hypothèses avec si","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"posibilidad, condición, consecuencia, meta, prioridad, presupuesto, arriesgarse, depender, siempre que, en caso de","activity":"Si tuviera la oportunidad"}'::jsonb),
('course-de-es-b1-b1-experiences', 'course-de-es-b1', 'Experiencias y relatos personales', 1, 'Narrar una experiencia con orden, detalle y contraste entre contexto y acontecimientos.', '{"grammar":"Perfekt und Präteritum beim Erzählen","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"experiencia, acontecimiento, recuerdo, decisión, por casualidad, de repente, mientras, al final, acostumbrarse, darse cuenta","activity":"Una experiencia que me cambió"}'::jsonb),
('course-de-es-b1-b1-travel', 'course-de-es-b1', 'Viajes, incidencias y soluciones', 2, 'Resolver problemas habituales durante un viaje y explicar opciones y consecuencias.', '{"grammar":"Relativsätze und Konnektoren","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"conexión, retraso, reembolso, alternativa, alojamiento, reserva, recorrido, equipaje, reclamar, solucionar","activity":"Cambio de alojamiento"}'::jsonb),
('course-de-es-b1-b1-opinions', 'course-de-es-b1', 'Opiniones, medios y cultura', 3, 'Expresar una opinión, resumir una obra o noticia y responder respetuosamente a otra postura.', '{"grammar":"Indirekte Rede mit dass","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"opinión, argumento, fuente, titular, reseña, personaje, trama, aunque, sin embargo, estar de acuerdo","activity":"Dos puntos de vista"}'::jsonb),
('course-de-es-b1-b1-work', 'course-de-es-b1', 'Estudios, trabajo y proyectos', 4, 'Describir responsabilidades, explicar un proceso y participar en una conversación de trabajo o estudio.', '{"grammar":"Konjunktiv II für Vorschläge","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"responsabilidad, experiencia laboral, plazo, objetivo, habilidad, formación, entregar, coordinar, mejorar, tener en cuenta","activity":"Una entrevista de trabajo"}'::jsonb),
('course-de-es-b1-b1-community', 'course-de-es-b1', 'Comunidad, servicios y convivencia', 5, 'Describir un problema comunitario, proponer medidas y participar en una conversación vecinal.', '{"grammar":"Vorschläge begründen und verhandeln","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"vecindario, convivencia, propuesta, beneficio, preocupación, acuerdo, participar, ruido, espacio público, por lo tanto","activity":"Resolver un desacuerdo"}'::jsonb),
('course-de-es-b1-b1-wellbeing', 'course-de-es-b1', 'Bienestar, hábitos y medioambiente', 6, 'Describir hábitos, explicar causas y consecuencias y plantear cambios realistas.', '{"grammar":"Konzessiv- und Kausalsätze","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"bienestar, hábito, consecuencia, residuo, consumo, ahorrar, reutilizar, contaminación, depender de, a largo plazo","activity":"Un entorno más saludable"}'::jsonb),
('course-de-es-b1-b1-future', 'course-de-es-b1', 'Planes, hipótesis y decisiones', 7, 'Hablar de proyectos futuros, formular hipótesis sencillas y explicar condiciones y consecuencias.', '{"grammar":"Irreale Bedingung mit wenn","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"posibilidad, condición, consecuencia, meta, prioridad, presupuesto, arriesgarse, depender, siempre que, en caso de","activity":"Si tuviera la oportunidad"}'::jsonb),
('course-zh-es-b1-b1-experiences', 'course-zh-es-b1', 'Experiencias y relatos personales', 1, 'Narrar una experiencia con orden, detalle y contraste entre contexto y acontecimientos.', '{"grammar":"叙事顺序与了","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"experiencia, acontecimiento, recuerdo, decisión, por casualidad, de repente, mientras, al final, acostumbrarse, darse cuenta","activity":"Una experiencia que me cambió"}'::jsonb),
('course-zh-es-b1-b1-travel', 'course-zh-es-b1', 'Viajes, incidencias y soluciones', 2, 'Resolver problemas habituales durante un viaje y explicar opciones y consecuencias.', '{"grammar":"关系信息与连接词","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"conexión, retraso, reembolso, alternativa, alojamiento, reserva, recorrido, equipaje, reclamar, solucionar","activity":"Cambio de alojamiento"}'::jsonb),
('course-zh-es-b1-b1-opinions', 'course-zh-es-b1', 'Opiniones, medios y cultura', 3, 'Expresar una opinión, resumir una obra o noticia y responder respetuosamente a otra postura.', '{"grammar":"过表示经历","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"opinión, argumento, fuente, titular, reseña, personaje, trama, aunque, sin embargo, estar de acuerdo","activity":"Dos puntos de vista"}'::jsonb),
('course-zh-es-b1-b1-work', 'course-zh-es-b1', 'Estudios, trabajo y proyectos', 4, 'Describir responsabilidades, explicar un proceso y participar en una conversación de trabajo o estudio.', '{"grammar":"把字句说明处理结果","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"responsabilidad, experiencia laboral, plazo, objetivo, habilidad, formación, entregar, coordinar, mejorar, tener en cuenta","activity":"Una entrevista de trabajo"}'::jsonb),
('course-zh-es-b1-b1-community', 'course-zh-es-b1', 'Comunidad, servicios y convivencia', 5, 'Describir un problema comunitario, proponer medidas y participar en una conversación vecinal.', '{"grammar":"建议与协商","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"vecindario, convivencia, propuesta, beneficio, preocupación, acuerdo, participar, ruido, espacio público, por lo tanto","activity":"Resolver un desacuerdo"}'::jsonb),
('course-zh-es-b1-b1-wellbeing', 'course-zh-es-b1', 'Bienestar, hábitos y medioambiente', 6, 'Describir hábitos, explicar causas y consecuencias y plantear cambios realistas.', '{"grammar":"因果与让步","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"bienestar, hábito, consecuencia, residuo, consumo, ahorrar, reutilizar, contaminación, depender de, a largo plazo","activity":"Un entorno más saludable"}'::jsonb),
('course-zh-es-b1-b1-future', 'course-zh-es-b1', 'Planes, hipótesis y decisiones', 7, 'Hablar de proyectos futuros, formular hipótesis sencillas y explicar condiciones y consecuencias.', '{"grammar":"如果……就……假设","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"posibilidad, condición, consecuencia, meta, prioridad, presupuesto, arriesgarse, depender, siempre que, en caso de","activity":"Si tuviera la oportunidad"}'::jsonb),
('course-ja-es-b1-b1-experiences', 'course-ja-es-b1', 'Experiencias y relatos personales', 1, 'Narrar una experiencia con orden, detalle y contraste entre contexto y acontecimientos.', '{"grammar":"過去の出来事と背景","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"experiencia, acontecimiento, recuerdo, decisión, por casualidad, de repente, mientras, al final, acostumbrarse, darse cuenta","activity":"Una experiencia que me cambió"}'::jsonb),
('course-ja-es-b1-b1-travel', 'course-ja-es-b1', 'Viajes, incidencias y soluciones', 2, 'Resolver problemas habituales durante un viaje y explicar opciones y consecuencias.', '{"grammar":"修飾節と接続表現","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"conexión, retraso, reembolso, alternativa, alojamiento, reserva, recorrido, equipaje, reclamar, solucionar","activity":"Cambio de alojamiento"}'::jsonb),
('course-ja-es-b1-b1-opinions', 'course-ja-es-b1', 'Opiniones, medios y cultura', 3, 'Expresar una opinión, resumir una obra o noticia y responder respetuosamente a otra postura.', '{"grammar":"経験の〜たことがある","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"opinión, argumento, fuente, titular, reseña, personaje, trama, aunque, sin embargo, estar de acuerdo","activity":"Dos puntos de vista"}'::jsonb),
('course-ja-es-b1-b1-work', 'course-ja-es-b1', 'Estudios, trabajo y proyectos', 4, 'Describir responsabilidades, explicar un proceso y participar en una conversación de trabajo o estudio.', '{"grammar":"〜と言っていた：伝聞","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"responsabilidad, experiencia laboral, plazo, objetivo, habilidad, formación, entregar, coordinar, mejorar, tener en cuenta","activity":"Una entrevista de trabajo"}'::jsonb),
('course-ja-es-b1-b1-community', 'course-ja-es-b1', 'Comunidad, servicios y convivencia', 5, 'Describir un problema comunitario, proponer medidas y participar en una conversación vecinal.', '{"grammar":"提案の〜たらどうですか","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"vecindario, convivencia, propuesta, beneficio, preocupación, acuerdo, participar, ruido, espacio público, por lo tanto","activity":"Resolver un desacuerdo"}'::jsonb),
('course-ja-es-b1-b1-wellbeing', 'course-ja-es-b1', 'Bienestar, hábitos y medioambiente', 6, 'Describir hábitos, explicar causas y consecuencias y plantear cambios realistas.', '{"grammar":"理由、結果、譲歩","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"bienestar, hábito, consecuencia, residuo, consumo, ahorrar, reutilizar, contaminación, depender de, a largo plazo","activity":"Un entorno más saludable"}'::jsonb),
('course-ja-es-b1-b1-future', 'course-ja-es-b1', 'Planes, hipótesis y decisiones', 7, 'Hablar de proyectos futuros, formular hipótesis sencillas y explicar condiciones y consecuencias.', '{"grammar":"条件の〜たら","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"posibilidad, condición, consecuencia, meta, prioridad, presupuesto, arriesgarse, depender, siempre que, en caso de","activity":"Si tuviera la oportunidad"}'::jsonb),
('course-ar-es-b1-b1-experiences', 'course-ar-es-b1', 'Experiencias y relatos personales', 1, 'Narrar una experiencia con orden, detalle y contraste entre contexto y acontecimientos.', '{"grammar":"ترتيب الأحداث والسياق الماضي","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"experiencia, acontecimiento, recuerdo, decisión, por casualidad, de repente, mientras, al final, acostumbrarse, darse cuenta","activity":"Una experiencia que me cambió"}'::jsonb),
('course-ar-es-b1-b1-travel', 'course-ar-es-b1', 'Viajes, incidencias y soluciones', 2, 'Resolver problemas habituales durante un viaje y explicar opciones y consecuencias.', '{"grammar":"الجمل الموصولة وأدوات الربط","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"conexión, retraso, reembolso, alternativa, alojamiento, reserva, recorrido, equipaje, reclamar, solucionar","activity":"Cambio de alojamiento"}'::jsonb),
('course-ar-es-b1-b1-opinions', 'course-ar-es-b1', 'Opiniones, medios y cultura', 3, 'Expresar una opinión, resumir una obra o noticia y responder respetuosamente a otra postura.', '{"grammar":"نقل الكلام","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"opinión, argumento, fuente, titular, reseña, personaje, trama, aunque, sin embargo, estar de acuerdo","activity":"Dos puntos de vista"}'::jsonb),
('course-ar-es-b1-b1-work', 'course-ar-es-b1', 'Estudios, trabajo y proyectos', 4, 'Describir responsabilidades, explicar un proceso y participar en una conversación de trabajo o estudio.', '{"grammar":"التعبير عن الرأي والاحتمال","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"responsabilidad, experiencia laboral, plazo, objetivo, habilidad, formación, entregar, coordinar, mejorar, tener en cuenta","activity":"Una entrevista de trabajo"}'::jsonb),
('course-ar-es-b1-b1-community', 'course-ar-es-b1', 'Comunidad, servicios y convivencia', 5, 'Describir un problema comunitario, proponer medidas y participar en una conversación vecinal.', '{"grammar":"الاقتراح والطلب المهذب","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"vecindario, convivencia, propuesta, beneficio, preocupación, acuerdo, participar, ruido, espacio público, por lo tanto","activity":"Resolver un desacuerdo"}'::jsonb),
('course-ar-es-b1-b1-wellbeing', 'course-ar-es-b1', 'Bienestar, hábitos y medioambiente', 6, 'Describir hábitos, explicar causas y consecuencias y plantear cambios realistas.', '{"grammar":"السبب والنتيجة والاستدراك","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"bienestar, hábito, consecuencia, residuo, consumo, ahorrar, reutilizar, contaminación, depender de, a largo plazo","activity":"Un entorno más saludable"}'::jsonb),
('course-ar-es-b1-b1-future', 'course-ar-es-b1', 'Planes, hipótesis y decisiones', 7, 'Hablar de proyectos futuros, formular hipótesis sencillas y explicar condiciones y consecuencias.', '{"grammar":"الشرط والنتيجة","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"posibilidad, condición, consecuencia, meta, prioridad, presupuesto, arriesgarse, depender, siempre que, en caso de","activity":"Si tuviera la oportunidad"}'::jsonb),
('course-hi-es-b1-b1-experiences', 'course-hi-es-b1', 'Experiencias y relatos personales', 1, 'Narrar una experiencia con orden, detalle y contraste entre contexto y acontecimientos.', '{"grammar":"भूतकाल में पृष्ठभूमि और घटना","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"experiencia, acontecimiento, recuerdo, decisión, por casualidad, de repente, mientras, al final, acostumbrarse, darse cuenta","activity":"Una experiencia que me cambió"}'::jsonb),
('course-hi-es-b1-b1-travel', 'course-hi-es-b1', 'Viajes, incidencias y soluciones', 2, 'Resolver problemas habituales durante un viaje y explicar opciones y consecuencias.', '{"grammar":"संबंधवाचक वाक्य और संयोजक","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"conexión, retraso, reembolso, alternativa, alojamiento, reserva, recorrido, equipaje, reclamar, solucionar","activity":"Cambio de alojamiento"}'::jsonb),
('course-hi-es-b1-b1-opinions', 'course-hi-es-b1', 'Opiniones, medios y cultura', 3, 'Expresar una opinión, resumir una obra o noticia y responder respetuosamente a otra postura.', '{"grammar":"अप्रत्यक्ष कथन","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"opinión, argumento, fuente, titular, reseña, personaje, trama, aunque, sin embargo, estar de acuerdo","activity":"Dos puntos de vista"}'::jsonb),
('course-hi-es-b1-b1-work', 'course-hi-es-b1', 'Estudios, trabajo y proyectos', 4, 'Describir responsabilidades, explicar un proceso y participar en una conversación de trabajo o estudio.', '{"grammar":"राय और आवश्यकता","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"responsabilidad, experiencia laboral, plazo, objetivo, habilidad, formación, entregar, coordinar, mejorar, tener en cuenta","activity":"Una entrevista de trabajo"}'::jsonb),
('course-hi-es-b1-b1-community', 'course-hi-es-b1', 'Comunidad, servicios y convivencia', 5, 'Describir un problema comunitario, proponer medidas y participar en una conversación vecinal.', '{"grammar":"विनम्र सुझाव और बातचीत","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"vecindario, convivencia, propuesta, beneficio, preocupación, acuerdo, participar, ruido, espacio público, por lo tanto","activity":"Resolver un desacuerdo"}'::jsonb),
('course-hi-es-b1-b1-wellbeing', 'course-hi-es-b1', 'Bienestar, hábitos y medioambiente', 6, 'Describir hábitos, explicar causas y consecuencias y plantear cambios realistas.', '{"grammar":"कारण, परिणाम और विरोध","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"bienestar, hábito, consecuencia, residuo, consumo, ahorrar, reutilizar, contaminación, depender de, a largo plazo","activity":"Un entorno más saludable"}'::jsonb),
('course-hi-es-b1-b1-future', 'course-hi-es-b1', 'Planes, hipótesis y decisiones', 7, 'Hablar de proyectos futuros, formular hipótesis sencillas y explicar condiciones y consecuencias.', '{"grammar":"अगर की परिकल्पना","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"posibilidad, condición, consecuencia, meta, prioridad, presupuesto, arriesgarse, depender, siempre que, en caso de","activity":"Si tuviera la oportunidad"}'::jsonb),
('course-it-es-b2-b2-unit-1', 'course-it-es-b2', 'Argumentar en público', 1, 'Construye una postura, aporta evidencia y responde a objeciones sin perder el hilo.', '{"grammar":"Subordinación para argumentar","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una decisión que divide opiniones"}'::jsonb),
('course-it-es-b2-b2-unit-2', 'course-it-es-b2', 'Comunicación profesional', 2, 'Participa con soltura en reuniones, presentaciones y negociaciones habituales.', '{"grammar":"Voz pasiva e impersonalidad","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Negociar condiciones"}'::jsonb),
('course-it-es-b2-b2-unit-3', 'course-it-es-b2', 'Cultura y análisis crítico', 3, 'Analiza obras, tendencias culturales y perspectivas diferentes con ejemplos.', '{"grammar":"Modalidad y grado de certeza","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, opinión, argumento, fuente, titular, reseña","activity":"Cultura en transformación"}'::jsonb),
('course-it-es-b2-b2-unit-4', 'course-it-es-b2', 'Sociedad e inclusión', 4, 'Explica cuestiones sociales complejas y compara posibles respuestas.', '{"grammar":"Discurso referido y perspectiva","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Acceso a oportunidades"}'::jsonb),
('course-it-es-b2-b2-unit-5', 'course-it-es-b2', 'Tecnología y ética', 5, 'Expresa consecuencias, incertidumbres y criterios éticos sobre tecnología.', '{"grammar":"Relativas y cohesión","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Privacidad y responsabilidad"}'::jsonb),
('course-it-es-b2-b2-unit-6', 'course-it-es-b2', 'Economía y sostenibilidad', 6, 'Relaciona decisiones económicas, impactos ambientales y efectos a largo plazo.', '{"grammar":"Nominalización y registro","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, bienestar, hábito, consecuencia, residuo, consumo","activity":"Consumo y responsabilidad"}'::jsonb),
('course-it-es-b2-b2-unit-7', 'course-it-es-b2', 'Hipótesis y decisiones estratégicas', 7, 'Formula escenarios, anticipa consecuencias y propone planes alternativos.', '{"grammar":"Condición, hipótesis y alternativa","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, posibilidad, condición, consecuencia, meta, prioridad","activity":"Si las condiciones cambiaran"}'::jsonb),
('course-it-es-c1-c1-unit-1', 'course-it-es-c1', 'Retórica, registro y precisión', 1, 'Adapta el tono, organiza argumentos complejos y expresa grados de certeza con precisión.', '{"grammar":"Inversión informativa y énfasis","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una postura ante especialistas"}'::jsonb),
('course-it-es-c1-c1-unit-2', 'course-it-es-c1', 'Investigación y discurso académico', 2, 'Sintetiza fuentes, distingue datos de inferencias y señala límites metodológicos.', '{"grammar":"Evidencialidad y postura","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Presentar un hallazgo"}'::jsonb),
('course-it-es-c1-c1-unit-3', 'course-it-es-c1', 'Instituciones y políticas públicas', 3, 'Analiza decisiones institucionales y compara sus efectos previstos y observados.', '{"grammar":"Concesión y contraargumento","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, opinión, argumento, fuente, titular, reseña","activity":"Una audiencia pública"}'::jsonb),
('course-it-es-c1-c1-unit-4', 'course-it-es-c1', 'Negociación y mediación', 4, 'Facilita acuerdos, reformula posiciones y gestiona desacuerdos delicados.', '{"grammar":"Elipsis y reformulación","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Intereses detrás de las posturas"}'::jsonb),
('course-it-es-c1-c1-unit-5', 'course-it-es-c1', 'Lengua, cultura e interpretación', 5, 'Interpreta alusiones, elecciones de registro y perspectivas culturales sin generalizar.', '{"grammar":"Condensación sintáctica","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Humor, ironía y contexto"}'::jsonb),
('course-it-es-c1-c1-unit-6', 'course-it-es-c1', 'Desafíos globales y pensamiento sistémico', 6, 'Conecta causas, actores y efectos en problemas con múltiples escalas.', '{"grammar":"Marcadores y progresión temática","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, bienestar, hábito, consecuencia, residuo, consumo","activity":"Propuesta de cooperación"}'::jsonb),
('course-it-es-c1-c1-unit-7', 'course-it-es-c1', 'Síntesis y liderazgo', 7, 'Integra perspectivas, comunica decisiones y guía una conversación hacia resultados.', '{"grammar":"Síntesis, cautela y conclusión","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, posibilidad, condición, consecuencia, meta, prioridad","activity":"Informe para decidir"}'::jsonb),
('course-it-es-c2-c2-unit-1', 'course-it-es-c2', 'Estilo, voz y persuasión', 1, 'Elige recursos retóricos y estilísticos con control, sutileza y conciencia de audiencia.', '{"grammar":"Elección estilística y ritmo","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una voz propia"}'::jsonb),
('course-it-es-c2-c2-unit-2', 'course-it-es-c2', 'Lectura literaria e intertextualidad', 2, 'Interpreta capas de sentido, referencias y ambigüedades con apoyo textual.', '{"grammar":"Voz narrativa y focalización","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Una referencia transformada"}'::jsonb),
('course-it-es-c2-c2-unit-3', 'course-it-es-c2', 'Ambigüedad, ironía y subtexto', 3, 'Reconoce implicaturas y dobles sentidos y explica cómo dependen del contexto.', '{"grammar":"Implicatura, ironía y contexto","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, opinión, argumento, fuente, titular, reseña","activity":"Un silencio significativo"}'::jsonb),
('course-it-es-c2-c2-unit-4', 'course-it-es-c2', 'Síntesis de fuentes y conocimiento', 4, 'Integra fuentes heterogéneas sin borrar sus diferencias ni exagerar conclusiones.', '{"grammar":"Síntesis intertextual","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Una síntesis con matices"}'::jsonb),
('course-it-es-c2-c2-unit-5', 'course-it-es-c2', 'Humor, registro y variación', 5, 'Ajusta el registro y evalúa efectos sociales de humor, variedades y elecciones léxicas.', '{"grammar":"Registro, variedad y efecto social","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Variación y pertenencia"}'::jsonb),
('course-it-es-c2-c2-unit-6', 'course-it-es-c2', 'Dilemas públicos y deliberación', 6, 'Delibera sobre conflictos de valores, explicita supuestos y formula conclusiones provisionales.', '{"grammar":"Argumentación bajo incertidumbre","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, bienestar, hábito, consecuencia, residuo, consumo","activity":"Deliberar bajo incertidumbre"}'::jsonb),
('course-it-es-c2-c2-unit-7', 'course-it-es-c2', 'Proyecto final de maestría', 7, 'Produce una intervención extensa, coherente y matizada y responde con naturalidad a preguntas imprevistas.', '{"grammar":"Integración y defensa de una tesis","sounds":"Practica el ritmo de grupos sintácticos, las consonantes dobles y la entonación al matizar una opinión.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, posibilidad, condición, consecuencia, meta, prioridad","activity":"Una conferencia con tesis propia"}'::jsonb),
('course-en-es-b2-b2-unit-1', 'course-en-es-b2', 'Argumentar en público', 1, 'Construye una postura, aporta evidencia y responde a objeciones sin perder el hilo.', '{"grammar":"Subordinación para argumentar","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una decisión que divide opiniones"}'::jsonb),
('course-en-es-b2-b2-unit-2', 'course-en-es-b2', 'Comunicación profesional', 2, 'Participa con soltura en reuniones, presentaciones y negociaciones habituales.', '{"grammar":"Voz pasiva e impersonalidad","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Negociar condiciones"}'::jsonb),
('course-en-es-b2-b2-unit-3', 'course-en-es-b2', 'Cultura y análisis crítico', 3, 'Analiza obras, tendencias culturales y perspectivas diferentes con ejemplos.', '{"grammar":"Modalidad y grado de certeza","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, opinión, argumento, fuente, titular, reseña","activity":"Cultura en transformación"}'::jsonb),
('course-en-es-b2-b2-unit-4', 'course-en-es-b2', 'Sociedad e inclusión', 4, 'Explica cuestiones sociales complejas y compara posibles respuestas.', '{"grammar":"Discurso referido y perspectiva","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Acceso a oportunidades"}'::jsonb),
('course-en-es-b2-b2-unit-5', 'course-en-es-b2', 'Tecnología y ética', 5, 'Expresa consecuencias, incertidumbres y criterios éticos sobre tecnología.', '{"grammar":"Relativas y cohesión","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Privacidad y responsabilidad"}'::jsonb),
('course-en-es-b2-b2-unit-6', 'course-en-es-b2', 'Economía y sostenibilidad', 6, 'Relaciona decisiones económicas, impactos ambientales y efectos a largo plazo.', '{"grammar":"Nominalización y registro","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, bienestar, hábito, consecuencia, residuo, consumo","activity":"Consumo y responsabilidad"}'::jsonb),
('course-en-es-b2-b2-unit-7', 'course-en-es-b2', 'Hipótesis y decisiones estratégicas', 7, 'Formula escenarios, anticipa consecuencias y propone planes alternativos.', '{"grammar":"Condición, hipótesis y alternativa","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, posibilidad, condición, consecuencia, meta, prioridad","activity":"Si las condiciones cambiaran"}'::jsonb),
('course-en-es-c1-c1-unit-1', 'course-en-es-c1', 'Retórica, registro y precisión', 1, 'Adapta el tono, organiza argumentos complejos y expresa grados de certeza con precisión.', '{"grammar":"Inversión informativa y énfasis","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una postura ante especialistas"}'::jsonb),
('course-en-es-c1-c1-unit-2', 'course-en-es-c1', 'Investigación y discurso académico', 2, 'Sintetiza fuentes, distingue datos de inferencias y señala límites metodológicos.', '{"grammar":"Evidencialidad y postura","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Presentar un hallazgo"}'::jsonb),
('course-en-es-c1-c1-unit-3', 'course-en-es-c1', 'Instituciones y políticas públicas', 3, 'Analiza decisiones institucionales y compara sus efectos previstos y observados.', '{"grammar":"Concesión y contraargumento","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, opinión, argumento, fuente, titular, reseña","activity":"Una audiencia pública"}'::jsonb),
('course-en-es-c1-c1-unit-4', 'course-en-es-c1', 'Negociación y mediación', 4, 'Facilita acuerdos, reformula posiciones y gestiona desacuerdos delicados.', '{"grammar":"Elipsis y reformulación","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Intereses detrás de las posturas"}'::jsonb),
('course-en-es-c1-c1-unit-5', 'course-en-es-c1', 'Lengua, cultura e interpretación', 5, 'Interpreta alusiones, elecciones de registro y perspectivas culturales sin generalizar.', '{"grammar":"Condensación sintáctica","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Humor, ironía y contexto"}'::jsonb),
('course-en-es-c1-c1-unit-6', 'course-en-es-c1', 'Desafíos globales y pensamiento sistémico', 6, 'Conecta causas, actores y efectos en problemas con múltiples escalas.', '{"grammar":"Marcadores y progresión temática","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, bienestar, hábito, consecuencia, residuo, consumo","activity":"Propuesta de cooperación"}'::jsonb),
('course-en-es-c1-c1-unit-7', 'course-en-es-c1', 'Síntesis y liderazgo', 7, 'Integra perspectivas, comunica decisiones y guía una conversación hacia resultados.', '{"grammar":"Síntesis, cautela y conclusión","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, posibilidad, condición, consecuencia, meta, prioridad","activity":"Informe para decidir"}'::jsonb),
('course-en-es-c2-c2-unit-1', 'course-en-es-c2', 'Estilo, voz y persuasión', 1, 'Elige recursos retóricos y estilísticos con control, sutileza y conciencia de audiencia.', '{"grammar":"Elección estilística y ritmo","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una voz propia"}'::jsonb),
('course-en-es-c2-c2-unit-2', 'course-en-es-c2', 'Lectura literaria e intertextualidad', 2, 'Interpreta capas de sentido, referencias y ambigüedades con apoyo textual.', '{"grammar":"Voz narrativa y focalización","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Una referencia transformada"}'::jsonb),
('course-en-es-c2-c2-unit-3', 'course-en-es-c2', 'Ambigüedad, ironía y subtexto', 3, 'Reconoce implicaturas y dobles sentidos y explica cómo dependen del contexto.', '{"grammar":"Implicatura, ironía y contexto","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, opinión, argumento, fuente, titular, reseña","activity":"Un silencio significativo"}'::jsonb),
('course-en-es-c2-c2-unit-4', 'course-en-es-c2', 'Síntesis de fuentes y conocimiento', 4, 'Integra fuentes heterogéneas sin borrar sus diferencias ni exagerar conclusiones.', '{"grammar":"Síntesis intertextual","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Una síntesis con matices"}'::jsonb),
('course-en-es-c2-c2-unit-5', 'course-en-es-c2', 'Humor, registro y variación', 5, 'Ajusta el registro y evalúa efectos sociales de humor, variedades y elecciones léxicas.', '{"grammar":"Registro, variedad y efecto social","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Variación y pertenencia"}'::jsonb),
('course-en-es-c2-c2-unit-6', 'course-en-es-c2', 'Dilemas públicos y deliberación', 6, 'Delibera sobre conflictos de valores, explicita supuestos y formula conclusiones provisionales.', '{"grammar":"Argumentación bajo incertidumbre","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, bienestar, hábito, consecuencia, residuo, consumo","activity":"Deliberar bajo incertidumbre"}'::jsonb),
('course-en-es-c2-c2-unit-7', 'course-en-es-c2', 'Proyecto final de maestría', 7, 'Produce una intervención extensa, coherente y matizada y responde con naturalidad a preguntas imprevistas.', '{"grammar":"Integración y defensa de una tesis","sounds":"Practica el acento de frase, los conectores reducidos y la entonación al matizar, discrepar o presentar una hipótesis.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, posibilidad, condición, consecuencia, meta, prioridad","activity":"Una conferencia con tesis propia"}'::jsonb),
('course-es-es-b2-b2-unit-1', 'course-es-es-b2', 'Argumentar en público', 1, 'Construye una postura, aporta evidencia y responde a objeciones sin perder el hilo.', '{"grammar":"Subordinación para argumentar","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una decisión que divide opiniones"}'::jsonb),
('course-es-es-b2-b2-unit-2', 'course-es-es-b2', 'Comunicación profesional', 2, 'Participa con soltura en reuniones, presentaciones y negociaciones habituales.', '{"grammar":"Voz pasiva e impersonalidad","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Negociar condiciones"}'::jsonb),
('course-es-es-b2-b2-unit-3', 'course-es-es-b2', 'Cultura y análisis crítico', 3, 'Analiza obras, tendencias culturales y perspectivas diferentes con ejemplos.', '{"grammar":"Modalidad y grado de certeza","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, opinión, argumento, fuente, titular, reseña","activity":"Cultura en transformación"}'::jsonb),
('course-es-es-b2-b2-unit-4', 'course-es-es-b2', 'Sociedad e inclusión', 4, 'Explica cuestiones sociales complejas y compara posibles respuestas.', '{"grammar":"Discurso referido y perspectiva","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Acceso a oportunidades"}'::jsonb),
('course-es-es-b2-b2-unit-5', 'course-es-es-b2', 'Tecnología y ética', 5, 'Expresa consecuencias, incertidumbres y criterios éticos sobre tecnología.', '{"grammar":"Relativas y cohesión","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Privacidad y responsabilidad"}'::jsonb),
('course-es-es-b2-b2-unit-6', 'course-es-es-b2', 'Economía y sostenibilidad', 6, 'Relaciona decisiones económicas, impactos ambientales y efectos a largo plazo.', '{"grammar":"Nominalización y registro","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, bienestar, hábito, consecuencia, residuo, consumo","activity":"Consumo y responsabilidad"}'::jsonb),
('course-es-es-b2-b2-unit-7', 'course-es-es-b2', 'Hipótesis y decisiones estratégicas', 7, 'Formula escenarios, anticipa consecuencias y propone planes alternativos.', '{"grammar":"Condición, hipótesis y alternativa","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, posibilidad, condición, consecuencia, meta, prioridad","activity":"Si las condiciones cambiaran"}'::jsonb),
('course-es-es-c1-c1-unit-1', 'course-es-es-c1', 'Retórica, registro y precisión', 1, 'Adapta el tono, organiza argumentos complejos y expresa grados de certeza con precisión.', '{"grammar":"Inversión informativa y énfasis","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una postura ante especialistas"}'::jsonb),
('course-es-es-c1-c1-unit-2', 'course-es-es-c1', 'Investigación y discurso académico', 2, 'Sintetiza fuentes, distingue datos de inferencias y señala límites metodológicos.', '{"grammar":"Evidencialidad y postura","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Presentar un hallazgo"}'::jsonb),
('course-es-es-c1-c1-unit-3', 'course-es-es-c1', 'Instituciones y políticas públicas', 3, 'Analiza decisiones institucionales y compara sus efectos previstos y observados.', '{"grammar":"Concesión y contraargumento","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, opinión, argumento, fuente, titular, reseña","activity":"Una audiencia pública"}'::jsonb),
('course-es-es-c1-c1-unit-4', 'course-es-es-c1', 'Negociación y mediación', 4, 'Facilita acuerdos, reformula posiciones y gestiona desacuerdos delicados.', '{"grammar":"Elipsis y reformulación","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Intereses detrás de las posturas"}'::jsonb),
('course-es-es-c1-c1-unit-5', 'course-es-es-c1', 'Lengua, cultura e interpretación', 5, 'Interpreta alusiones, elecciones de registro y perspectivas culturales sin generalizar.', '{"grammar":"Condensación sintáctica","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Humor, ironía y contexto"}'::jsonb),
('course-es-es-c1-c1-unit-6', 'course-es-es-c1', 'Desafíos globales y pensamiento sistémico', 6, 'Conecta causas, actores y efectos en problemas con múltiples escalas.', '{"grammar":"Marcadores y progresión temática","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, bienestar, hábito, consecuencia, residuo, consumo","activity":"Propuesta de cooperación"}'::jsonb),
('course-es-es-c1-c1-unit-7', 'course-es-es-c1', 'Síntesis y liderazgo', 7, 'Integra perspectivas, comunica decisiones y guía una conversación hacia resultados.', '{"grammar":"Síntesis, cautela y conclusión","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, posibilidad, condición, consecuencia, meta, prioridad","activity":"Informe para decidir"}'::jsonb),
('course-es-es-c2-c2-unit-1', 'course-es-es-c2', 'Estilo, voz y persuasión', 1, 'Elige recursos retóricos y estilísticos con control, sutileza y conciencia de audiencia.', '{"grammar":"Elección estilística y ritmo","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una voz propia"}'::jsonb),
('course-es-es-c2-c2-unit-2', 'course-es-es-c2', 'Lectura literaria e intertextualidad', 2, 'Interpreta capas de sentido, referencias y ambigüedades con apoyo textual.', '{"grammar":"Voz narrativa y focalización","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Una referencia transformada"}'::jsonb),
('course-es-es-c2-c2-unit-3', 'course-es-es-c2', 'Ambigüedad, ironía y subtexto', 3, 'Reconoce implicaturas y dobles sentidos y explica cómo dependen del contexto.', '{"grammar":"Implicatura, ironía y contexto","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, opinión, argumento, fuente, titular, reseña","activity":"Un silencio significativo"}'::jsonb),
('course-es-es-c2-c2-unit-4', 'course-es-es-c2', 'Síntesis de fuentes y conocimiento', 4, 'Integra fuentes heterogéneas sin borrar sus diferencias ni exagerar conclusiones.', '{"grammar":"Síntesis intertextual","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Una síntesis con matices"}'::jsonb),
('course-es-es-c2-c2-unit-5', 'course-es-es-c2', 'Humor, registro y variación', 5, 'Ajusta el registro y evalúa efectos sociales de humor, variedades y elecciones léxicas.', '{"grammar":"Registro, variedad y efecto social","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Variación y pertenencia"}'::jsonb),
('course-es-es-c2-c2-unit-6', 'course-es-es-c2', 'Dilemas públicos y deliberación', 6, 'Delibera sobre conflictos de valores, explicita supuestos y formula conclusiones provisionales.', '{"grammar":"Argumentación bajo incertidumbre","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, bienestar, hábito, consecuencia, residuo, consumo","activity":"Deliberar bajo incertidumbre"}'::jsonb),
('course-es-es-c2-c2-unit-7', 'course-es-es-c2', 'Proyecto final de maestría', 7, 'Produce una intervención extensa, coherente y matizada y responde con naturalidad a preguntas imprevistas.', '{"grammar":"Integración y defensa de una tesis","sounds":"Practica la entonación para introducir matices, los grupos de sentido y la pronunciación clara de conectores en exposiciones.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, posibilidad, condición, consecuencia, meta, prioridad","activity":"Una conferencia con tesis propia"}'::jsonb),
('course-pt-es-b2-b2-unit-1', 'course-pt-es-b2', 'Argumentar en público', 1, 'Construye una postura, aporta evidencia y responde a objeciones sin perder el hilo.', '{"grammar":"Subordinación para argumentar","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una decisión que divide opiniones"}'::jsonb),
('course-pt-es-b2-b2-unit-2', 'course-pt-es-b2', 'Comunicación profesional', 2, 'Participa con soltura en reuniones, presentaciones y negociaciones habituales.', '{"grammar":"Voz pasiva e impersonalidad","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Negociar condiciones"}'::jsonb),
('course-pt-es-b2-b2-unit-3', 'course-pt-es-b2', 'Cultura y análisis crítico', 3, 'Analiza obras, tendencias culturales y perspectivas diferentes con ejemplos.', '{"grammar":"Modalidad y grado de certeza","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, opinión, argumento, fuente, titular, reseña","activity":"Cultura en transformación"}'::jsonb),
('course-pt-es-b2-b2-unit-4', 'course-pt-es-b2', 'Sociedad e inclusión', 4, 'Explica cuestiones sociales complejas y compara posibles respuestas.', '{"grammar":"Discurso referido y perspectiva","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Acceso a oportunidades"}'::jsonb),
('course-pt-es-b2-b2-unit-5', 'course-pt-es-b2', 'Tecnología y ética', 5, 'Expresa consecuencias, incertidumbres y criterios éticos sobre tecnología.', '{"grammar":"Relativas y cohesión","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Privacidad y responsabilidad"}'::jsonb),
('course-pt-es-b2-b2-unit-6', 'course-pt-es-b2', 'Economía y sostenibilidad', 6, 'Relaciona decisiones económicas, impactos ambientales y efectos a largo plazo.', '{"grammar":"Nominalización y registro","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, bienestar, hábito, consecuencia, residuo, consumo","activity":"Consumo y responsabilidad"}'::jsonb),
('course-pt-es-b2-b2-unit-7', 'course-pt-es-b2', 'Hipótesis y decisiones estratégicas', 7, 'Formula escenarios, anticipa consecuencias y propone planes alternativos.', '{"grammar":"Condición, hipótesis y alternativa","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, posibilidad, condición, consecuencia, meta, prioridad","activity":"Si las condiciones cambiaran"}'::jsonb),
('course-pt-es-c1-c1-unit-1', 'course-pt-es-c1', 'Retórica, registro y precisión', 1, 'Adapta el tono, organiza argumentos complejos y expresa grados de certeza con precisión.', '{"grammar":"Inversión informativa y énfasis","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una postura ante especialistas"}'::jsonb),
('course-pt-es-c1-c1-unit-2', 'course-pt-es-c1', 'Investigación y discurso académico', 2, 'Sintetiza fuentes, distingue datos de inferencias y señala límites metodológicos.', '{"grammar":"Evidencialidad y postura","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Presentar un hallazgo"}'::jsonb),
('course-pt-es-c1-c1-unit-3', 'course-pt-es-c1', 'Instituciones y políticas públicas', 3, 'Analiza decisiones institucionales y compara sus efectos previstos y observados.', '{"grammar":"Concesión y contraargumento","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, opinión, argumento, fuente, titular, reseña","activity":"Una audiencia pública"}'::jsonb),
('course-pt-es-c1-c1-unit-4', 'course-pt-es-c1', 'Negociación y mediación', 4, 'Facilita acuerdos, reformula posiciones y gestiona desacuerdos delicados.', '{"grammar":"Elipsis y reformulación","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Intereses detrás de las posturas"}'::jsonb),
('course-pt-es-c1-c1-unit-5', 'course-pt-es-c1', 'Lengua, cultura e interpretación', 5, 'Interpreta alusiones, elecciones de registro y perspectivas culturales sin generalizar.', '{"grammar":"Condensación sintáctica","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Humor, ironía y contexto"}'::jsonb),
('course-pt-es-c1-c1-unit-6', 'course-pt-es-c1', 'Desafíos globales y pensamiento sistémico', 6, 'Conecta causas, actores y efectos en problemas con múltiples escalas.', '{"grammar":"Marcadores y progresión temática","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, bienestar, hábito, consecuencia, residuo, consumo","activity":"Propuesta de cooperación"}'::jsonb),
('course-pt-es-c1-c1-unit-7', 'course-pt-es-c1', 'Síntesis y liderazgo', 7, 'Integra perspectivas, comunica decisiones y guía una conversación hacia resultados.', '{"grammar":"Síntesis, cautela y conclusión","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, posibilidad, condición, consecuencia, meta, prioridad","activity":"Informe para decidir"}'::jsonb),
('course-pt-es-c2-c2-unit-1', 'course-pt-es-c2', 'Estilo, voz y persuasión', 1, 'Elige recursos retóricos y estilísticos con control, sutileza y conciencia de audiencia.', '{"grammar":"Elección estilística y ritmo","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una voz propia"}'::jsonb),
('course-pt-es-c2-c2-unit-2', 'course-pt-es-c2', 'Lectura literaria e intertextualidad', 2, 'Interpreta capas de sentido, referencias y ambigüedades con apoyo textual.', '{"grammar":"Voz narrativa y focalización","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Una referencia transformada"}'::jsonb),
('course-pt-es-c2-c2-unit-3', 'course-pt-es-c2', 'Ambigüedad, ironía y subtexto', 3, 'Reconoce implicaturas y dobles sentidos y explica cómo dependen del contexto.', '{"grammar":"Implicatura, ironía y contexto","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, opinión, argumento, fuente, titular, reseña","activity":"Un silencio significativo"}'::jsonb),
('course-pt-es-c2-c2-unit-4', 'course-pt-es-c2', 'Síntesis de fuentes y conocimiento', 4, 'Integra fuentes heterogéneas sin borrar sus diferencias ni exagerar conclusiones.', '{"grammar":"Síntesis intertextual","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Una síntesis con matices"}'::jsonb),
('course-pt-es-c2-c2-unit-5', 'course-pt-es-c2', 'Humor, registro y variación', 5, 'Ajusta el registro y evalúa efectos sociales de humor, variedades y elecciones léxicas.', '{"grammar":"Registro, variedad y efecto social","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Variación y pertenencia"}'::jsonb),
('course-pt-es-c2-c2-unit-6', 'course-pt-es-c2', 'Dilemas públicos y deliberación', 6, 'Delibera sobre conflictos de valores, explicita supuestos y formula conclusiones provisionales.', '{"grammar":"Argumentación bajo incertidumbre","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, bienestar, hábito, consecuencia, residuo, consumo","activity":"Deliberar bajo incertidumbre"}'::jsonb),
('course-pt-es-c2-c2-unit-7', 'course-pt-es-c2', 'Proyecto final de maestría', 7, 'Produce una intervención extensa, coherente y matizada y responde con naturalidad a preguntas imprevistas.', '{"grammar":"Integración y defensa de una tesis","sounds":"Pratica a entonação de opinião e contraste, as vogais nasais e os conectores em grupos de sentido.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, posibilidad, condición, consecuencia, meta, prioridad","activity":"Una conferencia con tesis propia"}'::jsonb),
('course-fr-es-b2-b2-unit-1', 'course-fr-es-b2', 'Argumentar en público', 1, 'Construye una postura, aporta evidencia y responde a objeciones sin perder el hilo.', '{"grammar":"Subordinación para argumentar","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una decisión que divide opiniones"}'::jsonb),
('course-fr-es-b2-b2-unit-2', 'course-fr-es-b2', 'Comunicación profesional', 2, 'Participa con soltura en reuniones, presentaciones y negociaciones habituales.', '{"grammar":"Voz pasiva e impersonalidad","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Negociar condiciones"}'::jsonb),
('course-fr-es-b2-b2-unit-3', 'course-fr-es-b2', 'Cultura y análisis crítico', 3, 'Analiza obras, tendencias culturales y perspectivas diferentes con ejemplos.', '{"grammar":"Modalidad y grado de certeza","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, opinión, argumento, fuente, titular, reseña","activity":"Cultura en transformación"}'::jsonb),
('course-fr-es-b2-b2-unit-4', 'course-fr-es-b2', 'Sociedad e inclusión', 4, 'Explica cuestiones sociales complejas y compara posibles respuestas.', '{"grammar":"Discurso referido y perspectiva","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Acceso a oportunidades"}'::jsonb),
('course-fr-es-b2-b2-unit-5', 'course-fr-es-b2', 'Tecnología y ética', 5, 'Expresa consecuencias, incertidumbres y criterios éticos sobre tecnología.', '{"grammar":"Relativas y cohesión","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Privacidad y responsabilidad"}'::jsonb),
('course-fr-es-b2-b2-unit-6', 'course-fr-es-b2', 'Economía y sostenibilidad', 6, 'Relaciona decisiones económicas, impactos ambientales y efectos a largo plazo.', '{"grammar":"Nominalización y registro","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, bienestar, hábito, consecuencia, residuo, consumo","activity":"Consumo y responsabilidad"}'::jsonb),
('course-fr-es-b2-b2-unit-7', 'course-fr-es-b2', 'Hipótesis y decisiones estratégicas', 7, 'Formula escenarios, anticipa consecuencias y propone planes alternativos.', '{"grammar":"Condición, hipótesis y alternativa","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, posibilidad, condición, consecuencia, meta, prioridad","activity":"Si las condiciones cambiaran"}'::jsonb),
('course-fr-es-c1-c1-unit-1', 'course-fr-es-c1', 'Retórica, registro y precisión', 1, 'Adapta el tono, organiza argumentos complejos y expresa grados de certeza con precisión.', '{"grammar":"Inversión informativa y énfasis","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una postura ante especialistas"}'::jsonb),
('course-fr-es-c1-c1-unit-2', 'course-fr-es-c1', 'Investigación y discurso académico', 2, 'Sintetiza fuentes, distingue datos de inferencias y señala límites metodológicos.', '{"grammar":"Evidencialidad y postura","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Presentar un hallazgo"}'::jsonb),
('course-fr-es-c1-c1-unit-3', 'course-fr-es-c1', 'Instituciones y políticas públicas', 3, 'Analiza decisiones institucionales y compara sus efectos previstos y observados.', '{"grammar":"Concesión y contraargumento","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, opinión, argumento, fuente, titular, reseña","activity":"Una audiencia pública"}'::jsonb),
('course-fr-es-c1-c1-unit-4', 'course-fr-es-c1', 'Negociación y mediación', 4, 'Facilita acuerdos, reformula posiciones y gestiona desacuerdos delicados.', '{"grammar":"Elipsis y reformulación","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Intereses detrás de las posturas"}'::jsonb),
('course-fr-es-c1-c1-unit-5', 'course-fr-es-c1', 'Lengua, cultura e interpretación', 5, 'Interpreta alusiones, elecciones de registro y perspectivas culturales sin generalizar.', '{"grammar":"Condensación sintáctica","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Humor, ironía y contexto"}'::jsonb),
('course-fr-es-c1-c1-unit-6', 'course-fr-es-c1', 'Desafíos globales y pensamiento sistémico', 6, 'Conecta causas, actores y efectos en problemas con múltiples escalas.', '{"grammar":"Marcadores y progresión temática","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, bienestar, hábito, consecuencia, residuo, consumo","activity":"Propuesta de cooperación"}'::jsonb),
('course-fr-es-c1-c1-unit-7', 'course-fr-es-c1', 'Síntesis y liderazgo', 7, 'Integra perspectivas, comunica decisiones y guía una conversación hacia resultados.', '{"grammar":"Síntesis, cautela y conclusión","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, posibilidad, condición, consecuencia, meta, prioridad","activity":"Informe para decidir"}'::jsonb),
('course-fr-es-c2-c2-unit-1', 'course-fr-es-c2', 'Estilo, voz y persuasión', 1, 'Elige recursos retóricos y estilísticos con control, sutileza y conciencia de audiencia.', '{"grammar":"Elección estilística y ritmo","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una voz propia"}'::jsonb),
('course-fr-es-c2-c2-unit-2', 'course-fr-es-c2', 'Lectura literaria e intertextualidad', 2, 'Interpreta capas de sentido, referencias y ambigüedades con apoyo textual.', '{"grammar":"Voz narrativa y focalización","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Una referencia transformada"}'::jsonb),
('course-fr-es-c2-c2-unit-3', 'course-fr-es-c2', 'Ambigüedad, ironía y subtexto', 3, 'Reconoce implicaturas y dobles sentidos y explica cómo dependen del contexto.', '{"grammar":"Implicatura, ironía y contexto","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, opinión, argumento, fuente, titular, reseña","activity":"Un silencio significativo"}'::jsonb),
('course-fr-es-c2-c2-unit-4', 'course-fr-es-c2', 'Síntesis de fuentes y conocimiento', 4, 'Integra fuentes heterogéneas sin borrar sus diferencias ni exagerar conclusiones.', '{"grammar":"Síntesis intertextual","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Una síntesis con matices"}'::jsonb),
('course-fr-es-c2-c2-unit-5', 'course-fr-es-c2', 'Humor, registro y variación', 5, 'Ajusta el registro y evalúa efectos sociales de humor, variedades y elecciones léxicas.', '{"grammar":"Registro, variedad y efecto social","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Variación y pertenencia"}'::jsonb),
('course-fr-es-c2-c2-unit-6', 'course-fr-es-c2', 'Dilemas públicos y deliberación', 6, 'Delibera sobre conflictos de valores, explicita supuestos y formula conclusiones provisionales.', '{"grammar":"Argumentación bajo incertidumbre","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, bienestar, hábito, consecuencia, residuo, consumo","activity":"Deliberar bajo incertidumbre"}'::jsonb),
('course-fr-es-c2-c2-unit-7', 'course-fr-es-c2', 'Proyecto final de maestría', 7, 'Produce una intervención extensa, coherente y matizada y responde con naturalidad a preguntas imprevistas.', '{"grammar":"Integración y defensa de una tesis","sounds":"Travaille l''accent de groupe, les liaisons et l''intonation pour nuancer un avis et présenter une hypothèse.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, posibilidad, condición, consecuencia, meta, prioridad","activity":"Una conferencia con tesis propia"}'::jsonb),
('course-de-es-b2-b2-unit-1', 'course-de-es-b2', 'Argumentar en público', 1, 'Construye una postura, aporta evidencia y responde a objeciones sin perder el hilo.', '{"grammar":"Subordinación para argumentar","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una decisión que divide opiniones"}'::jsonb),
('course-de-es-b2-b2-unit-2', 'course-de-es-b2', 'Comunicación profesional', 2, 'Participa con soltura en reuniones, presentaciones y negociaciones habituales.', '{"grammar":"Voz pasiva e impersonalidad","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Negociar condiciones"}'::jsonb),
('course-de-es-b2-b2-unit-3', 'course-de-es-b2', 'Cultura y análisis crítico', 3, 'Analiza obras, tendencias culturales y perspectivas diferentes con ejemplos.', '{"grammar":"Modalidad y grado de certeza","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, opinión, argumento, fuente, titular, reseña","activity":"Cultura en transformación"}'::jsonb),
('course-de-es-b2-b2-unit-4', 'course-de-es-b2', 'Sociedad e inclusión', 4, 'Explica cuestiones sociales complejas y compara posibles respuestas.', '{"grammar":"Discurso referido y perspectiva","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Acceso a oportunidades"}'::jsonb),
('course-de-es-b2-b2-unit-5', 'course-de-es-b2', 'Tecnología y ética', 5, 'Expresa consecuencias, incertidumbres y criterios éticos sobre tecnología.', '{"grammar":"Relativas y cohesión","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Privacidad y responsabilidad"}'::jsonb),
('course-de-es-b2-b2-unit-6', 'course-de-es-b2', 'Economía y sostenibilidad', 6, 'Relaciona decisiones económicas, impactos ambientales y efectos a largo plazo.', '{"grammar":"Nominalización y registro","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, bienestar, hábito, consecuencia, residuo, consumo","activity":"Consumo y responsabilidad"}'::jsonb),
('course-de-es-b2-b2-unit-7', 'course-de-es-b2', 'Hipótesis y decisiones estratégicas', 7, 'Formula escenarios, anticipa consecuencias y propone planes alternativos.', '{"grammar":"Condición, hipótesis y alternativa","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, posibilidad, condición, consecuencia, meta, prioridad","activity":"Si las condiciones cambiaran"}'::jsonb),
('course-de-es-c1-c1-unit-1', 'course-de-es-c1', 'Retórica, registro y precisión', 1, 'Adapta el tono, organiza argumentos complejos y expresa grados de certeza con precisión.', '{"grammar":"Inversión informativa y énfasis","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una postura ante especialistas"}'::jsonb),
('course-de-es-c1-c1-unit-2', 'course-de-es-c1', 'Investigación y discurso académico', 2, 'Sintetiza fuentes, distingue datos de inferencias y señala límites metodológicos.', '{"grammar":"Evidencialidad y postura","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Presentar un hallazgo"}'::jsonb),
('course-de-es-c1-c1-unit-3', 'course-de-es-c1', 'Instituciones y políticas públicas', 3, 'Analiza decisiones institucionales y compara sus efectos previstos y observados.', '{"grammar":"Concesión y contraargumento","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, opinión, argumento, fuente, titular, reseña","activity":"Una audiencia pública"}'::jsonb),
('course-de-es-c1-c1-unit-4', 'course-de-es-c1', 'Negociación y mediación', 4, 'Facilita acuerdos, reformula posiciones y gestiona desacuerdos delicados.', '{"grammar":"Elipsis y reformulación","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Intereses detrás de las posturas"}'::jsonb),
('course-de-es-c1-c1-unit-5', 'course-de-es-c1', 'Lengua, cultura e interpretación', 5, 'Interpreta alusiones, elecciones de registro y perspectivas culturales sin generalizar.', '{"grammar":"Condensación sintáctica","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Humor, ironía y contexto"}'::jsonb),
('course-de-es-c1-c1-unit-6', 'course-de-es-c1', 'Desafíos globales y pensamiento sistémico', 6, 'Conecta causas, actores y efectos en problemas con múltiples escalas.', '{"grammar":"Marcadores y progresión temática","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, bienestar, hábito, consecuencia, residuo, consumo","activity":"Propuesta de cooperación"}'::jsonb),
('course-de-es-c1-c1-unit-7', 'course-de-es-c1', 'Síntesis y liderazgo', 7, 'Integra perspectivas, comunica decisiones y guía una conversación hacia resultados.', '{"grammar":"Síntesis, cautela y conclusión","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, posibilidad, condición, consecuencia, meta, prioridad","activity":"Informe para decidir"}'::jsonb),
('course-de-es-c2-c2-unit-1', 'course-de-es-c2', 'Estilo, voz y persuasión', 1, 'Elige recursos retóricos y estilísticos con control, sutileza y conciencia de audiencia.', '{"grammar":"Elección estilística y ritmo","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una voz propia"}'::jsonb),
('course-de-es-c2-c2-unit-2', 'course-de-es-c2', 'Lectura literaria e intertextualidad', 2, 'Interpreta capas de sentido, referencias y ambigüedades con apoyo textual.', '{"grammar":"Voz narrativa y focalización","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Una referencia transformada"}'::jsonb),
('course-de-es-c2-c2-unit-3', 'course-de-es-c2', 'Ambigüedad, ironía y subtexto', 3, 'Reconoce implicaturas y dobles sentidos y explica cómo dependen del contexto.', '{"grammar":"Implicatura, ironía y contexto","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, opinión, argumento, fuente, titular, reseña","activity":"Un silencio significativo"}'::jsonb),
('course-de-es-c2-c2-unit-4', 'course-de-es-c2', 'Síntesis de fuentes y conocimiento', 4, 'Integra fuentes heterogéneas sin borrar sus diferencias ni exagerar conclusiones.', '{"grammar":"Síntesis intertextual","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Una síntesis con matices"}'::jsonb),
('course-de-es-c2-c2-unit-5', 'course-de-es-c2', 'Humor, registro y variación', 5, 'Ajusta el registro y evalúa efectos sociales de humor, variedades y elecciones léxicas.', '{"grammar":"Registro, variedad y efecto social","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Variación y pertenencia"}'::jsonb),
('course-de-es-c2-c2-unit-6', 'course-de-es-c2', 'Dilemas públicos y deliberación', 6, 'Delibera sobre conflictos de valores, explicita supuestos y formula conclusiones provisionales.', '{"grammar":"Argumentación bajo incertidumbre","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, bienestar, hábito, consecuencia, residuo, consumo","activity":"Deliberar bajo incertidumbre"}'::jsonb),
('course-de-es-c2-c2-unit-7', 'course-de-es-c2', 'Proyecto final de maestría', 7, 'Produce una intervención extensa, coherente y matizada y responde con naturalidad a preguntas imprevistas.', '{"grammar":"Integración y defensa de una tesis","sounds":"Übe Satzakzent und Nebensatzmelodie; achte auf Verbendstellung, Vokallänge und Konnektoren.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, posibilidad, condición, consecuencia, meta, prioridad","activity":"Una conferencia con tesis propia"}'::jsonb),
('course-zh-es-b2-b2-unit-1', 'course-zh-es-b2', 'Argumentar en público', 1, 'Construye una postura, aporta evidencia y responde a objeciones sin perder el hilo.', '{"grammar":"Subordinación para argumentar","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una decisión que divide opiniones"}'::jsonb),
('course-zh-es-b2-b2-unit-2', 'course-zh-es-b2', 'Comunicación profesional', 2, 'Participa con soltura en reuniones, presentaciones y negociaciones habituales.', '{"grammar":"Voz pasiva e impersonalidad","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Negociar condiciones"}'::jsonb),
('course-zh-es-b2-b2-unit-3', 'course-zh-es-b2', 'Cultura y análisis crítico', 3, 'Analiza obras, tendencias culturales y perspectivas diferentes con ejemplos.', '{"grammar":"Modalidad y grado de certeza","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, opinión, argumento, fuente, titular, reseña","activity":"Cultura en transformación"}'::jsonb),
('course-zh-es-b2-b2-unit-4', 'course-zh-es-b2', 'Sociedad e inclusión', 4, 'Explica cuestiones sociales complejas y compara posibles respuestas.', '{"grammar":"Discurso referido y perspectiva","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Acceso a oportunidades"}'::jsonb),
('course-zh-es-b2-b2-unit-5', 'course-zh-es-b2', 'Tecnología y ética', 5, 'Expresa consecuencias, incertidumbres y criterios éticos sobre tecnología.', '{"grammar":"Relativas y cohesión","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Privacidad y responsabilidad"}'::jsonb),
('course-zh-es-b2-b2-unit-6', 'course-zh-es-b2', 'Economía y sostenibilidad', 6, 'Relaciona decisiones económicas, impactos ambientales y efectos a largo plazo.', '{"grammar":"Nominalización y registro","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, bienestar, hábito, consecuencia, residuo, consumo","activity":"Consumo y responsabilidad"}'::jsonb),
('course-zh-es-b2-b2-unit-7', 'course-zh-es-b2', 'Hipótesis y decisiones estratégicas', 7, 'Formula escenarios, anticipa consecuencias y propone planes alternativos.', '{"grammar":"Condición, hipótesis y alternativa","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, posibilidad, condición, consecuencia, meta, prioridad","activity":"Si las condiciones cambiaran"}'::jsonb),
('course-zh-es-c1-c1-unit-1', 'course-zh-es-c1', 'Retórica, registro y precisión', 1, 'Adapta el tono, organiza argumentos complejos y expresa grados de certeza con precisión.', '{"grammar":"Inversión informativa y énfasis","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una postura ante especialistas"}'::jsonb),
('course-zh-es-c1-c1-unit-2', 'course-zh-es-c1', 'Investigación y discurso académico', 2, 'Sintetiza fuentes, distingue datos de inferencias y señala límites metodológicos.', '{"grammar":"Evidencialidad y postura","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Presentar un hallazgo"}'::jsonb),
('course-zh-es-c1-c1-unit-3', 'course-zh-es-c1', 'Instituciones y políticas públicas', 3, 'Analiza decisiones institucionales y compara sus efectos previstos y observados.', '{"grammar":"Concesión y contraargumento","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, opinión, argumento, fuente, titular, reseña","activity":"Una audiencia pública"}'::jsonb),
('course-zh-es-c1-c1-unit-4', 'course-zh-es-c1', 'Negociación y mediación', 4, 'Facilita acuerdos, reformula posiciones y gestiona desacuerdos delicados.', '{"grammar":"Elipsis y reformulación","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Intereses detrás de las posturas"}'::jsonb),
('course-zh-es-c1-c1-unit-5', 'course-zh-es-c1', 'Lengua, cultura e interpretación', 5, 'Interpreta alusiones, elecciones de registro y perspectivas culturales sin generalizar.', '{"grammar":"Condensación sintáctica","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Humor, ironía y contexto"}'::jsonb),
('course-zh-es-c1-c1-unit-6', 'course-zh-es-c1', 'Desafíos globales y pensamiento sistémico', 6, 'Conecta causas, actores y efectos en problemas con múltiples escalas.', '{"grammar":"Marcadores y progresión temática","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, bienestar, hábito, consecuencia, residuo, consumo","activity":"Propuesta de cooperación"}'::jsonb),
('course-zh-es-c1-c1-unit-7', 'course-zh-es-c1', 'Síntesis y liderazgo', 7, 'Integra perspectivas, comunica decisiones y guía una conversación hacia resultados.', '{"grammar":"Síntesis, cautela y conclusión","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, posibilidad, condición, consecuencia, meta, prioridad","activity":"Informe para decidir"}'::jsonb),
('course-zh-es-c2-c2-unit-1', 'course-zh-es-c2', 'Estilo, voz y persuasión', 1, 'Elige recursos retóricos y estilísticos con control, sutileza y conciencia de audiencia.', '{"grammar":"Elección estilística y ritmo","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una voz propia"}'::jsonb),
('course-zh-es-c2-c2-unit-2', 'course-zh-es-c2', 'Lectura literaria e intertextualidad', 2, 'Interpreta capas de sentido, referencias y ambigüedades con apoyo textual.', '{"grammar":"Voz narrativa y focalización","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Una referencia transformada"}'::jsonb),
('course-zh-es-c2-c2-unit-3', 'course-zh-es-c2', 'Ambigüedad, ironía y subtexto', 3, 'Reconoce implicaturas y dobles sentidos y explica cómo dependen del contexto.', '{"grammar":"Implicatura, ironía y contexto","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, opinión, argumento, fuente, titular, reseña","activity":"Un silencio significativo"}'::jsonb),
('course-zh-es-c2-c2-unit-4', 'course-zh-es-c2', 'Síntesis de fuentes y conocimiento', 4, 'Integra fuentes heterogéneas sin borrar sus diferencias ni exagerar conclusiones.', '{"grammar":"Síntesis intertextual","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Una síntesis con matices"}'::jsonb),
('course-zh-es-c2-c2-unit-5', 'course-zh-es-c2', 'Humor, registro y variación', 5, 'Ajusta el registro y evalúa efectos sociales de humor, variedades y elecciones léxicas.', '{"grammar":"Registro, variedad y efecto social","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Variación y pertenencia"}'::jsonb),
('course-zh-es-c2-c2-unit-6', 'course-zh-es-c2', 'Dilemas públicos y deliberación', 6, 'Delibera sobre conflictos de valores, explicita supuestos y formula conclusiones provisionales.', '{"grammar":"Argumentación bajo incertidumbre","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, bienestar, hábito, consecuencia, residuo, consumo","activity":"Deliberar bajo incertidumbre"}'::jsonb),
('course-zh-es-c2-c2-unit-7', 'course-zh-es-c2', 'Proyecto final de maestría', 7, 'Produce una intervención extensa, coherente y matizada y responde con naturalidad a preguntas imprevistas.', '{"grammar":"Integración y defensa de una tesis","sounds":"Practica los tonos dentro de conectores y frases largas; separa los grupos de sentido sin añadir pausas palabra por palabra.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, posibilidad, condición, consecuencia, meta, prioridad","activity":"Una conferencia con tesis propia"}'::jsonb),
('course-ja-es-b2-b2-unit-1', 'course-ja-es-b2', 'Argumentar en público', 1, 'Construye una postura, aporta evidencia y responde a objeciones sin perder el hilo.', '{"grammar":"Subordinación para argumentar","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una decisión que divide opiniones"}'::jsonb),
('course-ja-es-b2-b2-unit-2', 'course-ja-es-b2', 'Comunicación profesional', 2, 'Participa con soltura en reuniones, presentaciones y negociaciones habituales.', '{"grammar":"Voz pasiva e impersonalidad","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Negociar condiciones"}'::jsonb),
('course-ja-es-b2-b2-unit-3', 'course-ja-es-b2', 'Cultura y análisis crítico', 3, 'Analiza obras, tendencias culturales y perspectivas diferentes con ejemplos.', '{"grammar":"Modalidad y grado de certeza","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, opinión, argumento, fuente, titular, reseña","activity":"Cultura en transformación"}'::jsonb),
('course-ja-es-b2-b2-unit-4', 'course-ja-es-b2', 'Sociedad e inclusión', 4, 'Explica cuestiones sociales complejas y compara posibles respuestas.', '{"grammar":"Discurso referido y perspectiva","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Acceso a oportunidades"}'::jsonb),
('course-ja-es-b2-b2-unit-5', 'course-ja-es-b2', 'Tecnología y ética', 5, 'Expresa consecuencias, incertidumbres y criterios éticos sobre tecnología.', '{"grammar":"Relativas y cohesión","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Privacidad y responsabilidad"}'::jsonb),
('course-ja-es-b2-b2-unit-6', 'course-ja-es-b2', 'Economía y sostenibilidad', 6, 'Relaciona decisiones económicas, impactos ambientales y efectos a largo plazo.', '{"grammar":"Nominalización y registro","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, bienestar, hábito, consecuencia, residuo, consumo","activity":"Consumo y responsabilidad"}'::jsonb),
('course-ja-es-b2-b2-unit-7', 'course-ja-es-b2', 'Hipótesis y decisiones estratégicas', 7, 'Formula escenarios, anticipa consecuencias y propone planes alternativos.', '{"grammar":"Condición, hipótesis y alternativa","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, posibilidad, condición, consecuencia, meta, prioridad","activity":"Si las condiciones cambiaran"}'::jsonb),
('course-ja-es-c1-c1-unit-1', 'course-ja-es-c1', 'Retórica, registro y precisión', 1, 'Adapta el tono, organiza argumentos complejos y expresa grados de certeza con precisión.', '{"grammar":"Inversión informativa y énfasis","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una postura ante especialistas"}'::jsonb),
('course-ja-es-c1-c1-unit-2', 'course-ja-es-c1', 'Investigación y discurso académico', 2, 'Sintetiza fuentes, distingue datos de inferencias y señala límites metodológicos.', '{"grammar":"Evidencialidad y postura","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Presentar un hallazgo"}'::jsonb),
('course-ja-es-c1-c1-unit-3', 'course-ja-es-c1', 'Instituciones y políticas públicas', 3, 'Analiza decisiones institucionales y compara sus efectos previstos y observados.', '{"grammar":"Concesión y contraargumento","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, opinión, argumento, fuente, titular, reseña","activity":"Una audiencia pública"}'::jsonb),
('course-ja-es-c1-c1-unit-4', 'course-ja-es-c1', 'Negociación y mediación', 4, 'Facilita acuerdos, reformula posiciones y gestiona desacuerdos delicados.', '{"grammar":"Elipsis y reformulación","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Intereses detrás de las posturas"}'::jsonb),
('course-ja-es-c1-c1-unit-5', 'course-ja-es-c1', 'Lengua, cultura e interpretación', 5, 'Interpreta alusiones, elecciones de registro y perspectivas culturales sin generalizar.', '{"grammar":"Condensación sintáctica","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Humor, ironía y contexto"}'::jsonb),
('course-ja-es-c1-c1-unit-6', 'course-ja-es-c1', 'Desafíos globales y pensamiento sistémico', 6, 'Conecta causas, actores y efectos en problemas con múltiples escalas.', '{"grammar":"Marcadores y progresión temática","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, bienestar, hábito, consecuencia, residuo, consumo","activity":"Propuesta de cooperación"}'::jsonb),
('course-ja-es-c1-c1-unit-7', 'course-ja-es-c1', 'Síntesis y liderazgo', 7, 'Integra perspectivas, comunica decisiones y guía una conversación hacia resultados.', '{"grammar":"Síntesis, cautela y conclusión","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, posibilidad, condición, consecuencia, meta, prioridad","activity":"Informe para decidir"}'::jsonb),
('course-ja-es-c2-c2-unit-1', 'course-ja-es-c2', 'Estilo, voz y persuasión', 1, 'Elige recursos retóricos y estilísticos con control, sutileza y conciencia de audiencia.', '{"grammar":"Elección estilística y ritmo","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una voz propia"}'::jsonb),
('course-ja-es-c2-c2-unit-2', 'course-ja-es-c2', 'Lectura literaria e intertextualidad', 2, 'Interpreta capas de sentido, referencias y ambigüedades con apoyo textual.', '{"grammar":"Voz narrativa y focalización","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Una referencia transformada"}'::jsonb),
('course-ja-es-c2-c2-unit-3', 'course-ja-es-c2', 'Ambigüedad, ironía y subtexto', 3, 'Reconoce implicaturas y dobles sentidos y explica cómo dependen del contexto.', '{"grammar":"Implicatura, ironía y contexto","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, opinión, argumento, fuente, titular, reseña","activity":"Un silencio significativo"}'::jsonb),
('course-ja-es-c2-c2-unit-4', 'course-ja-es-c2', 'Síntesis de fuentes y conocimiento', 4, 'Integra fuentes heterogéneas sin borrar sus diferencias ni exagerar conclusiones.', '{"grammar":"Síntesis intertextual","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Una síntesis con matices"}'::jsonb),
('course-ja-es-c2-c2-unit-5', 'course-ja-es-c2', 'Humor, registro y variación', 5, 'Ajusta el registro y evalúa efectos sociales de humor, variedades y elecciones léxicas.', '{"grammar":"Registro, variedad y efecto social","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Variación y pertenencia"}'::jsonb),
('course-ja-es-c2-c2-unit-6', 'course-ja-es-c2', 'Dilemas públicos y deliberación', 6, 'Delibera sobre conflictos de valores, explicita supuestos y formula conclusiones provisionales.', '{"grammar":"Argumentación bajo incertidumbre","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, bienestar, hábito, consecuencia, residuo, consumo","activity":"Deliberar bajo incertidumbre"}'::jsonb),
('course-ja-es-c2-c2-unit-7', 'course-ja-es-c2', 'Proyecto final de maestría', 7, 'Produce una intervención extensa, coherente y matizada y responde con naturalidad a preguntas imprevistas.', '{"grammar":"Integración y defensa de una tesis","sounds":"Practica grupos de sentido, duración moraica y entonación al explicar razones, contrastes y posibilidades.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, posibilidad, condición, consecuencia, meta, prioridad","activity":"Una conferencia con tesis propia"}'::jsonb),
('course-ar-es-b2-b2-unit-1', 'course-ar-es-b2', 'Argumentar en público', 1, 'Construye una postura, aporta evidencia y responde a objeciones sin perder el hilo.', '{"grammar":"Subordinación para argumentar","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una decisión que divide opiniones"}'::jsonb),
('course-ar-es-b2-b2-unit-2', 'course-ar-es-b2', 'Comunicación profesional', 2, 'Participa con soltura en reuniones, presentaciones y negociaciones habituales.', '{"grammar":"Voz pasiva e impersonalidad","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Negociar condiciones"}'::jsonb),
('course-ar-es-b2-b2-unit-3', 'course-ar-es-b2', 'Cultura y análisis crítico', 3, 'Analiza obras, tendencias culturales y perspectivas diferentes con ejemplos.', '{"grammar":"Modalidad y grado de certeza","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, opinión, argumento, fuente, titular, reseña","activity":"Cultura en transformación"}'::jsonb),
('course-ar-es-b2-b2-unit-4', 'course-ar-es-b2', 'Sociedad e inclusión', 4, 'Explica cuestiones sociales complejas y compara posibles respuestas.', '{"grammar":"Discurso referido y perspectiva","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Acceso a oportunidades"}'::jsonb),
('course-ar-es-b2-b2-unit-5', 'course-ar-es-b2', 'Tecnología y ética', 5, 'Expresa consecuencias, incertidumbres y criterios éticos sobre tecnología.', '{"grammar":"Relativas y cohesión","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Privacidad y responsabilidad"}'::jsonb),
('course-ar-es-b2-b2-unit-6', 'course-ar-es-b2', 'Economía y sostenibilidad', 6, 'Relaciona decisiones económicas, impactos ambientales y efectos a largo plazo.', '{"grammar":"Nominalización y registro","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, bienestar, hábito, consecuencia, residuo, consumo","activity":"Consumo y responsabilidad"}'::jsonb),
('course-ar-es-b2-b2-unit-7', 'course-ar-es-b2', 'Hipótesis y decisiones estratégicas', 7, 'Formula escenarios, anticipa consecuencias y propone planes alternativos.', '{"grammar":"Condición, hipótesis y alternativa","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, posibilidad, condición, consecuencia, meta, prioridad","activity":"Si las condiciones cambiaran"}'::jsonb),
('course-ar-es-c1-c1-unit-1', 'course-ar-es-c1', 'Retórica, registro y precisión', 1, 'Adapta el tono, organiza argumentos complejos y expresa grados de certeza con precisión.', '{"grammar":"Inversión informativa y énfasis","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una postura ante especialistas"}'::jsonb),
('course-ar-es-c1-c1-unit-2', 'course-ar-es-c1', 'Investigación y discurso académico', 2, 'Sintetiza fuentes, distingue datos de inferencias y señala límites metodológicos.', '{"grammar":"Evidencialidad y postura","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Presentar un hallazgo"}'::jsonb),
('course-ar-es-c1-c1-unit-3', 'course-ar-es-c1', 'Instituciones y políticas públicas', 3, 'Analiza decisiones institucionales y compara sus efectos previstos y observados.', '{"grammar":"Concesión y contraargumento","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, opinión, argumento, fuente, titular, reseña","activity":"Una audiencia pública"}'::jsonb),
('course-ar-es-c1-c1-unit-4', 'course-ar-es-c1', 'Negociación y mediación', 4, 'Facilita acuerdos, reformula posiciones y gestiona desacuerdos delicados.', '{"grammar":"Elipsis y reformulación","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Intereses detrás de las posturas"}'::jsonb),
('course-ar-es-c1-c1-unit-5', 'course-ar-es-c1', 'Lengua, cultura e interpretación', 5, 'Interpreta alusiones, elecciones de registro y perspectivas culturales sin generalizar.', '{"grammar":"Condensación sintáctica","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Humor, ironía y contexto"}'::jsonb),
('course-ar-es-c1-c1-unit-6', 'course-ar-es-c1', 'Desafíos globales y pensamiento sistémico', 6, 'Conecta causas, actores y efectos en problemas con múltiples escalas.', '{"grammar":"Marcadores y progresión temática","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, bienestar, hábito, consecuencia, residuo, consumo","activity":"Propuesta de cooperación"}'::jsonb),
('course-ar-es-c1-c1-unit-7', 'course-ar-es-c1', 'Síntesis y liderazgo', 7, 'Integra perspectivas, comunica decisiones y guía una conversación hacia resultados.', '{"grammar":"Síntesis, cautela y conclusión","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, posibilidad, condición, consecuencia, meta, prioridad","activity":"Informe para decidir"}'::jsonb),
('course-ar-es-c2-c2-unit-1', 'course-ar-es-c2', 'Estilo, voz y persuasión', 1, 'Elige recursos retóricos y estilísticos con control, sutileza y conciencia de audiencia.', '{"grammar":"Elección estilística y ritmo","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una voz propia"}'::jsonb),
('course-ar-es-c2-c2-unit-2', 'course-ar-es-c2', 'Lectura literaria e intertextualidad', 2, 'Interpreta capas de sentido, referencias y ambigüedades con apoyo textual.', '{"grammar":"Voz narrativa y focalización","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Una referencia transformada"}'::jsonb),
('course-ar-es-c2-c2-unit-3', 'course-ar-es-c2', 'Ambigüedad, ironía y subtexto', 3, 'Reconoce implicaturas y dobles sentidos y explica cómo dependen del contexto.', '{"grammar":"Implicatura, ironía y contexto","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, opinión, argumento, fuente, titular, reseña","activity":"Un silencio significativo"}'::jsonb),
('course-ar-es-c2-c2-unit-4', 'course-ar-es-c2', 'Síntesis de fuentes y conocimiento', 4, 'Integra fuentes heterogéneas sin borrar sus diferencias ni exagerar conclusiones.', '{"grammar":"Síntesis intertextual","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Una síntesis con matices"}'::jsonb),
('course-ar-es-c2-c2-unit-5', 'course-ar-es-c2', 'Humor, registro y variación', 5, 'Ajusta el registro y evalúa efectos sociales de humor, variedades y elecciones léxicas.', '{"grammar":"Registro, variedad y efecto social","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Variación y pertenencia"}'::jsonb),
('course-ar-es-c2-c2-unit-6', 'course-ar-es-c2', 'Dilemas públicos y deliberación', 6, 'Delibera sobre conflictos de valores, explicita supuestos y formula conclusiones provisionales.', '{"grammar":"Argumentación bajo incertidumbre","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, bienestar, hábito, consecuencia, residuo, consumo","activity":"Deliberar bajo incertidumbre"}'::jsonb),
('course-ar-es-c2-c2-unit-7', 'course-ar-es-c2', 'Proyecto final de maestría', 7, 'Produce una intervención extensa, coherente y matizada y responde con naturalidad a preguntas imprevistas.', '{"grammar":"Integración y defensa de una tesis","sounds":"Practica pausas de sentido y el contraste entre conectores; mantén clara la concordancia de género y número.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, posibilidad, condición, consecuencia, meta, prioridad","activity":"Una conferencia con tesis propia"}'::jsonb),
('course-hi-es-b2-b2-unit-1', 'course-hi-es-b2', 'Argumentar en público', 1, 'Construye una postura, aporta evidencia y responde a objeciones sin perder el hilo.', '{"grammar":"Subordinación para argumentar","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una decisión que divide opiniones"}'::jsonb),
('course-hi-es-b2-b2-unit-2', 'course-hi-es-b2', 'Comunicación profesional', 2, 'Participa con soltura en reuniones, presentaciones y negociaciones habituales.', '{"grammar":"Voz pasiva e impersonalidad","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Negociar condiciones"}'::jsonb),
('course-hi-es-b2-b2-unit-3', 'course-hi-es-b2', 'Cultura y análisis crítico', 3, 'Analiza obras, tendencias culturales y perspectivas diferentes con ejemplos.', '{"grammar":"Modalidad y grado de certeza","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, opinión, argumento, fuente, titular, reseña","activity":"Cultura en transformación"}'::jsonb),
('course-hi-es-b2-b2-unit-4', 'course-hi-es-b2', 'Sociedad e inclusión', 4, 'Explica cuestiones sociales complejas y compara posibles respuestas.', '{"grammar":"Discurso referido y perspectiva","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Acceso a oportunidades"}'::jsonb),
('course-hi-es-b2-b2-unit-5', 'course-hi-es-b2', 'Tecnología y ética', 5, 'Expresa consecuencias, incertidumbres y criterios éticos sobre tecnología.', '{"grammar":"Relativas y cohesión","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Privacidad y responsabilidad"}'::jsonb),
('course-hi-es-b2-b2-unit-6', 'course-hi-es-b2', 'Economía y sostenibilidad', 6, 'Relaciona decisiones económicas, impactos ambientales y efectos a largo plazo.', '{"grammar":"Nominalización y registro","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, bienestar, hábito, consecuencia, residuo, consumo","activity":"Consumo y responsabilidad"}'::jsonb),
('course-hi-es-b2-b2-unit-7', 'course-hi-es-b2', 'Hipótesis y decisiones estratégicas', 7, 'Formula escenarios, anticipa consecuencias y propone planes alternativos.', '{"grammar":"Condición, hipótesis y alternativa","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"evidencia, supuesto, contraargumento, implicación, viable, equilibrio, fiable, gradual, reconocer, a largo plazo, posibilidad, condición, consecuencia, meta, prioridad","activity":"Si las condiciones cambiaran"}'::jsonb),
('course-hi-es-c1-c1-unit-1', 'course-hi-es-c1', 'Retórica, registro y precisión', 1, 'Adapta el tono, organiza argumentos complejos y expresa grados de certeza con precisión.', '{"grammar":"Inversión informativa y énfasis","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una postura ante especialistas"}'::jsonb),
('course-hi-es-c1-c1-unit-2', 'course-hi-es-c1', 'Investigación y discurso académico', 2, 'Sintetiza fuentes, distingue datos de inferencias y señala límites metodológicos.', '{"grammar":"Evidencialidad y postura","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Presentar un hallazgo"}'::jsonb),
('course-hi-es-c1-c1-unit-3', 'course-hi-es-c1', 'Instituciones y políticas públicas', 3, 'Analiza decisiones institucionales y compara sus efectos previstos y observados.', '{"grammar":"Concesión y contraargumento","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, opinión, argumento, fuente, titular, reseña","activity":"Una audiencia pública"}'::jsonb),
('course-hi-es-c1-c1-unit-4', 'course-hi-es-c1', 'Negociación y mediación', 4, 'Facilita acuerdos, reformula posiciones y gestiona desacuerdos delicados.', '{"grammar":"Elipsis y reformulación","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Intereses detrás de las posturas"}'::jsonb),
('course-hi-es-c1-c1-unit-5', 'course-hi-es-c1', 'Lengua, cultura e interpretación', 5, 'Interpreta alusiones, elecciones de registro y perspectivas culturales sin generalizar.', '{"grammar":"Condensación sintáctica","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Humor, ironía y contexto"}'::jsonb),
('course-hi-es-c1-c1-unit-6', 'course-hi-es-c1', 'Desafíos globales y pensamiento sistémico', 6, 'Conecta causas, actores y efectos en problemas con múltiples escalas.', '{"grammar":"Marcadores y progresión temática","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, bienestar, hábito, consecuencia, residuo, consumo","activity":"Propuesta de cooperación"}'::jsonb),
('course-hi-es-c1-c1-unit-7', 'course-hi-es-c1', 'Síntesis y liderazgo', 7, 'Integra perspectivas, comunica decisiones y guía una conversación hacia resultados.', '{"grammar":"Síntesis, cautela y conclusión","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"matiz, premisa, corroborar, debilitar, alcance, convincente, no obstante, distinguir, fundamentar, salvedad, posibilidad, condición, consecuencia, meta, prioridad","activity":"Informe para decidir"}'::jsonb),
('course-hi-es-c2-c2-unit-1', 'course-hi-es-c2', 'Estilo, voz y persuasión', 1, 'Elige recursos retóricos y estilísticos con control, sutileza y conciencia de audiencia.', '{"grammar":"Elección estilística y ritmo","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, experiencia, acontecimiento, recuerdo, decisión, por casualidad","activity":"Una voz propia"}'::jsonb),
('course-hi-es-c2-c2-unit-2', 'course-hi-es-c2', 'Lectura literaria e intertextualidad', 2, 'Interpreta capas de sentido, referencias y ambigüedades con apoyo textual.', '{"grammar":"Voz narrativa y focalización","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, conexión, retraso, reembolso, alternativa, alojamiento","activity":"Una referencia transformada"}'::jsonb),
('course-hi-es-c2-c2-unit-3', 'course-hi-es-c2', 'Ambigüedad, ironía y subtexto', 3, 'Reconoce implicaturas y dobles sentidos y explica cómo dependen del contexto.', '{"grammar":"Implicatura, ironía y contexto","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, opinión, argumento, fuente, titular, reseña","activity":"Un silencio significativo"}'::jsonb),
('course-hi-es-c2-c2-unit-4', 'course-hi-es-c2', 'Síntesis de fuentes y conocimiento', 4, 'Integra fuentes heterogéneas sin borrar sus diferencias ni exagerar conclusiones.', '{"grammar":"Síntesis intertextual","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, responsabilidad, experiencia laboral, plazo, objetivo, habilidad","activity":"Una síntesis con matices"}'::jsonb),
('course-hi-es-c2-c2-unit-5', 'course-hi-es-c2', 'Humor, registro y variación', 5, 'Ajusta el registro y evalúa efectos sociales de humor, variedades y elecciones léxicas.', '{"grammar":"Registro, variedad y efecto social","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, vecindario, convivencia, propuesta, beneficio, preocupación","activity":"Variación y pertenencia"}'::jsonb),
('course-hi-es-c2-c2-unit-6', 'course-hi-es-c2', 'Dilemas públicos y deliberación', 6, 'Delibera sobre conflictos de valores, explicita supuestos y formula conclusiones provisionales.', '{"grammar":"Argumentación bajo incertidumbre","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, bienestar, hábito, consecuencia, residuo, consumo","activity":"Deliberar bajo incertidumbre"}'::jsonb),
('course-hi-es-c2-c2-unit-7', 'course-hi-es-c2', 'Proyecto final de maestría', 7, 'Produce una intervención extensa, coherente y matizada y responde con naturalidad a preguntas imprevistas.', '{"grammar":"Integración y defensa de una tesis","sounds":"Practica grupos de sentido, consonantes dentales y retroflejas y la entonación para justificar, matizar y resumir.","vocabulary":"ambigüedad, connotación, subtexto, ironía, registro, coherencia, mesura, conciliar, sutil, aparentemente, posibilidad, condición, consecuencia, meta, prioridad","activity":"Una conferencia con tesis propia"}'::jsonb)
ON CONFLICT (id) DO NOTHING;
INSERT INTO lessons (id, unit_id, titulo, contenido_md, objetivo, orden, minutos, metadata) VALUES
('course-it-es-a1-saludos-saludos-1', 'course-it-es-a1-saludos', 'Saludar según la situación', '## Saludar según la situación

**Objetivo:** Elegir un saludo o despedida adecuado y preguntar cómo está otra persona.

### Elegir entre trato informal y formal
En italiano cambian el saludo y el verbo según la confianza. Con amigos se suele usar tu; con una persona a quien tratas de usted, Lei. En escritos formales, Lei puede escribirse con mayúscula.

**Patrón:**

INFORMAL: Ciao! Come stai?  ·  FORMAL: Buongiorno. Come sta?', 'Elegir un saludo o despedida adecuado y preguntar cómo está otra persona.', 1, 6, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-saludos-saludos-2', 'course-it-es-a1-saludos', 'Decir quién soy', '## Decir quién soy

**Objetivo:** Decir el nombre, el país o ciudad de origen y los idiomas que hablo.

### Presentarte con essere y chiamarsi
El pronombre sujeto a menudo se omite: la terminación del verbo ya indica quién habla. Chiamarsi significa «llamarse» y cambia como otros verbos; essere sirve para decir origen o nacionalidad.

**Patrón:**

io mi chiamo · tu ti chiami · lui/lei si chiama
io sono · tu sei · lui/lei è', 'Decir el nombre, el país o ciudad de origen y los idiomas que hablo.', 2, 6, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-saludos-saludos-3', 'course-it-es-a1-saludos', 'Cortesía y pedir que repitan', '## Cortesía y pedir que repitan

**Objetivo:** Agradecer, disculparse y pedir que repitan más despacio.

### Pedir ayuda con cortesía
Scusa y Scusi significan «disculpa», pero Scusi es la forma formal. Para pedir algo, coloca per favore al final o al principio; para pedir que repitan, puedes usar el verbo potere en forma formal.

**Patrón:**

INFORMAL: Scusa, puoi ripetere?
FORMAL: Scusi, può ripetere, per favore?', 'Agradecer, disculparse y pedir que repitan más despacio.', 3, 6, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-saludos-saludos-4', 'course-it-es-a1-saludos', 'Letras, días y números', '## Letras, días y números

**Objetivo:** Reconocer sonidos iniciales, días de la semana y números básicos.

### Leer la C y la G
La C y la G tienen sonido fuerte delante de a, o, u y sonido suave delante de e, i. Se añade una h para conservar el sonido fuerte delante de e, i.

**Patrón:**

C: CA / CO / CU → fuerte: casa, cosa, cucina · CE / CI → suave: cena, ciao · CHE / CHI → fuerte: che, chi
G: GA / GO / GU → fuerte: gatto, gomma, gusto · GE / GI → suave: gelato · GHE / GHI → fuerte: spaghetti', 'Reconocer sonidos iniciales, días de la semana y números básicos.', 4, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-datos-datos-1', 'course-it-es-a1-datos', 'Nombre, origen e idiomas', '## Nombre, origen e idiomas

**Objetivo:** Responder preguntas sencillas sobre nombre, nacionalidad, lugar de residencia e idiomas.

### Preguntar por nombre e idioma
Para preguntar el nombre en confianza se usa Come ti chiami?; en una oficina, Come si chiama? La forma formal usa si, como si hablaras de «usted». Para responder, se usa mi chiamo.

**Patrón:**

INFORMAL: Come ti chiami? → Mi chiamo Ana.
FORMAL: Come si chiama? → Mi chiamo Ana.
Che lingua parli? → Parlo spagnolo.', 'Responder preguntas sencillas sobre nombre, nacionalidad, lugar de residencia e idiomas.', 1, 6, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-datos-datos-2', 'course-it-es-a1-datos', 'Números, teléfono y dirección', '## Números, teléfono y dirección

**Objetivo:** Reconocer números frecuentes y comunicar un teléfono o una dirección deletreando despacio.

### Dar una dirección y decir números
Los números de teléfono se suelen comunicar cifra por cifra. Para dar una calle, se usa via antes del nombre; l''indirizzo lleva el artículo l'' porque la palabra empieza por vocal.

**Patrón:**

Abito in via + nombre de calle
il numero → l''indirizzo
zero · uno · due · tre · quattro · cinque', 'Reconocer números frecuentes y comunicar un teléfono o una dirección deletreando despacio.', 2, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-datos-datos-3', 'course-it-es-a1-datos', 'Formularios y citas', '## Formularios y citas

**Objetivo:** Pedir ayuda para completar un formulario y preguntar por una cita o los documentos necesarios.

### Usar potere y dovere con otro verbo
Potere expresa posibilidad o permiso; dovere expresa obligación o necesidad. Cuando preceden a otro verbo, este segundo verbo permanece en infinitivo.

**Patrón:**

potere / dovere conjugado + infinitivo
Posso firmare? · Devo compilare il modulo.', 'Pedir ayuda para completar un formulario y preguntar por una cita o los documentos necesarios.', 3, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-datos-datos-4', 'course-it-es-a1-datos', 'Cómo estás y qué hora es', '## Cómo estás y qué hora es

**Objetivo:** Preguntar por el estado de otra persona y comprender una hora sencilla.

### Decir cómo estás y preguntar la hora
Stare se usa en expresiones frecuentes sobre el estado de una persona. Sus formas más útiles son sto, stai, sta, stiamo, state y stanno. Para decir la hora exacta, se suele usar è al singular y sono le en plural.

**Patrón:**

Come stai? → Sto bene.
Come sta? (formal) → Sto bene, grazie.
È l''una · Sono le otto.', 'Preguntar por el estado de otra persona y comprender una hora sencilla.', 4, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-datos-datos-5', 'course-it-es-a1-datos', 'Meses, estaciones y números grandes', '## Meses, estaciones y números grandes

**Objetivo:** Reconocer meses, estaciones y números de hasta tres cifras en datos cotidianos.

### Usar meses, colores y números grandes
Los meses y los días se escriben con minúscula. Para indicar el mes de un evento se usa normalmente a; los colores suelen concordar con el sustantivo en género y número.

**Patrón:**

a + mes: a maggio
rosso → rossa → rossi → rosse
100 cento · 1.000 mille', 'Reconocer meses, estaciones y números de hasta tres cifras en datos cotidianos.', 5, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-familia-familia-1', 'course-it-es-a1-familia', 'Personas de mi familia', '## Personas de mi familia

**Objetivo:** Nombrar a familiares cercanos y presentarlos con frases sencillas.

### Artículos y plurales de la familia
Los nombres italianos tienen género. El artículo ayuda a reconocerlo y también cambia en plural: il suele pasar a i y la a le. Con varios nombres de parentesco en singular, mio o mia aparece sin artículo.

**Patrón:**

il fratello → i fratelli
la sorella → le sorelle
mio padre · mia sorella · i miei genitori', 'Nombrar a familiares cercanos y presentarlos con frases sencillas.', 1, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-familia-familia-2', 'course-it-es-a1-familia', 'De dónde soy y dónde vivo', '## De dónde soy y dónde vivo

**Objetivo:** Decir el lugar de origen y residencia y usar formas frecuentes de andare y venire.

### Conjugar verbos en -are
Para conjugar un verbo regular en -are, quita -are y añade la terminación de la persona. Andare y venire son frecuentes pero irregulares, así que conviene aprender sus formas principales.

**Patrón:**

abitare: io abito · tu abiti · lui/lei abita
noi abitiamo · voi abitate · loro abitano
andare: vado · vai · va · andiamo · andate · vanno', 'Decir el lugar de origen y residencia y usar formas frecuentes de andare y venire.', 2, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-familia-familia-3', 'course-it-es-a1-familia', 'Árbol familiar y documentos', '## Árbol familiar y documentos

**Objetivo:** Relacionar parentescos y comprender datos básicos de una tarjeta de identidad.

### Describir a la familia y sus datos
Essere sirve para identificar y describir: sono ecuatoriano/a, è mia madre. Avere expresa posesión y edad; para decir «tengo veinte años» se usa avere, no essere.

**Patrón:**

essere: sono · sei · è · siamo · siete · sono
avere: ho · hai · ha · abbiamo · avete · hanno', 'Relacionar parentescos y comprender datos básicos de una tarjeta de identidad.', 3, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-lavoro-lavoro-1', 'course-it-es-a1-lavoro', 'Vocabulario de oficios y trabajos comunes', '## Vocabulario de oficios y trabajos comunes

**Objetivo:** Reconocer oficios frecuentes y decir qué trabajo se busca o se realiza.

### Hablar del oficio con fare y lavorare
Faccio il/la + oficio presenta una profesión. Lavoro come + oficio describe en qué trabajas. Con essere, el oficio suele aparecer sin artículo cuando dices simplemente quién eres.

**Patrón:**

faccio il cuoco / faccio la cuoca
lavoro come cameriere / cameriera
sono cuoco / sono cuoca', 'Reconocer oficios frecuentes y decir qué trabajo se busca o se realiza.', 1, 6, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-lavoro-lavoro-2', 'course-it-es-a1-lavoro', 'Expresar horario y disponibilidad', '## Expresar horario y disponibilidad

**Objetivo:** Comprender expresiones de horario y comunicar disponibilidad para un turno.

### Reconocer las terminaciones del presente
En presente, los verbos regulares forman sus terminaciones según el infinitivo. La forma de io normalmente no necesita pronombre porque ya se reconoce por la terminación.

**Patrón:**

-are: io lavor-o · tu lavor-i · lei lavor-a
-ere: io prend-o · tu prend-i · lei prend-e
-ire: io dorm-o · tu dorm-i · lei dorm-e', 'Comprender expresiones de horario y comunicar disponibilidad para un turno.', 2, 6, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-lavoro-lavoro-3', 'course-it-es-a1-lavoro', 'Tareas e instrucciones sencillas', '## Tareas e instrucciones sencillas

**Objetivo:** Comprender instrucciones laborales frecuentes y pedir que las repitan.

### Dar y entender instrucciones
Dovere expresa lo que hay que hacer y potere permite pedir permiso o ayuda. Ambos se conjugan y van seguidos directamente de un verbo en infinitivo.

**Patrón:**

devo / devi / deve + infinitivo
posso / puoi / può + infinitivo
Devi pulire. · Può ripetere?', 'Comprender instrucciones laborales frecuentes y pedir que las repitan.', 3, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-lavoro-lavoro-4', 'course-it-es-a1-lavoro', 'Estudios, profesiones y gustos', '## Estudios, profesiones y gustos

**Objetivo:** Hablar de profesiones y estudios y decir qué actividades te gustan.

### Decir qué te gusta y qué hay
Con piacere, la cosa que gusta funciona como sujeto: mi piace se gusta una cosa singular o una actividad; mi piacciono se gustan varias cosas. C''è introduce una cosa; ci sono introduce varias.

**Patrón:**

mi piace + singular o infinitivo
mi piacciono + plural
c''è + singular · ci sono + plural', 'Hablar de profesiones y estudios y decir qué actividades te gustan.', 4, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-casa-casa-1', 'course-it-es-a1-casa', 'Habitaciones y muebles', '## Habitaciones y muebles

**Objetivo:** Nombrar habitaciones y ubicar muebles con frases breves.

### Ubicar objetos con essere y las preposiciones
Para decir dónde está algo, conjuga essere y añade una preposición como in, su o accanto a. Los artículos il y la cambian con el género del sustantivo.

**Patrón:**

Il tavolo è in cucina.
La sedia è accanto al tavolo.', 'Nombrar habitaciones y ubicar muebles con frases breves.', 1, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-casa-casa-2', 'course-it-es-a1-casa', 'Buscar una vivienda', '## Buscar una vivienda

**Objetivo:** Entender un anuncio sencillo y preguntar por habitaciones y alquiler.

### Describir una vivienda con c''è y ci sono
C''è presenta una cosa singular y ci sono presenta varias. Para expresar una búsqueda, usa cercare más el sustantivo sin una preposición adicional.

**Patrón:**

c''è + singular · ci sono + plural
Cerco un appartamento.', 'Entender un anuncio sencillo y preguntar por habitaciones y alquiler.', 2, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-casa-casa-3', 'course-it-es-a1-casa', 'Pedir permiso y explicar una necesidad', '## Pedir permiso y explicar una necesidad

**Objetivo:** Usar dovere, potere y volere para pedir algo o explicar una tarea.

### Pedir permiso con potere
Potere expresa posibilidad o permiso. Va conjugado antes de un segundo verbo en infinitivo; volere expresa deseo y dovere, necesidad u obligación.

**Patrón:**

posso + infinitivo · voglio + infinitivo
Devo aprire la finestra?', 'Usar dovere, potere y volere para pedir algo o explicar una tarea.', 3, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-transporte-trasporte-1', 'course-it-es-a1-transporte', 'Autobús, tren y estación', '## Autobús, tren y estación

**Objetivo:** Reconocer medios de transporte y comprar un billete en la estación.

### Pedir un billete con vorrei
Vorrei es una petición cortés que significa «quisiera». Para indicar destino se usa per; con los medios de transporte son frecuentes in treno y in autobus.

**Patrón:**

Vorrei un biglietto per Roma.
Viaggio in treno / in autobus.', 'Reconocer medios de transporte y comprar un billete en la estación.', 1, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-transporte-trasporte-2', 'course-it-es-a1-transporte', 'Horarios, salidas y llegadas', '## Horarios, salidas y llegadas

**Objetivo:** Preguntar por horarios y comprender frases sencillas sobre salir o quedarse.

### Hablar de horarios y salidas
El presente sirve para horarios programados. Usa a con una hora concreta; partire significa salir y arrivare, llegar.

**Patrón:**

Il treno parte alle nove.
L''autobus arriva alla stazione.', 'Preguntar por horarios y comprender frases sencillas sobre salir o quedarse.', 2, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-transporte-trasporte-3', 'course-it-es-a1-transporte', 'Rutinas y acciones en curso', '## Rutinas y acciones en curso

**Objetivo:** Describir una rutina de viaje y una acción que está ocurriendo ahora.

### Distinguir una rutina de una acción en curso
El presente simple italiano expresa rutinas. Para una acción en curso puede usarse stare conjugado más gerundio: sto aspettando.

**Patrón:**

Di solito prendo l''autobus.
Sto aspettando il treno.', 'Describir una rutina de viaje y una acción que está ocurriendo ahora.', 3, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-compras-compras-1', 'course-it-es-a1-compras', 'Los números del 1 al 10 y el precio', '## Los números del 1 al 10 y el precio

**Objetivo:** Reconocer los números del uno al diez y preguntar cuánto cuesta un producto.

### Preguntar por un precio
Quanto costa? pregunta el precio de una cosa; quanto costano? se usa para varias. Quanto concuerda con el verbo en singular o plural.

**Patrón:**

Quanto costa? · Costa cinque euro.
Quanto costano? · Costano dieci euro.', 'Reconocer los números del uno al diez y preguntar cuánto cuesta un producto.', 1, 6, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-compras-compras-2', 'course-it-es-a1-compras', 'Alimentos básicos y pedir en el mercado', '## Alimentos básicos y pedir en el mercado

**Objetivo:** Reconocer alimentos básicos y pedirlos con una frase cortés.

### Pedir alimentos con vorrei
Vorrei + sustantivo permite hacer un pedido amable. Para un producto singular, conserva el artículo: vorrei una mela; para algunas cantidades se usa del, della o dell''.

**Patrón:**

Vorrei una mela.
Vorrei del pane, per favore.', 'Reconocer alimentos básicos y pedirlos con una frase cortés.', 2, 6, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-compras-compras-3', 'course-it-es-a1-compras', 'Cantidades y pago', '## Cantidades y pago

**Objetivo:** Pedir una cantidad sencilla, confirmar el precio y cerrar una compra.

### Expresar cantidades y pagar
Usa del, della o dei para una cantidad no especificada; usa di después de una cantidad exacta. Pagare in contanti significa pagar en efectivo.

**Patrón:**

del pane · della frutta · due chili di mele
Pago con la carta. · Pago in contanti.', 'Pedir una cantidad sencilla, confirmar el precio y cerrar una compra.', 3, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-compras-compras-4', 'course-it-es-a1-compras', 'Ropa, bar y receta sencilla', '## Ropa, bar y receta sencilla

**Objetivo:** Pedir una prenda, ordenar algo en un bar y seguir instrucciones simples de una receta.

### Pedir en una tienda o en un bar
Vorrei es una petición cortés para comida o ropa. Questo y questa señalan un sustantivo masculino o femenino singular.

**Patrón:**

questo cappotto · questa maglietta
Vorrei un caffè, per favore.', 'Pedir una prenda, ordenar algo en un bar y seguir instrucciones simples de una receta.', 4, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-storia-storia-1', 'course-it-es-a1-storia', 'Contar qué hice ayer', '## Contar qué hice ayer

**Objetivo:** Comprender y producir frases breves en passato prossimo con verbos frecuentes.

### Formar el passato prossimo
El passato prossimo combina essere o avere en presente con el participio pasado. Muchos verbos usan avere; varios verbos de movimiento usan essere.

**Patrón:**

ho visitato · abbiamo mangiato
sono andato / andata · siamo arrivati / arrivate', 'Comprender y producir frases breves en passato prossimo con verbos frecuentes.', 1, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-storia-storia-2', 'course-it-es-a1-storia', 'Hablar de mi familia', '## Hablar de mi familia

**Objetivo:** Usar posesivos sencillos al hablar de familiares y contar una historia breve.

### Usar los posesivos con la familia
Los posesivos concuerdan normalmente con el objeto poseído. Con un familiar singular suelen ir sin artículo: mia sorella; con familiares plurales, se usa el artículo.

**Patrón:**

mio fratello · mia sorella
il mio amico · i miei fratelli', 'Usar posesivos sencillos al hablar de familiares y contar una historia breve.', 2, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-it-es-a1-storia-storia-3', 'course-it-es-a1-storia', 'Regiones, ciudades y escuela', '## Regiones, ciudades y escuela

**Objetivo:** Reconocer regiones y capitales italianas y hablar de estudios.

### Hablar de estudios y lugares
Los verbos regulares en presente cambian su terminación según la persona. Para decir dónde estudias, usa a con una ciudad y in con un país.

**Patrón:**

studio · studi · studia · studiamo
studio a Roma · studio in Italia', 'Reconocer regiones y capitales italianas y hablar de estudios.', 3, 7, '{"source_curriculum_key":"it"}'::jsonb),
('course-en-es-a1-en-greetings-en-greetings-1', 'course-en-es-a1-en-greetings', 'Saludar según la situación', '## Saludar según la situación

**Objetivo:** Elegir un saludo o despedida adecuado y preguntar cómo está otra persona.

### Elegir un saludo según la situación
En inglés se usa you tanto con amigos como en situaciones formales. El saludo y el tono ayudan a mostrar cortesía: puedes empezar con Hello o Good morning y usar please al pedir algo.

**Patrón:**

INFORMAL: Hi, Sam! · NEUTRAL: Hello, Ms. Lee.
MORNING: Good morning. · EVENING: Good evening.', 'Elegir un saludo o despedida adecuado y preguntar cómo está otra persona.', 1, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-greetings-en-greetings-2', 'course-en-es-a1-en-greetings', 'Decir quién soy', '## Decir quién soy

**Objetivo:** Decir tu nombre, deletrearlo y compartir información personal básica.

### Presentarte con el verbo be
En inglés normalmente se expresa el sujeto: I, you, he, she o they. Be cambia según la persona. Para decir tu nombre, son naturales My name is… e I’m…

**Patrón:**

I am (I''m) · you are (you''re) · he / she is (he''s / she''s)
My name is Ana. · I''m from Ecuador.', 'Decir tu nombre, deletrearlo y compartir información personal básica.', 2, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-greetings-en-greetings-3', 'course-en-es-a1-en-greetings', 'Cortesía y pedir que repitan', '## Cortesía y pedir que repitan

**Objetivo:** Usar expresiones de cortesía y pedir que hablen más despacio.

### Pedir ayuda con cortesía
Please hace más amable una petición. Could you…? sirve para pedir ayuda o que repitan algo; Excuse me permite llamar la atención con cortesía.

**Patrón:**

Excuse me. · Could you repeat that, please?
Can you speak more slowly, please?', 'Usar expresiones de cortesía y pedir que hablen más despacio.', 3, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-greetings-en-greetings-4', 'course-en-es-a1-en-greetings', 'Letras, días y números', '## Letras, días y números

**Objetivo:** Deletrear tu nombre y reconocer días de la semana y números básicos.

### Reconocer letras y sonidos frecuentes
El alfabeto inglés tiene 26 letras, pero la relación entre letras y sonidos no siempre es directa. Aprende a deletrear tu nombre y presta atención a sonidos frecuentes como th.

**Patrón:**

A, B, C… · How do you spell it? → A-N-A
TH: think /θ/ · this /ð/ · H: hello', 'Deletrear tu nombre y reconocer días de la semana y números básicos.', 4, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-details-en-details-1', 'course-en-es-a1-en-details', 'Nombre, origen e idiomas', '## Nombre, origen e idiomas

**Objetivo:** Preguntar por el nombre, el país de origen y el idioma de otra persona.

### Preguntar el nombre y el origen
Las preguntas con be suelen poner el verbo antes del sujeto: You are… se convierte en Are you…? Las palabras interrogativas como what y where van al comienzo.

**Patrón:**

What is your name? → My name is Ana.
Where are you from? → I''m from Chile.', 'Preguntar por el nombre, el país de origen y el idioma de otra persona.', 1, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-details-en-details-2', 'course-en-es-a1-en-details', 'Números, teléfono y dirección', '## Números, teléfono y dirección

**Objetivo:** Dar un número de teléfono y decir una dirección sencilla.

### Dar números de teléfono y direcciones
Los números de teléfono suelen decirse cifra por cifra. Para una dirección se usa street, road o avenue; las direcciones en inglés suelen colocar el número antes del nombre de la calle.

**Patrón:**

My phone number is… · My address is…
25 King Street · zero / oh (0)', 'Dar un número de teléfono y decir una dirección sencilla.', 2, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-details-en-details-3', 'course-en-es-a1-en-details', 'Formularios y citas', '## Formularios y citas

**Objetivo:** Reconocer datos de un formulario y pedir ayuda con cortesía.

### Completar formularios y pedir aclaraciones
En formularios, first name es nombre y last name o surname es apellido. Usa can o could para pedir ayuda; el verbo que sigue va sin to.

**Patrón:**

first name = nombre · last name = apellido
Can you help me? · Could you repeat that?', 'Reconocer datos de un formulario y pedir ayuda con cortesía.', 3, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-details-en-details-4', 'course-en-es-a1-en-details', 'Cómo estás y qué hora es', '## Cómo estás y qué hora es

**Objetivo:** Preguntar cómo está alguien y decir la hora de forma sencilla.

### Decir cómo estás y preguntar la hora
Be aparece en preguntas y respuestas sobre estados: How are you? I''m fine. Para decir la hora, se usa It''s…; puedes aprender primero la forma digital más directa.

**Patrón:**

How are you? → I''m fine, thanks.
What time is it? → It''s eight o''clock.', 'Preguntar cómo está alguien y decir la hora de forma sencilla.', 4, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-details-en-details-5', 'course-en-es-a1-en-details', 'Meses, estaciones y números grandes', '## Meses, estaciones y números grandes

**Objetivo:** Decir meses, fechas sencillas y números mayores de cien.

### Usar meses, fechas y números grandes
Los meses y días de la semana empiezan con mayúscula. En fechas, el orden cambia según la variedad: en EE. UU. suele ir mes-día y en Reino Unido día-mes.

**Patrón:**

My birthday is in May.
Monday · January · one hundred (100) · one thousand (1,000)', 'Decir meses, fechas sencillas y números mayores de cien.', 5, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-family-en-family-1', 'course-en-es-a1-en-family', 'Personas de mi familia', '## Personas de mi familia

**Objetivo:** Nombrar familiares y decir quiénes forman parte de tu familia.

### Hablar de la familia con have
Have got y have expresan posesión. En inglés se suele usar my, your, his o her antes del familiar; el posesivo concuerda con quien posee.

**Patrón:**

I have a sister. · She has a brother.
my family · his mother · her father', 'Nombrar familiares y decir quiénes forman parte de tu familia.', 1, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-family-en-family-2', 'course-en-es-a1-en-family', 'De dónde soy y dónde vivo', '## De dónde soy y dónde vivo

**Objetivo:** Decir tu país, ciudad y nacionalidad con frases sencillas.

### Decir de dónde eres y dónde vives
Usa be para nacionalidad y origen (I''m Mexican; I''m from Mexico) y live para decir dónde resides. En presente, he y she suelen añadir -s al verbo.

**Patrón:**

I''m from Peru. · I live in Lima.
He lives in Quito. · She is Colombian.', 'Decir tu país, ciudad y nacionalidad con frases sencillas.', 2, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-family-en-family-3', 'course-en-es-a1-en-family', 'Árbol familiar y documentos', '## Árbol familiar y documentos

**Objetivo:** Presentar a familiares y explicar parentescos básicos.

### Presentar a alguien y usar el posesivo ''s
Para indicar que algo pertenece a una persona, añade ''s al nombre: Ana''s brother. Para presentar a varias personas puedes usar this is o these are.

**Patrón:**

Ana''s brother = el hermano de Ana
This is my mother. · These are my parents.', 'Presentar a familiares y explicar parentescos básicos.', 3, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-work-en-work-1', 'course-en-es-a1-en-work', 'Vocabulario de oficios y trabajos', '## Vocabulario de oficios y trabajos

**Objetivo:** Decir a qué te dedicas y nombrar profesiones frecuentes.

### Nombrar profesiones con a y an
Para decir una profesión en singular, normalmente se usa a o an: a teacher, an engineer. Elige a o an según el sonido inicial de la palabra siguiente.

**Patrón:**

I am a teacher. · He is an engineer.
She works as a cook.', 'Decir a qué te dedicas y nombrar profesiones frecuentes.', 1, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-work-en-work-2', 'course-en-es-a1-en-work', 'Expresar horario y disponibilidad', '## Expresar horario y disponibilidad

**Objetivo:** Comprender expresiones de horario y comunicar disponibilidad.

### Expresar horarios y disponibilidad
El presente simple describe horarios y rutinas. Usa at con una hora, in con partes del día y on con días. En he o she, el verbo suele terminar en -s.

**Patrón:**

I start at eight. · She works in the morning.
We are available on Monday.', 'Comprender expresiones de horario y comunicar disponibilidad.', 2, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-work-en-work-3', 'course-en-es-a1-en-work', 'Tareas e instrucciones sencillas', '## Tareas e instrucciones sencillas

**Objetivo:** Entender instrucciones frecuentes y pedir que las repitan.

### Dar instrucciones con imperativos y can
El imperativo usa el verbo en forma básica para dar instrucciones: Open the door. Can y could permiten pedir o indicar una habilidad; después va el verbo básico.

**Patrón:**

Open the window, please.
Can you clean the table? · I can help.', 'Entender instrucciones frecuentes y pedir que las repitan.', 3, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-work-en-work-4', 'course-en-es-a1-en-work', 'Estudios, profesiones y gustos', '## Estudios, profesiones y gustos

**Objetivo:** Hablar de estudios, compañeros y actividades que te gustan.

### Hablar de estudios, trabajo y gustos
Usa like + sustantivo para expresar gustos. Si después viene una actividad, es frecuente usar el verbo terminado en -ing: I like reading.

**Patrón:**

I like my job. · She likes music.
We like studying English.', 'Hablar de estudios, compañeros y actividades que te gustan.', 4, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-home-en-home-1', 'course-en-es-a1-en-home', 'Habitaciones y muebles', '## Habitaciones y muebles

**Objetivo:** Nombrar espacios y objetos comunes de una vivienda.

### Ubicar objetos con there is y there are
There is presenta una cosa en singular y there are presenta varias. Usa a delante de un sustantivo contable singular que empieza con sonido consonántico.

**Patrón:**

There is a table. · There are four chairs.
The chair is in the bedroom.', 'Nombrar espacios y objetos comunes de una vivienda.', 1, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-home-en-home-2', 'course-en-es-a1-en-home', 'Buscar una vivienda', '## Buscar una vivienda

**Objetivo:** Preguntar por una vivienda y describir necesidades sencillas.

### Preguntar por una vivienda
Usa el presente continuo be + verbo en -ing para hablar de una búsqueda que ocurre ahora. La preposición forma parte de la expresión look for, «buscar».

**Patrón:**

I am looking for an apartment.
Are you looking for a room?', 'Preguntar por una vivienda y describir necesidades sencillas.', 2, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-home-en-home-3', 'course-en-es-a1-en-home', 'Pedir permiso y explicar una necesidad', '## Pedir permiso y explicar una necesidad

**Objetivo:** Pedir permiso y expresar necesidades básicas en casa.

### Pedir permiso con can
Can + sujeto + verbo básico forma una pregunta de permiso o posibilidad. Para expresar una necesidad usa need + sustantivo o need to + verbo.

**Patrón:**

Can I open the window?
I need a key. · I need to open the door.', 'Pedir permiso y expresar necesidades básicas en casa.', 3, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-travel-en-travel-1', 'course-en-es-a1-en-travel', 'Autobús, tren y estación', '## Autobús, tren y estación

**Objetivo:** Nombrar medios de transporte y pedir un billete sencillo.

### Hablar de transporte y pedir un billete
Para explicar cómo viajas, usa by + medio de transporte: by bus o by train. Puedes pedir algo con One…, please o I''d like…

**Patrón:**

by bus · by train · on foot
One ticket to London, please.', 'Nombrar medios de transporte y pedir un billete sencillo.', 1, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-travel-en-travel-2', 'course-en-es-a1-en-travel', 'Horarios, salidas y llegadas', '## Horarios, salidas y llegadas

**Objetivo:** Preguntar por horarios y comprender indicaciones básicas de viaje.

### Preguntar por salidas y andenes
Usa what time para preguntar la hora y at con una hora concreta. El presente simple sirve para horarios fijados, incluso si el viaje ocurrirá después.

**Patrón:**

What time does the train leave?
It leaves at nine, from platform two.', 'Preguntar por horarios y comprender indicaciones básicas de viaje.', 2, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-travel-en-travel-3', 'course-en-es-a1-en-travel', 'Rutinas y acciones en curso', '## Rutinas y acciones en curso

**Objetivo:** Describir cómo viajas habitualmente y qué está pasando ahora.

### Distinguir rutinas y acciones de ahora
El presente simple describe rutinas y el presente continuo describe lo que sucede ahora: be + verbo terminado en -ing.

**Patrón:**

I usually take the bus.
I''m waiting for the train right now.', 'Describir cómo viajas habitualmente y qué está pasando ahora.', 3, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-shopping-en-shopping-1', 'course-en-es-a1-en-shopping', 'Los números del 1 al 10 y el precio', '## Los números del 1 al 10 y el precio

**Objetivo:** Preguntar cuánto cuesta algo y comprender precios sencillos.

### Preguntar cuánto cuesta algo
Usa How much is…? con un objeto singular y How much are…? con objetos plurales. El precio se expresa con el verbo be.

**Patrón:**

How much is this bag? · It''s eight pounds.
How much are these shoes? · They''re twenty dollars.', 'Preguntar cuánto cuesta algo y comprender precios sencillos.', 1, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-shopping-en-shopping-2', 'course-en-es-a1-en-shopping', 'Alimentos básicos y pedir en el mercado', '## Alimentos básicos y pedir en el mercado

**Objetivo:** Nombrar alimentos y pedir productos de forma sencilla.

### Pedir alimentos y usar a o an
A y an acompañan sustantivos contables singulares. Elige según el sonido inicial; some se usa con cantidades no especificadas, especialmente en peticiones.

**Patrón:**

an apple · a banana
I''d like some bread, please.', 'Nombrar alimentos y pedir productos de forma sencilla.', 2, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-shopping-en-shopping-3', 'course-en-es-a1-en-shopping', 'Cantidades y pago', '## Cantidades y pago

**Objetivo:** Preguntar por cantidades, pagar y pedir una bolsa.

### Usar some y any al comprar
Some aparece normalmente en afirmaciones y ofrecimientos; any es común en preguntas y negaciones. Usa pay by card y pay in cash.

**Patrón:**

We have some eggs. · Do you have any milk?
Can I pay by card? · I can pay in cash.', 'Preguntar por cantidades, pagar y pedir una bolsa.', 3, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-shopping-en-shopping-4', 'course-en-es-a1-en-shopping', 'Ropa, bar y receta sencilla', '## Ropa, bar y receta sencilla

**Objetivo:** Pedir una prenda o una bebida y hablar de una preferencia.

### Pedir comida o ropa con cortesía
Would like es una forma amable de pedir algo. Usa this con un objeto cercano singular y these con varios objetos cercanos.

**Patrón:**

I''d like a coffee, please.
this shirt · these shirts', 'Pedir una prenda o una bebida y hablar de una preferencia.', 4, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-stories-en-stories-1', 'course-en-es-a1-en-stories', 'Contar qué hice ayer', '## Contar qué hice ayer

**Objetivo:** Hablar de una actividad pasada y mencionar cuándo ocurrió.

### Formar el pasado simple regular
Para muchos verbos, el pasado se forma añadiendo -ed. Usa did en preguntas; después de did, el verbo vuelve a su forma básica.

**Patrón:**

I watched a film yesterday.
Did you study? · Yes, I studied.', 'Hablar de una actividad pasada y mencionar cuándo ocurrió.', 1, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-stories-en-stories-2', 'course-en-es-a1-en-stories', 'Hablar de mi familia', '## Hablar de mi familia

**Objetivo:** Describir a familiares y hablar de hechos sencillos en pasado.

### Usar was y were
Was y were son el pasado de be. Usa was con I, he, she e it; usa were con you, we y they.

**Patrón:**

I / he / she was at home.
You / we / they were at home.', 'Describir a familiares y hablar de hechos sencillos en pasado.', 2, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-en-es-a1-en-stories-en-stories-3', 'course-en-es-a1-en-stories', 'Regiones, ciudades y escuela', '## Regiones, ciudades y escuela

**Objetivo:** Hablar de ciudades, lugares y experiencias sencillas de estudio.

### Describir lugares con be y there is
Usa be para describir una ciudad y there is para presentar un lugar singular. Las preposiciones in y near ubican sitios.

**Patrón:**

Lima is the capital of Peru.
There is a museum in the city centre.', 'Hablar de ciudades, lugares y experiencias sencillas de estudio.', 3, 7, '{"source_curriculum_key":"en"}'::jsonb),
('course-pt-es-a1-pt-chegadas-pt-chegadas-1', 'course-pt-es-a1-pt-chegadas', 'Saludar y despedirse', '## Saludar y despedirse

**Objetivo:** Elegir saludos y despedidas naturales según el momento.

### El saludo depende del momento
En portugués brasileño, bom dia se usa por la mañana; boa tarde, por la tarde; boa noite, por la noche, tanto al llegar como al despedirse. Oi es informal y muy habitual.

**Patrón:**

Oi! · Bom dia! · Boa tarde! · Boa noite! · Tchau!', 'Elegir saludos y despedidas naturales según el momento.', 1, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-chegadas-pt-chegadas-2', 'course-pt-es-a1-pt-chegadas', 'Decir tu nombre y presentarte', '## Decir tu nombre y presentarte

**Objetivo:** Decir cómo te llamas y preguntar el nombre de otra persona.

### Presentarse con chamar-se y ser
Para decir el nombre se usan Eu me chamo… y Meu nome é…. En Brasil, você es una forma común de «tú» y el verbo que la acompaña va en tercera persona: você se chama.

**Patrón:**

Eu me chamo Ana. · Meu nome é Ana.
Como você se chama? · Você é a Ana?', 'Decir cómo te llamas y preguntar el nombre de otra persona.', 2, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-chegadas-pt-chegadas-3', 'course-pt-es-a1-pt-chegadas', 'Pedir ayuda con cortesía', '## Pedir ayuda con cortesía

**Objetivo:** Usar por favor, agradecer y pedir que repitan o hablen despacio.

### La cortesía en una petición
Por favor suaviza una petición; obrigado concuerda tradicionalmente con quien agradece (obrigado si habla un hombre, obrigada si habla una mujer). Para pedir que repitan, es común Pode repetir, por favor?

**Patrón:**

Pode repetir, por favor? · Fale mais devagar, por favor.
Obrigado! / Obrigada!', 'Usar por favor, agradecer y pedir que repitan o hablen despacio.', 3, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-chegadas-pt-chegadas-4', 'course-pt-es-a1-pt-chegadas', 'Deletrear y reconocer sonidos', '## Deletrear y reconocer sonidos

**Objetivo:** Preguntar cómo se escribe un nombre y notar sonidos propios del portugués.

### Preguntar la escritura y escuchar la nasalidad
Como se escreve? pregunta cómo se escribe algo. En portugués, ão y muchas vocales antes de m o n pueden sonar nasales; esa resonancia no es una consonante n añadida al final.

**Patrón:**

Como se escreve Ana? · A-N-A.
ão: não · pão · irmão', 'Preguntar cómo se escribe un nombre y notar sonidos propios del portugués.', 4, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-identidade-pt-identidade-1', 'course-pt-es-a1-pt-identidade', 'Decir de dónde eres', '## Decir de dónde eres

**Objetivo:** Decir tu país de origen y preguntar el de otra persona.

### Origen con ser de
Para indicar origen se usa ser + de: Sou de Quito. Con un nombre de país que lleva artículo, de se combina: de + o = do, de + a = da. En Brasil se dice do Brasil.

**Patrón:**

Eu sou de Quito. · Você é do Brasil?
Ele é da Argentina. · Somos do Chile.', 'Decir tu país de origen y preguntar el de otra persona.', 1, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-identidade-pt-identidade-2', 'course-pt-es-a1-pt-identidade', 'Nacionalidades e lenguas', '## Nacionalidades e lenguas

**Objetivo:** Nombrar algunas nacionalidades y decir qué idiomas hablas.

### Nacionalidad y concordancia
Los adjetivos de nacionalidad concuerdan con la persona: brasileiro/brasileira, português/portuguesa. Para idiomas se usa falar + nombre del idioma: Falo espanhol.

**Patrón:**

Ele é brasileiro. · Ela é brasileira.
Eu falo português e espanhol.', 'Nombrar algunas nacionalidades y decir qué idiomas hablas.', 2, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-identidade-pt-identidade-3', 'course-pt-es-a1-pt-identidade', 'Edad y datos de contacto', '## Edad y datos de contacto

**Objetivo:** Decir tu edad y compartir un dato de contacto básico.

### La edad se expresa con ter
En portugués, como en español, la edad se expresa con ter: Tenho vinte anos. La pregunta habitual es Quantos anos você tem?; no se usa ser para la edad.

**Patrón:**

Eu tenho 20 anos. · Quantos anos você tem?
Meu telefone é… · Meu e-mail é…', 'Decir tu edad y compartir un dato de contacto básico.', 3, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-identidade-pt-identidade-4', 'course-pt-es-a1-pt-identidade', 'Números y teléfono', '## Números y teléfono

**Objetivo:** Reconocer números y pedir o dar un número de teléfono ficticio.

### Números y preguntas
Los números sirven para decir edades, precios y teléfonos. Para preguntar por un teléfono se dice Qual é o seu número?; número de celular es una expresión común en Brasil.

**Patrón:**

Qual é o seu número de celular?
0 zero · 1 um · 2 dois · 10 dez · 20 vinte', 'Reconocer números y pedir o dar un número de teléfono ficticio.', 4, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-identidade-pt-identidade-5', 'course-pt-es-a1-pt-identidade', 'Días, meses y fechas', '## Días, meses y fechas

**Objetivo:** Nombrar días y meses y decir cuándo ocurre una actividad.

### Decir cuándo
Los días de la semana y los meses se escriben normalmente con minúscula. Para un día concreto se usa em; con el artículo contraído, na segunda-feira. Para los meses se usa em janeiro.

**Patrón:**

Hoje é segunda-feira. · Amanhã é terça-feira.
A aula é na sexta-feira. · O curso começa em janeiro.', 'Nombrar días y meses y decir cuándo ocurre una actividad.', 5, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-familia-pt-familia-1', 'course-pt-es-a1-pt-familia', 'Hablar de la familia', '## Hablar de la familia

**Objetivo:** Nombrar familiares y presentar a una persona cercana.

### Artículos y género
Los nombres portugueses tienen género gramatical. O irmão y a irmã muestran que el artículo ayuda a reconocerlo; para hablar de una persona posesivamente, Minha mãe es «mi madre».

**Patrón:**

o irmão · a irmã · o filho · a filha
minha mãe · meu pai · minha família', 'Nombrar familiares y presentar a una persona cercana.', 1, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-familia-pt-familia-2', 'course-pt-es-a1-pt-familia', 'Describir a las personas', '## Describir a las personas

**Objetivo:** Describir apariencia y carácter con adjetivos que concuerdan.

### Adjetivos y concordancia
Muchos adjetivos cambian la terminación para concordar: alto/alta, baixos/baixas. Legal suele tener la misma forma en masculino y femenino: um amigo legal, uma amiga legal.

**Patrón:**

o irmão alto · a irmã alta
o amigo legal · as amigas legais', 'Describir apariencia y carácter con adjetivos que concuerdan.', 2, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-familia-pt-familia-3', 'course-pt-es-a1-pt-familia', 'Describir y contar personas', '## Describir y contar personas

**Objetivo:** Usar plurales frecuentes y posesivos para hablar de varias personas.

### Plural y posesivos
En general, los nombres y adjetivos forman el plural con -s: irmã/irmãs, jovem/jovens. Meu/minha cambia según el nombre poseído; meus/minhas se usan en plural.

**Patrón:**

meu pai → meus pais · minha irmã → minhas irmãs
jovem → jovens · casada → casadas', 'Usar plurales frecuentes y posesivos para hablar de varias personas.', 3, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-rotina-pt-rotina-1', 'course-pt-es-a1-pt-rotina', 'Ocupaciones y lugares de estudio', '## Ocupaciones y lugares de estudio

**Objetivo:** Decir a qué te dedicas y dónde estudias o trabajas.

### Ser para ocupación; trabajar en un lugar
Ser identifica profesión u ocupación: Sou estudante, Ela é professora. Trabalhar en presente regular cambia la terminación según la persona: trabalho, trabalha, trabalhamos.

**Patrón:**

Eu sou estudante. · Ela é professora.
Eu trabalho em uma escola. · Você trabalha?', 'Decir a qué te dedicas y dónde estudias o trabajas.', 1, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-rotina-pt-rotina-2', 'course-pt-es-a1-pt-rotina', 'Rutina y presente', '## Rutina y presente

**Objetivo:** Describir acciones habituales con verbos regulares en presente.

### Verbos para hábitos
El presente expresa rutinas. En portugués brasileño se suele omitir eu si el contexto es claro: Acordo às sete. Los verbos en -ar tienen terminaciones como acordo/acorda/acordamos.

**Patrón:**

eu acordo · você acorda · nós acordamos
Eu almoço às doze. · Ela dorme cedo.', 'Describir acciones habituales con verbos regulares en presente.', 2, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-rotina-pt-rotina-3', 'course-pt-es-a1-pt-rotina', 'Horarios y frecuencia', '## Horarios y frecuencia

**Objetivo:** Preguntar y responder sobre horarios habituales.

### Preguntar la hora y frecuencia
Que horas são? pregunta la hora actual. Para un horario habitual, usa às + hora: A aula começa às oito. Siempre y às vezes suelen ir antes del verbo.

**Patrón:**

Que horas são? · São oito horas.
Trabalho sempre de manhã. · Às vezes estudo à noite.', 'Preguntar y responder sobre horarios habituales.', 3, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-rotina-pt-rotina-4', 'course-pt-es-a1-pt-rotina', 'Gustos y actividades', '## Gustos y actividades

**Objetivo:** Expresar gustos y preferencias con gostar de.

### Gostar siempre lleva de
El verbo gostar se construye con de delante de un nombre o de otro verbo: gosto de música, gosto de ler. La forma concuerda con quien siente el gusto: eu gosto, você gosta, nós gostamos.

**Patrón:**

Eu gosto de café. · Ela gosta de ler.
Você gosta de dançar? · Nós gostamos de música.', 'Expresar gustos y preferencias con gostar de.', 4, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-casa-pt-casa-1', 'course-pt-es-a1-pt-casa', 'Habitaciones y vivienda', '## Habitaciones y vivienda

**Objetivo:** Nombrar habitaciones y decir dónde vives.

### Artículos y nombres de habitaciones
Los nombres de habitaciones llevan artículo: a cozinha, o quarto, o banheiro. Para expresar posesión, meu/minha concuerda con el nombre: minha casa, meu quarto.

**Patrón:**

a casa · o quarto · a cozinha · o banheiro
Meu quarto é pequeno. · Minha casa é grande.', 'Nombrar habitaciones y decir dónde vives.', 1, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-casa-pt-casa-2', 'course-pt-es-a1-pt-casa', 'Muebles y ubicación', '## Muebles y ubicación

**Objetivo:** Ubicar objetos con estar y preposiciones de lugar.

### Estar y ubicación
Para localizar un objeto se usa estar: O livro está na mesa. Las expresiones em cima de y debaixo de indican posición; de + a se contraen en da.

**Patrón:**

O livro está em cima da mesa.
A bolsa está debaixo da cadeira.
na = em + a · da = de + a', 'Ubicar objetos con estar y preposiciones de lugar.', 2, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-casa-pt-casa-3', 'course-pt-es-a1-pt-casa', 'Hay y necesidades en casa', '## Hay y necesidades en casa

**Objetivo:** Decir qué hay en una habitación y pedir un objeto necesario.

### Tem para decir que hay
En el portugués brasileño cotidiano, tem se usa mucho con sentido de «hay»: Tem uma janela. En registros más formales también aparece há. Para expresar necesidad: preciso de + nombre.

**Patrón:**

Tem uma janela no quarto.
Há duas cadeiras na sala. · Preciso de uma toalha.', 'Decir qué hay en una habitación y pedir un objeto necesario.', 3, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-cidade-pt-cidade-1', 'course-pt-es-a1-pt-cidade', 'Lugares de la ciudad', '## Lugares de la ciudad

**Objetivo:** Preguntar dónde queda un lugar y entender respuestas sencillas.

### Preguntar dónde queda
Onde fica? pregunta por la ubicación de un lugar. Ficar suele expresar dónde está un sitio; perto de indica proximidad y puede contraerse con artículos: perto do banco, perto da praça.

**Patrón:**

Onde fica a farmácia?
Fica perto da estação. · Fica no centro.', 'Preguntar dónde queda un lugar y entender respuestas sencillas.', 1, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-cidade-pt-cidade-2', 'course-pt-es-a1-pt-cidade', 'Direcciones sencillas', '## Direcciones sencillas

**Objetivo:** Comprender instrucciones básicas para orientarte a pie.

### Instrucciones con ir y virar
Para dar una indicación formal o neutral se usa el imperativo de você: vá, vire, siga. Las contracciones à direita y à esquerda incluyen la preposición a y el artículo a.

**Patrón:**

Vá até a praça. · Vire à direita.
Siga em frente. · Vire na esquina.', 'Comprender instrucciones básicas para orientarte a pie.', 2, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-cidade-pt-cidade-3', 'course-pt-es-a1-pt-cidade', 'Transporte y posibilidad', '## Transporte y posibilidad

**Objetivo:** Preguntar cómo ir a un lugar y expresar una posibilidad con poder.

### Ir en transporte y pedir ayuda
Para decir el medio de transporte se usa ir de: vou de ônibus, vou de metrô. Poder expresa capacidad o posibilidad; pode también forma una petición cortés: Pode me ajudar?

**Patrón:**

Vou de ônibus ao centro.
Você pode me ajudar? · Pode pegar o metrô.', 'Preguntar cómo ir a un lugar y expresar una posibilidad con poder.', 3, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-comida-pt-comida-1', 'course-pt-es-a1-pt-comida', 'Comida y bebidas', '## Comida y bebidas

**Objetivo:** Pedir algo sencillo de comer o beber.

### Pedir con querer
Querer expresa lo que deseas: Quero um café. Para una petición amable, añade por favor o usa Eu gostaria de… (me gustaría…). El nombre suele ir con un artículo o cantidad.

**Patrón:**

Quero um café, por favor.
Eu gostaria de uma água. · Um suco de laranja.', 'Pedir algo sencillo de comer o beber.', 1, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-comida-pt-comida-2', 'course-pt-es-a1-pt-comida', 'En una cafetería', '## En una cafetería

**Objetivo:** Pedir comida y preguntar cuánto cuesta.

### Queria para pedir con amabilidad
Queria, literalmente «quería», funciona muy bien como petición amable en cafeterías: Queria um sanduíche. Para preguntar el precio: Quanto custa?; para pedir la cuenta: A conta, por favor.

**Patrón:**

Queria um café, por favor.
Quanto custa este bolo? · A conta, por favor.', 'Pedir comida y preguntar cuánto cuesta.', 2, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-comida-pt-comida-3', 'course-pt-es-a1-pt-comida', 'Cantidades y preferencias', '## Cantidades y preferencias

**Objetivo:** Pedir cantidades sencillas y decir qué te gusta comer.

### Cantidades y preferencias
Um pouco de indica una cantidad pequeña. Sem significa «sin» y va directamente antes del nombre: café sem açúcar. Para decir que algo no te gusta: Não gosto de…

**Patrón:**

um pouco de leite · café sem açúcar
Gosto de fruta. · Não gosto de cebola.', 'Pedir cantidades sencillas y decir qué te gusta comer.', 3, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-comida-pt-comida-4', 'course-pt-es-a1-pt-comida', 'Precios y compras', '## Precios y compras

**Objetivo:** Preguntar el precio y comprar cantidades simples.

### Preguntar precios y cantidades
Para preguntar el precio de varios productos, ¿Quanto custa? suele preguntar por el precio de uno; ¿Quanto custam? por varios. Las cantidades se expresan con de: um quilo de bananas.

**Patrón:**

Quanto custa o quilo?
Custa vinte reais. · um quilo de bananas', 'Preguntar el precio y comprar cantidades simples.', 4, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-planos-pt-planos-1', 'course-pt-es-a1-pt-planos', 'Tiempo libre y pasado reciente', '## Tiempo libre y pasado reciente

**Objetivo:** Hablar de una actividad terminada con verbos frecuentes en pasado.

### Pretérito de verbos frecuentes
Para contar algo terminado se usa el pretérito: ontem fui (ir/ser) y assisti (ver una película). Con asistir en portugués se mantiene la preposición a: assistir a um filme.

**Patrón:**

Ontem fui ao cinema.
Assisti a um filme. · Depois, jantei com amigos.', 'Hablar de una actividad terminada con verbos frecuentes en pasado.', 1, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-planos-pt-planos-2', 'course-pt-es-a1-pt-planos', 'Planes para el fin de semana', '## Planes para el fin de semana

**Objetivo:** Expresar planes inmediatos con ir + infinitivo.

### Planes con ir + infinitivo
Para planes futuros cercanos es muy común ir en presente + infinitivo: vou visitar, vamos jantar. La forma de ir cambia, pero el segundo verbo permanece en infinitivo.

**Patrón:**

Eu vou descansar. · Você vai estudar.
Nós vamos visitar o museu.', 'Expresar planes inmediatos con ir + infinitivo.', 2, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-pt-es-a1-pt-planos-pt-planos-3', 'course-pt-es-a1-pt-planos', 'Clima y bienestar', '## Clima y bienestar

**Objetivo:** Describir el clima y decir cómo te sientes o qué necesitas.

### Estar para estados y clima
Estar describe estados temporales: estou cansada. Para el clima, en Brasil se oye está calor o está frio; también hace calor corresponde a está fazendo calor en muchas zonas.

**Patrón:**

Hoje está calor. · Está frio de manhã.
Estou cansado/a. · Preciso descansar.', 'Describir el clima y decir cómo te sientes o qué necesitas.', 3, 6, '{"source_curriculum_key":"pt"}'::jsonb),
('course-es-es-a1-es-encuentros-es-encuentros-1', 'course-es-es-a1-es-encuentros', 'Saludar y despedirse', '## Saludar y despedirse

**Objetivo:** Escoger saludos y despedidas adecuados para la situación.

### Saludar según la hora y el trato
Hola funciona a cualquier hora y con distintos grados de confianza. Buenos días y buenas tardes sitúan el saludo; buenas noches suele usarse al llegar o despedirse por la noche. En contextos formales, ¿cómo está? marca distancia.

**Patrón:**

Hola, ¿qué tal? · Buenos días.
Buenas tardes, señora. · Hasta luego.', 'Escoger saludos y despedidas adecuados para la situación.', 1, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-encuentros-es-encuentros-2', 'course-es-es-a1-es-encuentros', 'Decir tu nombre', '## Decir tu nombre

**Objetivo:** Presentarte y preguntar cómo se llama otra persona.

### Llamarse y el pronombre sujeto
Llamarse es un verbo pronominal: el pronombre me acompaña a la forma llamo. El sujeto yo suele omitirse porque la terminación ya lo indica. Para preguntar informalmente usamos te; en una situación formal, puede usar se.

**Patrón:**

Me llamo Ana. · ¿Cómo te llamas?
¿Cómo se llama usted? · Soy Marcos.', 'Presentarte y preguntar cómo se llama otra persona.', 2, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-encuentros-es-encuentros-3', 'course-es-es-a1-es-encuentros', 'Cortesía y ayuda en clase', '## Cortesía y ayuda en clase

**Objetivo:** Pedir que repitan o hablen más despacio con educación.

### Peticiones amables
Por favor y gracias aportan cortesía. Para pedir algo a alguien de usted, usa ¿Puede…? seguido del infinitivo: ¿Puede repetirlo? Para tú, se dice ¿Puedes repetirlo?.

**Patrón:**

¿Puede repetirlo, por favor?
¿Puedes hablar más despacio? · Gracias.', 'Pedir que repitan o hablen más despacio con educación.', 3, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-encuentros-es-encuentros-4', 'course-es-es-a1-es-encuentros', 'Letras y sonidos', '## Letras y sonidos

**Objetivo:** Deletrear un nombre y reconocer sonidos importantes del español.

### Deletrear y pronunciar
El alfabeto español tiene la letra ñ. La j suele representar un sonido áspero que se produce en la garganta; la pronunciación de c y z cambia según la región. Las vocales se mantienen claras y estables.

**Patrón:**

¿Cómo se escribe? · J: jota · Ñ: eñe
jota: Jorge · eñe: España', 'Deletrear un nombre y reconocer sonidos importantes del español.', 4, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-datos-es-datos-1', 'course-es-es-a1-es-datos', 'Origen y nacionalidad', '## Origen y nacionalidad

**Objetivo:** Decir de dónde eres y preguntar por el origen de otra persona.

### Ser para origen e identidad
Ser expresa origen, nacionalidad e identidad: soy de Lima, es española. Los gentilicios cambian a menudo según género y número: español/española, mexicanos/mexicanas.

**Patrón:**

Soy de Chile. · Ella es chilena.
¿De dónde eres? · Somos españoles.', 'Decir de dónde eres y preguntar por el origen de otra persona.', 1, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-datos-es-datos-2', 'course-es-es-a1-es-datos', 'Ser, estar y estados', '## Ser, estar y estados

**Objetivo:** Distinguir identidad y origen de estados temporales y ubicación.

### Una diferencia útil: ser y estar
Ser identifica o clasifica: soy estudiante, es de Madrid. Estar expresa ubicación o estado: estoy en casa, está cansado. No es una regla de «permanente frente a temporal» para todos los casos; importa el significado.

**Patrón:**

Soy estudiante. · Estoy en clase.
Ella es de Chile. · Hoy está contenta.', 'Distinguir identidad y origen de estados temporales y ubicación.', 2, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-datos-es-datos-3', 'course-es-es-a1-es-datos', 'Edad y datos personales', '## Edad y datos personales

**Objetivo:** Decir la edad con tener y compartir datos ficticios.

### La edad con tener
En español la edad se expresa con tener: tengo veinte años, no «soy veinte años». La pregunta informal es ¿Cuántos años tienes?; en un trato formal, ¿Cuántos años tiene usted?.

**Patrón:**

Tengo 20 años. · ¿Cuántos años tienes?
Él tiene 30 años. · ¿Cuántos años tiene usted?', 'Decir la edad con tener y compartir datos ficticios.', 3, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-datos-es-datos-4', 'course-es-es-a1-es-datos', 'Números y precios', '## Números y precios

**Objetivo:** Comprender números frecuentes y preguntar cuánto cuesta algo.

### Números y precios
Los números permiten dar la hora, una edad, una cantidad o un precio. ¿Cuánto cuesta? pregunta por un objeto singular; para varios, se dice ¿Cuánto cuestan?.

**Patrón:**

¿Cuánto cuesta el libro? · Cuesta 15 euros.
¿Cuánto cuestan las entradas? · Cuestan 20 euros.', 'Comprender números frecuentes y preguntar cuánto cuesta algo.', 4, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-datos-es-datos-5', 'course-es-es-a1-es-datos', 'Días, meses y horarios', '## Días, meses y horarios

**Objetivo:** Indicar cuándo ocurre una actividad y decir la hora.

### Fechas y horas
Los días y meses se escriben con minúscula: lunes, enero. Para los días decimos el lunes o los lunes; para meses, en enero. Con la hora, usamos a las ocho y a la una.

**Patrón:**

La clase es el martes. · Viajo en julio.
Empieza a las ocho. · Es la una.', 'Indicar cuándo ocurre una actividad y decir la hora.', 5, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-familia-es-familia-1', 'course-es-es-a1-es-familia', 'Parentescos y artículos', '## Parentescos y artículos

**Objetivo:** Nombrar familiares con artículos y posesivos sencillos.

### Artículos y posesivos
Los nombres comunes suelen aparecer con artículo: la madre, el hermano. Mi y mis concuerdan con lo poseído: mi madre, mis abuelos; no cambian según quién posee.

**Patrón:**

el hermano · la hermana · los abuelos
mi madre · mis padres · tu familia', 'Nombrar familiares con artículos y posesivos sencillos.', 1, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-familia-es-familia-2', 'course-es-es-a1-es-familia', 'Describir a una persona', '## Describir a una persona

**Objetivo:** Describir aspecto y carácter haciendo concordar el adjetivo.

### Concordancia de género y número
El adjetivo concuerda normalmente con el nombre: hermano alto, hermana alta, hermanos altos. Los adjetivos terminados en -e suelen tener la misma forma para masculino y femenino: un vecino amable, una vecina amable.

**Patrón:**

el amigo simpático · la amiga simpática
los primos jóvenes · las primas jóvenes', 'Describir aspecto y carácter haciendo concordar el adjetivo.', 2, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-familia-es-familia-3', 'course-es-es-a1-es-familia', 'Posesión y relaciones', '## Posesión y relaciones

**Objetivo:** Expresar quién tiene algo y hablar de varias personas.

### Tener, posesivos y plural
Tener expresa posesión y vínculos: tengo una hermana, tienen dos hijos. Nuestro/nuestra concuerda con el objeto poseído; su puede referirse a varias personas y el contexto aclara de quién hablamos.

**Patrón:**

Tengo dos hermanos. · Nuestra familia es pequeña.
Su madre · sus primos · están casados', 'Expresar quién tiene algo y hablar de varias personas.', 3, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-rutina-es-rutina-1', 'course-es-es-a1-es-rutina', 'Profesiones y estudios', '## Profesiones y estudios

**Objetivo:** Decir a qué te dedicas y dónde estudias o trabajas.

### Ser para profesión, trabajar para actividad
Ser identifica una profesión: soy estudiante, es médica. Trabajar indica la actividad laboral y se conjuga en presente: trabajo, trabajas, trabaja. Con usted se usa la forma de tercera persona.

**Patrón:**

Soy estudiante. · Ella es médica.
Trabajo en una oficina. · Usted trabaja aquí.', 'Decir a qué te dedicas y dónde estudias o trabajas.', 1, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-rutina-es-rutina-2', 'course-es-es-a1-es-rutina', 'La rutina diaria', '## La rutina diaria

**Objetivo:** Describir hábitos con verbos regulares en presente.

### Presente y verbos pronominales
El presente expresa rutinas. En levantarse y acostarse, el pronombre concuerda con el sujeto: me levanto, te levantas, se levanta. Comer cambia la vocal en algunas formas: yo como, ellos comen.

**Patrón:**

Me levanto a las siete. · Desayuno en casa.
Me acuesto pronto. · Ellos comen a las dos.', 'Describir hábitos con verbos regulares en presente.', 2, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-rutina-es-rutina-3', 'course-es-es-a1-es-rutina', 'Horarios y frecuencia', '## Horarios y frecuencia

**Objetivo:** Preguntar por horarios y expresar con qué frecuencia haces algo.

### La hora y la frecuencia
Para preguntar por la hora de una actividad, usa ¿A qué hora…?. Se dice a la una, pero a las dos, a las ocho. Los adverbios siempre y a veces suelen ir antes del verbo.

**Patrón:**

¿A qué hora sales? · Salgo a las ocho.
Siempre desayuno aquí. · A veces ceno tarde.', 'Preguntar por horarios y expresar con qué frecuencia haces algo.', 3, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-rutina-es-rutina-4', 'course-es-es-a1-es-rutina', 'Gustos y preferencias', '## Gustos y preferencias

**Objetivo:** Decir qué actividades y cosas te gustan.

### La concordancia con gustar
Con gustar, la cosa que agrada es el sujeto: me gusta la música (singular), me gustan las canciones (plural). Me indica quién siente el gusto. Antes de un infinitivo usamos gusta: me gusta leer.

**Patrón:**

Me gusta el café. · Me gustan los libros.
¿Te gusta bailar? · Nos gusta cocinar.', 'Decir qué actividades y cosas te gustan.', 4, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-casa-es-casa-1', 'course-es-es-a1-es-casa', 'Habitaciones y vivienda', '## Habitaciones y vivienda

**Objetivo:** Nombrar habitaciones y decir qué espacios tiene una casa.

### Género y artículo de las habitaciones
Los nombres suelen aparecer con artículo: la cocina, el dormitorio. Para hablar de lo que posee la vivienda, usamos tener: la casa tiene dos habitaciones. Tener no cambia por el objeto: tengo una cocina, tenemos dos dormitorios.

**Patrón:**

la cocina · el dormitorio · el salón
Mi casa tiene un balcón.', 'Nombrar habitaciones y decir qué espacios tiene una casa.', 1, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-casa-es-casa-2', 'course-es-es-a1-es-casa', 'Muebles y ubicación', '## Muebles y ubicación

**Objetivo:** Ubicar objetos con estar y preposiciones de lugar.

### Estar para localizar objetos
Usa estar para decir dónde se encuentra un objeto: el libro está sobre la mesa. Las preposiciones de lugar incluyen encima de, debajo de, junto a y delante de.

**Patrón:**

El libro está encima de la mesa.
Las llaves están debajo de la silla.', 'Ubicar objetos con estar y preposiciones de lugar.', 2, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-casa-es-casa-3', 'course-es-es-a1-es-casa', 'Hay, estar y necesidades', '## Hay, estar y necesidades

**Objetivo:** Distinguir existencia de ubicación y expresar una necesidad sencilla.

### Hay presenta; estar localiza
Hay presenta la existencia de algo: hay una ventana. Estar ubica algo conocido: la ventana está abierta. Para expresar una necesidad, se usa necesitar + nombre o infinitivo: necesito agua, necesito descansar.

**Patrón:**

Hay una mesa en la sala.
La mesa está junto a la ventana. · Necesito una toalla.', 'Distinguir existencia de ubicación y expresar una necesidad sencilla.', 3, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-ciudad-es-ciudad-1', 'course-es-es-a1-es-ciudad', 'Lugares de la ciudad', '## Lugares de la ciudad

**Objetivo:** Preguntar dónde está un lugar y entender respuestas breves.

### Preguntar y responder dónde
¿Dónde está…? pregunta por la ubicación de un lugar conocido. Para presentar un lugar nuevo puedes decir hay: «Hay una farmacia en la plaza». Cerca de expresa poca distancia.

**Patrón:**

¿Dónde está la estación? · Está en el centro.
Hay una farmacia cerca del hotel.', 'Preguntar dónde está un lugar y entender respuestas breves.', 1, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-ciudad-es-ciudad-2', 'course-es-es-a1-es-ciudad', 'Dar indicaciones', '## Dar indicaciones

**Objetivo:** Comprender instrucciones cortas para llegar a un lugar.

### Imperativo informal para orientar
Con tú, las instrucciones frecuentes son gira, sigue y cruza. El imperativo de ir es ve; en el trato de usted se dice gire, siga, cruce y vaya.

**Patrón:**

Sigue recto. · Gira a la derecha.
Cruza la calle. · Vaya hasta la plaza.', 'Comprender instrucciones cortas para llegar a un lugar.', 2, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-ciudad-es-ciudad-3', 'course-es-es-a1-es-ciudad', 'Transporte y posibilidad', '## Transporte y posibilidad

**Objetivo:** Decir cómo te desplazas y pedir ayuda en una estación.

### Ir en transporte y poder
Para el medio de transporte usamos ir en: voy en autobús, vamos en metro. Poder + infinitivo expresa capacidad o posibilidad. Con usted, la pregunta cortés es ¿Puede ayudarme?.

**Patrón:**

Voy en autobús al centro.
¿Puedes decirme dónde está? · ¿Puede ayudarme?', 'Decir cómo te desplazas y pedir ayuda en una estación.', 3, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-comida-es-comida-1', 'course-es-es-a1-es-comida', 'Alimentos y bebidas', '## Alimentos y bebidas

**Objetivo:** Nombrar alimentos y pedir una bebida sencilla.

### Querer y pedir algo
Querer expresa lo que deseas: quiero un café, queremos agua. Para suavizar el pedido, puedes añadir por favor o usar «Quería…» como fórmula cortés. El artículo concuerda con el nombre: un café, una botella.

**Patrón:**

Quiero un café, por favor.
Quería un zumo de naranja. · ¿Me trae agua?', 'Nombrar alimentos y pedir una bebida sencilla.', 1, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-comida-es-comida-2', 'course-es-es-a1-es-comida', 'En un bar o restaurante', '## En un bar o restaurante

**Objetivo:** Pedir comida y solicitar la cuenta.

### Quería como petición cortés
En un bar, «Quería…» es una fórmula amable aunque hablemos de un deseo actual. También puedes decir «Quiero…» o «Me pone…», según el lugar y el trato.

**Patrón:**

Quería una ensalada, por favor.
¿Me trae la cuenta? · ¿Qué recomienda?', 'Pedir comida y solicitar la cuenta.', 2, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-comida-es-comida-3', 'course-es-es-a1-es-comida', 'Cantidades y preferencias', '## Cantidades y preferencias

**Objetivo:** Expresar cantidades pequeñas y decir qué alimentos prefieres.

### Cantidades y sin
Un poco de expresa una cantidad pequeña y se usa con nombres incontables: un poco de agua, de arroz, de leche. Sin indica que algo no se añade. Para preferencias, gustar concuerda con el alimento: me gusta la fruta.

**Patrón:**

un poco de leche · café sin azúcar
Me gusta la fruta. · No me gustan las aceitunas.', 'Expresar cantidades pequeñas y decir qué alimentos prefieres.', 3, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-comida-es-comida-4', 'course-es-es-a1-es-comida', 'Precios y compras', '## Precios y compras

**Objetivo:** Preguntar cuánto cuesta algo y comprar una cantidad sencilla.

### Precio y cantidades
¿Cuánto cuesta? pregunta por un producto singular; ¿Cuánto cuestan? por varios. Para una cantidad usamos de: un kilo de manzanas, medio kilo de tomates. Euro cambia a euros en plural.

**Patrón:**

¿Cuánto cuesta el kilo? · Cuesta tres euros.
¿Cuánto cuestan las manzanas?', 'Preguntar cuánto cuesta algo y comprar una cantidad sencilla.', 4, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-planes-es-planes-1', 'course-es-es-a1-es-planes', 'Ocio y pasado', '## Ocio y pasado

**Objetivo:** Contar una actividad terminada con formas frecuentes del pasado.

### Pretérito de verbos frecuentes
El pretérito perfecto simple presenta una acción terminada: ayer fui, vi una película. Fui puede ser el pasado de ser o ir; el complemento aclara el sentido. Ver tiene la forma irregular vi.

**Patrón:**

Ayer fui al cine. · Vi una película.
El sábado comí con amigos.', 'Contar una actividad terminada con formas frecuentes del pasado.', 1, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-planes-es-planes-2', 'course-es-es-a1-es-planes', 'Planes y futuro cercano', '## Planes y futuro cercano

**Objetivo:** Expresar planes con ir a + infinitivo.

### Planes con ir a + infinitivo
El futuro próximo se forma con ir conjugado + a + infinitivo: voy a estudiar, vamos a salir. El verbo principal permanece en infinitivo. Quedar con alguien sirve para hablar de una cita acordada.

**Patrón:**

Voy a descansar. · Ella va a estudiar.
Vamos a quedar con Ana.', 'Expresar planes con ir a + infinitivo.', 2, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-es-es-a1-es-planes-es-planes-3', 'course-es-es-a1-es-planes', 'Clima, salud y necesidades', '## Clima, salud y necesidades

**Objetivo:** Describir el clima, un estado y una obligación sencilla.

### Clima, estados y obligación
Para el tiempo atmosférico decimos hace calor o hace frío. Estar describe cómo se encuentra una persona: estoy cansado/a. Tener que + infinitivo expresa una obligación o necesidad: tengo que descansar.

**Patrón:**

Hoy hace calor. · Está lloviendo.
Estoy cansado/a. · Tengo que dormir.', 'Describir el clima, un estado y una obligación sencilla.', 3, 6, '{"source_curriculum_key":"es"}'::jsonb),
('course-fr-es-a1-fr-saludos-fr-saludos-1', 'course-fr-es-a1-fr-saludos', 'Saludar según la situación', '## Saludar según la situación

**Objetivo:** Saludar y despedirte con expresiones naturales en contextos informales y formales.

### Elegir un saludo según la hora y el trato
Bonjour sirve durante el día y también como saludo general. Bonsoir se usa al llegar por la tarde o por la noche. Salut es informal; para despedirte son naturales Au revoir y À bientôt. En bonjour, on representa una vocal nasal /ɔ̃/: el aire sale también por la nariz y no se pronuncia una n final separada.

**Patrón:**

FORMAL / NEUTRO: Bonjour, Madame. · INFORMAL: Salut, Paul !
DESPEDIDA: Au revoir. · Bonsoir al llegar.', 'Saludar y despedirte con expresiones naturales en contextos informales y formales.', 1, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-saludos-fr-saludos-2', 'course-fr-es-a1-fr-saludos', 'Decir quién eres', '## Decir quién eres

**Objetivo:** Decir tu nombre y presentar a otra persona con el verbo être.

### Usar être y los pronombres sujeto
En francés el pronombre sujeto normalmente se expresa. Être cambia con la persona: je suis, tu es, il/elle est. Para decir el nombre, la expresión idiomática es Je m''appelle…; el participio Enchanté(e) concuerda con quien habla.

**Patrón:**

je suis · tu es · il / elle est
Je m''appelle Ana. · Elle est française.', 'Decir tu nombre y presentar a otra persona con el verbo être.', 2, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-saludos-fr-saludos-3', 'course-fr-es-a1-fr-saludos', 'Decir de dónde eres', '## Decir de dónde eres

**Objetivo:** Decir tu nacionalidad y preguntar por el origen de otra persona.

### Preguntar por el origen y usar de
La pregunta habitual es Tu viens d''où ? o Vous venez d''où ? El nombre del país va después de de, du, de la o des según su género y número: de France, du Chili, des États-Unis. Las nacionalidades suelen concordar en género.

**Patrón:**

Tu viens d''où ? · Je viens du Chili.
Il est espagnol. · Elle est espagnole.', 'Decir tu nacionalidad y preguntar por el origen de otra persona.', 3, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-saludos-fr-saludos-4', 'course-fr-es-a1-fr-saludos', 'Pedir ayuda y deletrear', '## Pedir ayuda y deletrear

**Objetivo:** Pedir que repitan o deletreen una palabra con cortesía.

### Usar preguntas y fórmulas de cortesía
S''il vous plaît acompaña una petición formal; s''il te plaît es informal. Para solicitar una repetición se usa Répétez… y para preguntar la escritura, Comment ça s''écrit ? El imperativo formal de répéter conserva la terminación -ez.

**Patrón:**

Excusez-moi. · Répétez, s''il vous plaît.
Comment ça s''écrit ? · Merci !', 'Pedir que repitan o deletreen una palabra con cortesía.', 4, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-datos-fr-datos-1', 'course-fr-es-a1-fr-datos', 'Los números y la edad', '## Los números y la edad

**Objetivo:** Decir tu edad y preguntar la edad de otra persona.

### Expresar la edad con avoir
En francés, la edad se expresa con avoir («tener»), no con être. Se usa avoir + número + ans: J''ai vingt ans. La pregunta informal es Quel âge as-tu ?; en trato formal, Quel âge avez-vous ?

**Patrón:**

J''ai 18 ans. · Tu as 20 ans.
Quel âge avez-vous ?', 'Decir tu edad y preguntar la edad de otra persona.', 1, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-datos-fr-datos-2', 'course-fr-es-a1-fr-datos', 'Preguntar y responder datos personales', '## Preguntar y responder datos personales

**Objetivo:** Preguntar el nombre, la profesión y el lugar de residencia.

### Formar preguntas con palabras interrogativas
Las palabras interrogativas suelen ir al comienzo: où (dónde), comment (cómo), qui (quién). Para una pregunta sencilla también se conserva el orden sujeto-verbo y se usa la entonación; est-ce que permite marcar claramente la pregunta.

**Patrón:**

Où habites-tu ? · Tu habites où ?
Est-ce que vous travaillez ici ?', 'Preguntar el nombre, la profesión y el lugar de residencia.', 2, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-datos-fr-datos-3', 'course-fr-es-a1-fr-datos', 'Decir el teléfono y los números', '## Decir el teléfono y los números

**Objetivo:** Dar un número de teléfono ficticio y pedir que lo repitan.

### Decir números de teléfono cifra por cifra
En francés los números de teléfono suelen pronunciarse en grupos de dos cifras. Para aprenderlos al comienzo, se pueden decir cifra por cifra. La pregunta es Quel est votre numéro de téléphone ?; est concuerda con numéro.

**Patrón:**

Quel est votre numéro ?
Mon numéro est le 06 12 34 56 78.', 'Dar un número de teléfono ficticio y pedir que lo repitan.', 3, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-datos-fr-datos-4', 'course-fr-es-a1-fr-datos', 'Los días y las fechas', '## Los días y las fechas

**Objetivo:** Decir el día de la semana y preguntar por una fecha sencilla.

### Usar días y fechas
Los días de la semana son masculinos y normalmente no llevan mayúscula en francés. Para decir «el lunes» como día concreto se usa lundi; para una acción habitual, le lundi. La fecha suele llevar le: Nous sommes le 2 mai.

**Patrón:**

lundi · mardi · mercredi
Quelle est la date ? · Nous sommes le 2 mai.', 'Decir el día de la semana y preguntar por una fecha sencilla.', 4, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-datos-fr-datos-5', 'course-fr-es-a1-fr-datos', 'Decir la hora y organizarse', '## Decir la hora y organizarse

**Objetivo:** Preguntar la hora y decir cuándo empieza una actividad.

### Expresar la hora con il est
Para preguntar la hora se usa Quelle heure est-il ? y se responde Il est + hora. La hora de una cita se introduce con à: à neuf heures. En francés se usa heures en plural excepto con une heure.

**Patrón:**

Quelle heure est-il ?
Il est une heure. · Il est neuf heures.
Le cours commence à neuf heures.', 'Preguntar la hora y decir cuándo empieza una actividad.', 5, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-familia-fr-familia-1', 'course-fr-es-a1-fr-familia', 'Presentar a la familia', '## Presentar a la familia

**Objetivo:** Nombrar familiares y presentar a una persona de tu familia.

### Reconocer género y artículos
Los sustantivos franceses tienen género gramatical. Aprende cada palabra con su artículo: le père (masculino), la mère (femenino). Un y une son artículos indefinidos. El artículo no siempre indica el sexo de una persona, sino el género de la palabra.

**Patrón:**

le père · la mère · un frère · une sœur
J''ai un frère et une sœur.', 'Nombrar familiares y presentar a una persona de tu familia.', 1, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-familia-fr-familia-2', 'course-fr-es-a1-fr-familia', 'Describir a las personas', '## Describir a las personas

**Objetivo:** Describir de forma sencilla el aspecto y el carácter de alguien.

### Hacer concordar los adjetivos
El adjetivo suele concordar en género y número con el sustantivo o la persona descrita. A menudo se añade -e en femenino: grand, grande. Muchos adjetivos terminados en -e no cambian: sympathique.

**Patrón:**

Il est grand. · Elle est grande.
Ils sont petits. · Elles sont petites.', 'Describir de forma sencilla el aspecto y el carácter de alguien.', 2, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-familia-fr-familia-3', 'course-fr-es-a1-fr-familia', 'Hablar de la rutina', '## Hablar de la rutina

**Objetivo:** Decir qué haces cada día y a qué hora empiezas una actividad.

### Conjugar verbos regulares en -er
En presente, los verbos regulares en -er suelen usar las terminaciones -e, -es, -e, -ons, -ez, -ent. La terminación -ent de ils/elles no se pronuncia. Ante vocal, je se convierte en j'': j''étudie.

**Patrón:**

je travaille · tu travailles · il travaille
nous travaillons · vous travaillez · ils travaillent', 'Decir qué haces cada día y a qué hora empiezas una actividad.', 3, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-etudes-fr-etudes-1', 'course-fr-es-a1-fr-etudes', 'Hablar de profesiones', '## Hablar de profesiones

**Objetivo:** Decir tu profesión o la profesión de otra persona.

### Distinguir c''est e il/elle est
C''est presenta o identifica algo y suele ir seguido de un artículo: C''est un professeur. Il est / Elle est presenta una profesión sin artículo o describe a alguien: Elle est médecin. En francés, las profesiones sin artículo son habituales tras être.

**Patrón:**

C''est un professeur.
Il est professeur. · Elle est médecin.', 'Decir tu profesión o la profesión de otra persona.', 1, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-etudes-fr-etudes-2', 'course-fr-es-a1-fr-etudes', 'Decir lo que no haces', '## Decir lo que no haces

**Objetivo:** Negar una actividad o decir que no entiendes una frase.

### Formar la negación ne… pas
La negación básica rodea al verbo conjugado con ne… pas: Je ne parle pas. Ante vocal o h muda, ne se convierte en n'': Je n''habite pas. En el habla informal, se suele omitir ne, pero conviene reconocer y usar la forma completa.

**Patrón:**

Je ne comprends pas.
Elle n''habite pas à Paris.', 'Negar una actividad o decir que no entiendes una frase.', 2, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-etudes-fr-etudes-3', 'course-fr-es-a1-fr-etudes', 'Preguntar por los horarios', '## Preguntar por los horarios

**Objetivo:** Preguntar cuándo empieza una actividad y responder con un horario.

### Preguntar con est-ce que y palabras interrogativas
Est-ce que convierte una oración en pregunta sin cambiar el orden sujeto-verbo: Est-ce que le cours commence à neuf heures ? Si hay una palabra interrogativa, va delante: À quelle heure est-ce que le cours commence ?

**Patrón:**

Est-ce que tu travailles ?
À quelle heure est-ce que le cours commence ?', 'Preguntar cuándo empieza una actividad y responder con un horario.', 3, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-etudes-fr-etudes-4', 'course-fr-es-a1-fr-etudes', 'Expresar gustos y capacidades', '## Expresar gustos y capacidades

**Objetivo:** Decir qué te gusta y qué puedes hacer en francés.

### Usar aimer y pouvoir
Aimer va seguido de un sustantivo con artículo: J''aime le café. Para expresar una actividad, se usa el infinitivo: J''aime étudier. Pouvoir se conjuga peux, peux, peut, pouvons, pouvez, peuvent y va seguido de otro infinitivo.

**Patrón:**

J''aime le français. · J''aime parler français.
Je peux étudier ce soir.', 'Decir qué te gusta y qué puedes hacer en francés.', 4, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-maison-fr-maison-1', 'course-fr-es-a1-fr-maison', 'Describir una vivienda', '## Describir una vivienda

**Objetivo:** Decir qué habitaciones y objetos hay en casa.

### Expresar existencia con il y a
Il y a significa «hay» y no cambia en singular o plural: Il y a une chambre. Il y a deux chambres. Para hablar de posesión se usa avoir: J''ai un appartement.

**Patrón:**

Il y a une cuisine.
Il y a deux chambres.', 'Decir qué habitaciones y objetos hay en casa.', 1, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-maison-fr-maison-2', 'course-fr-es-a1-fr-maison', 'Ubicar objetos y lugares', '## Ubicar objetos y lugares

**Objetivo:** Decir dónde está un objeto con preposiciones sencillas.

### Usar preposiciones para situar
Las preposiciones de lugar van antes del grupo nominal: sur la table, sous la chaise, devant la maison. De se combina con le en du y con les en des: près du café, près des écoles.

**Patrón:**

sur la table · sous la chaise
devant la maison · près du café', 'Decir dónde está un objeto con preposiciones sencillas.', 2, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-maison-fr-maison-3', 'course-fr-es-a1-fr-maison', 'Hablar del barrio', '## Hablar del barrio

**Objetivo:** Nombrar lugares del barrio y decir cómo es tu ciudad.

### Concordar adjetivos y usar c''est
C''est sirve para presentar una cosa o dar una valoración: C''est une belle ville. El adjetivo suele concordar con el sustantivo. Beau se convierte en bel ante un sustantivo masculino singular que empieza con vocal: un bel appartement.

**Patrón:**

C''est un beau quartier.
C''est une belle rue.
C''est un bel appartement.', 'Nombrar lugares del barrio y decir cómo es tu ciudad.', 3, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-repas-fr-repas-1', 'course-fr-es-a1-fr-repas', 'Nombrar alimentos y bebidas', '## Nombrar alimentos y bebidas

**Objetivo:** Nombrar alimentos cotidianos y decir qué hay en una comida.

### Usar artículos partitivos
Para una cantidad no especificada se usan du con sustantivos masculinos, de la con femeninos y de l'' ante vocal o h muda. Des se usa en plural. Para una unidad contable se emplea un/une: une pomme.

**Patrón:**

du pain · de la salade · de l''eau · des pommes
Je mange du fromage.', 'Nombrar alimentos cotidianos y decir qué hay en una comida.', 1, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-repas-fr-repas-2', 'course-fr-es-a1-fr-repas', 'Pedir en un café', '## Pedir en un café

**Objetivo:** Pedir una bebida de manera amable y comprender una pregunta del camarero.

### Pedir con je voudrais
Je voudrais («quisiera») es una fórmula cortés muy frecuente para pedir. Se usa con un sustantivo: Je voudrais un thé. También es natural Je prends… («tomo…»). En francés, un café y un thé son masculinos.

**Patrón:**

Je voudrais un café, s''il vous plaît.
Je prends un thé.', 'Pedir una bebida de manera amable y comprender una pregunta del camarero.', 2, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-repas-fr-repas-3', 'course-fr-es-a1-fr-repas', 'Hablar de gustos y cantidades', '## Hablar de gustos y cantidades

**Objetivo:** Expresar qué te gusta y pedir una cantidad sencilla.

### Expresar gustos y cantidades
Para gustos generales se usa aimer + artículo definido: J''aime le chocolat. La cantidad se expresa con un nombre de medida y de: un verre d''eau, une tasse de café. Sans («sin») va seguido directamente del sustantivo.

**Patrón:**

J''aime le thé.
un verre d''eau · une tasse de café
un café sans sucre', 'Expresar qué te gusta y pedir una cantidad sencilla.', 3, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-achats-fr-achats-1', 'course-fr-es-a1-fr-achats', 'Preguntar el precio', '## Preguntar el precio

**Objetivo:** Preguntar cuánto cuesta un objeto y comprender el precio.

### Preguntar cuánto cuesta
La pregunta más común es Ça coûte combien ? o Combien ça coûte ? Para preguntar por un objeto concreto, se puede añadir un demostrativo: Combien coûte ce sac ? El precio se expresa con coûter y euros.

**Patrón:**

Combien ça coûte ?
Ça coûte dix euros.
Combien coûte ce sac ?', 'Preguntar cuánto cuesta un objeto y comprender el precio.', 1, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-achats-fr-achats-2', 'course-fr-es-a1-fr-achats', 'Elegir ropa y colores', '## Elegir ropa y colores

**Objetivo:** Nombrar prendas, indicar un color y elegir una talla.

### Usar demostrativos y concordancia
Ce acompaña a un sustantivo masculino singular, cette a uno femenino y ces al plural: ce pantalon, cette robe, ces chaussures. El adjetivo de color normalmente va después del sustantivo y concuerda: une chemise bleue.

**Patrón:**

ce pantalon · cette robe · ces chaussures
une chemise bleue · des pantalons noirs', 'Nombrar prendas, indicar un color y elegir una talla.', 2, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-achats-fr-achats-3', 'course-fr-es-a1-fr-achats', 'Ir a lugares de la ciudad', '## Ir a lugares de la ciudad

**Objetivo:** Decir adónde vas y preguntar cómo llegar a un lugar.

### Conjugar aller y usar à
Aller es irregular: je vais, tu vas, il/elle va, nous allons, vous allez, ils/elles vont. Para indicar destino se usa à, que se contrae con le en au y con les en aux: à la gare, au marché, aux magasins.

**Patrón:**

Je vais à la gare.
Tu vas au marché.
Nous allons aux magasins.', 'Decir adónde vas y preguntar cómo llegar a un lugar.', 3, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-achats-fr-achats-4', 'course-fr-es-a1-fr-achats', 'Comprar un billete', '## Comprar un billete

**Objetivo:** Pedir un billete y preguntar por el transporte a una ciudad.

### Pedir un billete y preguntar la salida
Para pedir un billete se usa Un billet pour…, s''il vous plaît. Aller simple es de ida y aller-retour, de ida y vuelta. El verbo partir es irregular: je pars, tu pars, il part; la pregunta puede mantener el orden y usar entonación.

**Patrón:**

Un aller simple pour Lille, s''il vous plaît.
À quelle heure part le train ?', 'Pedir un billete y preguntar por el transporte a una ciudad.', 4, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-loisirs-fr-loisirs-1', 'course-fr-es-a1-fr-loisirs', 'Hablar del clima', '## Hablar del clima

**Objetivo:** Describir el clima con expresiones frecuentes y preguntar qué tiempo hace.

### Usar expresiones impersonales del clima
El tiempo se describe con expresiones impersonales: Il fait beau / froid / chaud y Il pleut. El pronombre il es obligatorio aunque no se refiera a una persona. Para preguntar, se usa Quel temps fait-il ? o Quel temps fait-il aujourd''hui ?

**Patrón:**

Il fait beau. · Il fait chaud.
Il pleut. · Il neige.', 'Describir el clima con expresiones frecuentes y preguntar qué tiempo hace.', 1, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-loisirs-fr-loisirs-2', 'course-fr-es-a1-fr-loisirs', 'Contar lo que hiciste', '## Contar lo que hiciste

**Objetivo:** Contar una actividad terminada con una expresión temporal sencilla.

### Formar el passé composé con avoir
Para hablar de una acción terminada se usa a menudo avoir en presente + participio pasado: j''ai regardé, nous avons visité. En los verbos regulares en -er, el participio suele terminar en -é. El auxiliar se elide con je: j''ai.

**Patrón:**

J''ai regardé un film.
Tu as visité le musée.
Nous avons étudié hier.', 'Contar una actividad terminada con una expresión temporal sencilla.', 2, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-fr-es-a1-fr-loisirs-fr-loisirs-3', 'course-fr-es-a1-fr-loisirs', 'Proponer un plan', '## Proponer un plan

**Objetivo:** Invitar a alguien a realizar una actividad y aceptar una propuesta.

### Hablar de planes con futur proche
El futur proche expresa un plan cercano: aller en presente + infinitivo. Je vais sortir significa «voy a salir». En el habla cotidiana, on va… ? es una invitación natural y on equivale aquí a «nosotros».

**Patrón:**

Je vais étudier ce soir.
On va au cinéma ?
Nous allons visiter le musée.', 'Invitar a alguien a realizar una actividad y aceptar una propuesta.', 3, 7, '{"source_curriculum_key":"fr"}'::jsonb),
('course-de-es-a1-de-saludos-de-saludos-1', 'course-de-es-a1-de-saludos', 'Saludar según la situación', '## Saludar según la situación

**Objetivo:** Saludar y despedirte con fórmulas naturales en situaciones formales e informales.

### Elegir saludo y despedida según el contexto
Guten Morgen se usa por la mañana y Guten Abend al llegar por la tarde o noche. Hallo es informal. Auf Wiedersehen es una despedida formal; Tschüss es informal. Guten Tag funciona como saludo neutro durante el día.

**Patrón:**

FORMAL: Guten Tag, Frau Klein. · INFORMAL: Hallo, Tom!
DESPEDIDA: Auf Wiedersehen. · Tschüss.', 'Saludar y despedirte con fórmulas naturales en situaciones formales e informales.', 1, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-saludos-de-saludos-2', 'course-de-es-a1-de-saludos', 'Decir quién eres', '## Decir quién eres

**Objetivo:** Decir tu nombre y presentar a otra persona con sein.

### Conjugar sein y usar el pronombre
El pronombre sujeto normalmente se expresa y sein es irregular: ich bin, du bist, er/sie/es ist, wir sind, ihr seid, sie/Sie sind. Sie con mayúscula significa usted/ustedes y lleva la forma sind.

**Patrón:**

ich bin · du bist · er ist
wir sind · ihr seid · Sie sind', 'Decir tu nombre y presentar a otra persona con sein.', 2, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-saludos-de-saludos-3', 'course-de-es-a1-de-saludos', 'Decir tu nombre', '## Decir tu nombre

**Objetivo:** Decir cómo te llamas y preguntar el nombre de otra persona.

### Usar heißen para decir el nombre
El verbo heißen («llamarse») cambia según la persona: ich heiße, du heißt, er/sie heißt, wir heißen, ihr heißt, Sie heißen. En la pregunta, el verbo va antes del pronombre: Wie heißt du? El trato formal usa Sie.

**Patrón:**

Ich heiße Maria. · Wie heißt du?
Wie heißen Sie, bitte?', 'Decir cómo te llamas y preguntar el nombre de otra persona.', 3, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-saludos-de-saludos-4', 'course-de-es-a1-de-saludos', 'Pedir ayuda y deletrear', '## Pedir ayuda y deletrear

**Objetivo:** Pedir que repitan o deletreen una palabra con cortesía.

### Usar bitte y el imperativo formal
Bitte significa «por favor» y también puede responder a Danke. Para pedir una repetición de forma formal se usa Sagen Sie das bitte noch einmal. En una petición formal, Sie precede al verbo en imperativo. En pronunciación, w suena /v/, ei suele sonar /aɪ/ y ie indica una i larga. El sonido ch de ich es suave /ç/; el de ach es posterior /x/.

**Patrón:**

Entschuldigung. · Noch einmal, bitte.
Sagen Sie das bitte langsamer.', 'Pedir que repitan o deletreen una palabra con cortesía.', 4, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-datos-de-datos-1', 'course-de-es-a1-de-datos', 'Preguntar por datos personales', '## Preguntar por datos personales

**Objetivo:** Preguntar el nombre, el lugar de residencia y el origen.

### Formar preguntas con W-Wörter
Las preguntas con wo («dónde») y woher («de dónde») comienzan con la palabra interrogativa, seguida del verbo y el sujeto: Wo wohnst du? Woher kommen Sie? En una respuesta, el verbo conjugado suele ocupar la segunda posición.

**Patrón:**

Wo wohnst du? · Ich wohne in Berlin.
Woher kommen Sie? · Ich komme aus Chile.', 'Preguntar el nombre, el lugar de residencia y el origen.', 1, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-datos-de-datos-2', 'course-de-es-a1-de-datos', 'Los números y la edad', '## Los números y la edad

**Objetivo:** Decir tu edad y preguntar la edad de otra persona.

### Expresar la edad con sein
En alemán, la edad se expresa con sein («ser/estar») + número + Jahre alt: Ich bin zwanzig Jahre alt. Jahre suele omitirse con eins: Ich bin ein Jahr alt. La pregunta habitual es Wie alt bist du? o Wie alt sind Sie?

**Patrón:**

Ich bin 18 Jahre alt.
Wie alt bist du? · Wie alt sind Sie?', 'Decir tu edad y preguntar la edad de otra persona.', 2, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-datos-de-datos-3', 'course-de-es-a1-de-datos', 'Decir el teléfono y deletrear', '## Decir el teléfono y deletrear

**Objetivo:** Dar un número ficticio y pedir que deletreen un nombre.

### Formar preguntas con sein y können
En una pregunta cerrada, el verbo conjugado va primero: Ist das Ihre Nummer? Con el modal können, el modal ocupa la segunda posición y el infinitivo va al final: Können Sie das buchstabieren?

**Patrón:**

Ist das Ihre Telefonnummer?
Können Sie Ihren Namen buchstabieren?', 'Dar un número ficticio y pedir que deletreen un nombre.', 3, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-datos-de-datos-4', 'course-de-es-a1-de-datos', 'Los días y las fechas', '## Los días y las fechas

**Objetivo:** Nombrar días de la semana y proponer una cita para mañana.

### Usar días y fechas con am
Los días y meses son sustantivos y llevan mayúscula. Para decir que algo ocurre un día se usa am + día: am Montag. Morgen («mañana») y heute («hoy») suelen ocupar la primera posición; el verbo conjugado permanece en segunda posición: Morgen arbeite ich.

**Patrón:**

am Montag · am Dienstag
Morgen arbeite ich. · Heute ist der 3. Mai.', 'Nombrar días de la semana y proponer una cita para mañana.', 4, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-datos-de-datos-5', 'course-de-es-a1-de-datos', 'Decir la hora y organizarse', '## Decir la hora y organizarse

**Objetivo:** Preguntar la hora y decir a qué hora empieza una actividad.

### Expresar la hora con um
Para preguntar la hora se usa Wie spät ist es? o Wie viel Uhr ist es? La hora se expresa con Es ist + hora. Para indicar a qué hora sucede algo, se usa um: um neun Uhr.

**Patrón:**

Wie spät ist es? · Es ist neun Uhr.
Der Kurs beginnt um neun Uhr.', 'Preguntar la hora y decir a qué hora empieza una actividad.', 5, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-familia-de-familia-1', 'course-de-es-a1-de-familia', 'Presentar a la familia', '## Presentar a la familia

**Objetivo:** Nombrar familiares y decir quién pertenece a tu familia.

### Aprender el género con el artículo
Los sustantivos alemanes se escriben con mayúscula y tienen género gramatical. Aprende cada palabra con su artículo: der Vater (masculino), die Mutter (femenino), das Kind (neutro). El artículo indefinido es ein para masculino/neutro y eine para femenino.

**Patrón:**

der Vater · die Mutter · das Kind
Ein Bruder · eine Schwester', 'Nombrar familiares y decir quién pertenece a tu familia.', 1, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-familia-de-familia-2', 'course-de-es-a1-de-familia', 'Describir a las personas', '## Describir a las personas

**Objetivo:** Describir a un familiar con adjetivos sencillos.

### Usar adjetivos después de sein
Después de sein, el adjetivo predicativo no recibe una terminación: Der Vater ist groß. Die Mutter ist groß. El sujeto determina el verbo sein, pero el adjetivo mantiene su forma.

**Patrón:**

Der Bruder ist freundlich.
Die Schwester ist freundlich.
Ich bin müde.', 'Describir a un familiar con adjetivos sencillos.', 2, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-familia-de-familia-3', 'course-de-es-a1-de-familia', 'Hablar de la rutina', '## Hablar de la rutina

**Objetivo:** Decir qué haces cada día y negar una actividad sencilla.

### Conjugar verbos y colocar nicht
En presente, muchos verbos añaden -e con ich, -st con du y -t con er/sie/es: ich lerne, du lernst, sie lernt. Nicht suele ir después del verbo conjugado o cerca del elemento que se niega: Ich arbeite heute nicht.

**Patrón:**

ich lerne · du lernst · sie lernt
Ich arbeite heute nicht.', 'Decir qué haces cada día y negar una actividad sencilla.', 3, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-estudios-de-estudios-1', 'course-de-es-a1-de-estudios', 'Hablar de profesiones', '## Hablar de profesiones

**Objetivo:** Decir a qué te dedicas y preguntar por la profesión de otra persona.

### Hablar de profesiones con sein
Después de sein, muchas profesiones se dicen sin artículo: Ich bin Lehrer. Sie ist Ärztin. En la pregunta, Was sind Sie von Beruf? es una forma natural y cortés de preguntar la profesión. Algunas profesiones tienen formas femeninas en -in.

**Patrón:**

Ich bin Lehrer. · Sie ist Ärztin.
Was sind Sie von Beruf?', 'Decir a qué te dedicas y preguntar por la profesión de otra persona.', 1, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-estudios-de-estudios-2', 'course-de-es-a1-de-estudios', 'Hablar de idiomas y actividades', '## Hablar de idiomas y actividades

**Objetivo:** Decir qué idiomas hablas y qué estudias.

### Conjugar sprechen y mantener el verbo en segunda posición
Sprechen es irregular en du y er/sie: ich spreche, du sprichst, er spricht. En una oración principal, el verbo conjugado ocupa la segunda posición: Heute spreche ich Deutsch. Si un infinitivo acompaña un modal, queda al final.

**Patrón:**

Ich spreche Deutsch.
Heute spricht sie Englisch.
Ich kann Deutsch sprechen.', 'Decir qué idiomas hablas y qué estudias.', 2, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-estudios-de-estudios-3', 'course-de-es-a1-de-estudios', 'Decir lo que puedes hacer', '## Decir lo que puedes hacer

**Objetivo:** Expresar una capacidad y pedir ayuda de forma sencilla.

### Usar el modal können
Können se conjuga ich kann, du kannst, er/sie kann, wir können, ihr könnt, Sie können. El modal se conjuga en segunda posición y el verbo principal va en infinitivo al final: Ich kann Deutsch sprechen.

**Patrón:**

Ich kann kochen.
Kannst du mir helfen?
Wir können heute lernen.', 'Expresar una capacidad y pedir ayuda de forma sencilla.', 3, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-estudios-de-estudios-4', 'course-de-es-a1-de-estudios', 'Preguntar por los horarios', '## Preguntar por los horarios

**Objetivo:** Preguntar a qué hora empieza el trabajo o una clase.

### Preguntar cuándo y colocar el verbo
Wann («cuándo») va al inicio; el verbo conjugado ocupa inmediatamente la segunda posición: Wann beginnt der Kurs? Si la pregunta empieza con una expresión temporal, el verbo sigue en segunda posición y el sujeto va después: Am Morgen beginnt der Kurs.

**Patrón:**

Wann beginnt die Arbeit?
Am Morgen beginnt der Kurs.
Der Kurs beginnt um acht Uhr.', 'Preguntar a qué hora empieza el trabajo o una clase.', 4, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-casa-de-casa-1', 'course-de-es-a1-de-casa', 'Describir una vivienda', '## Describir una vivienda

**Objetivo:** Decir qué habitaciones y muebles hay en casa.

### Decir qué hay con es gibt
Es gibt significa «hay» y va seguido de un complemento en acusativo. En masculino cambia el artículo: der Tisch → einen Tisch. En femenino y neutro el artículo indefinido mantiene su forma: eine Küche, ein Zimmer.

**Patrón:**

Es gibt einen Tisch.
Es gibt eine Küche und ein Zimmer.', 'Decir qué habitaciones y muebles hay en casa.', 1, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-casa-de-casa-2', 'course-de-es-a1-de-casa', 'Ubicar objetos', '## Ubicar objetos

**Objetivo:** Decir dónde está un objeto con preposiciones frecuentes.

### Usar dativo con ubicación
Para indicar una ubicación fija (wo? «¿dónde?»), auf, unter y neben rigen dativo. El artículo masculino/neutro dem y el femenino der aparecen en expresiones como auf dem Tisch y neben der Tür. Los verbos stehen, liegen y sitzen describen posición.

**Patrón:**

Das Buch liegt auf dem Tisch.
Die Tasche ist unter dem Stuhl.
Der Stuhl steht neben der Tür.', 'Decir dónde está un objeto con preposiciones frecuentes.', 2, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-casa-de-casa-3', 'course-de-es-a1-de-casa', 'Hablar del barrio', '## Hablar del barrio

**Objetivo:** Nombrar lugares del barrio y decir dónde están.

### Usar sein y expresiones de lugar
Para describir un lugar se usa sein seguido del adjetivo: Die Straße ist ruhig. In der Nähe significa «cerca». Para indicar ubicación se usa in + dativo: Der Supermarkt ist in der Stadt; la forma de ciudad suele llevar in der.

**Patrón:**

Der Bahnhof ist in der Nähe.
Der Supermarkt ist in der Stadt.
Der Park ist neben dem Bahnhof.', 'Nombrar lugares del barrio y decir dónde están.', 3, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-comida-de-comida-1', 'course-de-es-a1-de-comida', 'Nombrar alimentos y bebidas', '## Nombrar alimentos y bebidas

**Objetivo:** Nombrar alimentos cotidianos y pedir algo sencillo.

### Usar acusativo con objetos directos
El complemento directo va en acusativo. El cambio más visible es el artículo masculino: der Apfel → einen Apfel. Los artículos femeninos y neutros permanecen iguales: die Banane, das Brot. Con cantidades generales sin artículo, se puede decir Ich esse Brot.

**Patrón:**

Ich esse einen Apfel.
Ich trinke das Wasser.
Sie kauft eine Banane.', 'Nombrar alimentos cotidianos y pedir algo sencillo.', 1, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-comida-de-comida-2', 'course-de-es-a1-de-comida', 'Pedir en un café', '## Pedir en un café

**Objetivo:** Pedir una bebida de manera amable y comprender una oferta.

### Pedir con möchte
Möchten es una forma cortés para pedir: Ich möchte einen Kaffee. El verbo möchte se conjuga y el infinitivo, si aparece, va al final. El objeto masculino lleva acusativo: der Kaffee → einen Kaffee.

**Patrón:**

Ich möchte einen Kaffee.
Möchten Sie einen Tee?
Ich möchte bezahlen.', 'Pedir una bebida de manera amable y comprender una oferta.', 2, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-comida-de-comida-3', 'course-de-es-a1-de-comida', 'Hablar de gustos y cantidades', '## Hablar de gustos y cantidades

**Objetivo:** Decir qué comida te gusta y pedir una cantidad sencilla.

### Expresar gustos con gern y cantidades
Gern suele acompañar al verbo para decir que algo te gusta: Ich trinke gern Tee. Un recipiente se expresa con su artículo: ein Glas Wasser. Ohne («sin») va seguido del sustantivo; Zucker es masculino, pero aquí no lleva artículo.

**Patrón:**

Ich esse gern Brot.
ein Glas Wasser · eine Tasse Tee
Kaffee ohne Zucker', 'Decir qué comida te gusta y pedir una cantidad sencilla.', 3, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-compras-de-compras-1', 'course-de-es-a1-de-compras', 'Preguntar el precio', '## Preguntar el precio

**Objetivo:** Preguntar cuánto cuesta un objeto y comprender el precio.

### Preguntar el precio con wie viel
Wie viel kostet…? pregunta por el precio; kosten concuerda con un objeto plural. El objeto es sujeto de kosten, por lo que permanece en nominativo: Wie viel kostet der Mantel?; Wie viel kosten die Schuhe?

**Patrón:**

Wie viel kostet das?
Wie viel kostet die Tasche?
Wie viel kosten die Schuhe?', 'Preguntar cuánto cuesta un objeto y comprender el precio.', 1, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-compras-de-compras-2', 'course-de-es-a1-de-compras', 'Elegir ropa y colores', '## Elegir ropa y colores

**Objetivo:** Nombrar prendas, indicar colores y elegir una talla.

### Usar dieser y los adjetivos
Dieser («este») concuerda con el género y caso del sustantivo: dieser Mantel (masculino nominativo), diese Hose (femenino), dieses Hemd (neutro). Antes del sustantivo, el adjetivo recibe una terminación; con el artículo definido, suele ser -e en nominativo singular: das blaue Hemd.

**Patrón:**

dieser Mantel · diese Hose · dieses Hemd
das blaue Hemd · die schwarze Hose', 'Nombrar prendas, indicar colores y elegir una talla.', 2, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-compras-de-compras-3', 'course-de-es-a1-de-compras', 'Ir a lugares de la ciudad', '## Ir a lugares de la ciudad

**Objetivo:** Decir adónde vas y pedir indicaciones en una ciudad.

### Expresar destino con zu y zum
Zu suele indicar desplazamiento hacia personas o lugares. Se contrae con dem en zum y con der en zur: zum Bahnhof, zur Schule. Para dar instrucciones formales se usa el imperativo de cortesía con Sie: Gehen Sie geradeaus.

**Patrón:**

Ich gehe zum Bahnhof.
Sie geht zur Schule.
Gehen Sie geradeaus.', 'Decir adónde vas y pedir indicaciones en una ciudad.', 3, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-compras-de-compras-4', 'course-de-es-a1-de-compras', 'Comprar un billete', '## Comprar un billete

**Objetivo:** Pedir un billete de tren y preguntar a qué hora sale.

### Usar nach y verbos separables
Nach se usa normalmente con ciudades y muchos países sin artículo para indicar destino: nach Köln. Abfahren es separable: la parte conjugada fährt ocupa la segunda posición y ab va al final: Der Zug fährt um acht ab.

**Patrón:**

Ich fahre nach Berlin.
Der Zug fährt um acht Uhr ab.
Wann fährt der Bus ab?', 'Pedir un billete de tren y preguntar a qué hora sale.', 4, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-freizeit-de-freizeit-1', 'course-de-es-a1-de-freizeit', 'Hablar del clima', '## Hablar del clima

**Objetivo:** Describir el clima con expresiones frecuentes y preguntar qué tiempo hace.

### Usar es en expresiones del clima
El clima suele describirse con es impersonal: Es ist kalt, Es ist sonnig, Es regnet. La pregunta común es Wie ist das Wetter? También se pregunta Wie ist das Wetter heute? El verbo conjugado mantiene su segunda posición.

**Patrón:**

Es ist kalt. · Es ist warm.
Es regnet. · Es schneit.', 'Describir el clima con expresiones frecuentes y preguntar qué tiempo hace.', 1, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-freizeit-de-freizeit-2', 'course-de-es-a1-de-freizeit', 'Contar lo que hiciste', '## Contar lo que hiciste

**Objetivo:** Contar una actividad pasada y mencionar cuándo ocurrió.

### Formar el Perfekt con haben
El Perfekt es muy común al hablar del pasado. Se forma con haben o sein conjugado y un participio al final. Muchos verbos regulares usan ge-…-t: lernen → gelernt. El auxiliar ocupa la segunda posición y el participio va al final.

**Patrón:**

Ich habe Deutsch gelernt.
Wir haben einen Film gesehen.
Was hast du gemacht?', 'Contar una actividad pasada y mencionar cuándo ocurrió.', 2, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-de-es-a1-de-freizeit-de-freizeit-3', 'course-de-es-a1-de-freizeit', 'Proponer un plan', '## Proponer un plan

**Objetivo:** Invitar a alguien a realizar una actividad y responder a una propuesta.

### Proponer planes con wollen y preguntas
Wollen expresa intención: ich will, du willst, er/sie will, wir wollen. En una oración principal, el modal conjugado ocupa la segunda posición y el infinitivo va al final: Wir wollen heute ins Kino gehen. Una invitación también puede formarse con el verbo primero: Gehen wir…?

**Patrón:**

Wir wollen heute ins Kino gehen.
Willst du morgen kommen?
Gehen wir heute Abend ins Kino?', 'Invitar a alguien a realizar una actividad y responder a una propuesta.', 3, 7, '{"source_curriculum_key":"de"}'::jsonb),
('course-zh-es-a1-zh-greetings-zh-greetings-1', 'course-zh-es-a1-zh-greetings', 'Saludar y despedirse', '## Saludar y despedirse

**Objetivo:** Saludar según la situación y despedirte con cortesía.

### El saludo 你好 y los tonos
你好 (nǐ hǎo) es el saludo más común. El mandarín distingue palabras por el tono; en el habla, el tercer tono de nǐ cambia antes de hǎo y se pronuncia parecido a ní hǎo.

**Patrón:**

你好！→ ¡Hola!
再见！→ ¡Adiós!
早上好！→ ¡Buenos días!', 'Saludar según la situación y despedirte con cortesía.', 1, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-greetings-zh-greetings-2', 'course-zh-es-a1-zh-greetings', 'Presentarte con tu nombre', '## Presentarte con tu nombre

**Objetivo:** Decir tu nombre y preguntar cómo se llama otra persona.

### 叫 para decir el nombre
Para presentarte, di 我叫 (wǒ jiào) y después tu nombre. La forma amable de preguntar es 你叫什么名字？(Nǐ jiào shénme míngzi?)

**Patrón:**

我叫 + nombre。
你叫什么名字？→ ¿Cómo te llamas?', 'Decir tu nombre y preguntar cómo se llama otra persona.', 2, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-greetings-zh-greetings-3', 'course-zh-es-a1-zh-greetings', 'Preguntar cómo está alguien', '## Preguntar cómo está alguien

**Objetivo:** Preguntar y responder de manera sencilla cómo está otra persona.

### La pregunta con 吗 y la partícula 呢
Añade 吗 al final de una afirmación para convertirla en pregunta de sí o no. 呢 permite devolver una pregunta: 我很好，你呢？

**Patrón:**

你好吗？→ ¿Cómo estás?
我很好。你呢？→ Estoy bien. ¿Y tú?', 'Preguntar y responder de manera sencilla cómo está otra persona.', 3, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-greetings-zh-greetings-4', 'course-zh-es-a1-zh-greetings', 'Decir de dónde eres', '## Decir de dónde eres

**Objetivo:** Nombrar tu país y preguntar por el origen de alguien.

### 是 para identificar
是 (shì) equivale a «ser» cuando identificas a una persona o su nacionalidad. Para preguntar «¿de dónde eres?» se usa 你是哪里人？

**Patrón:**

我是 + país + 人。
你是哪里人？→ ¿De dónde eres?', 'Nombrar tu país y preguntar por el origen de alguien.', 4, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-details-zh-details-1', 'course-zh-es-a1-zh-details', 'Nombres y apellidos', '## Nombres y apellidos

**Objetivo:** Preguntar y decir nombre y apellido en una presentación sencilla.

### 姓 y 叫
El apellido suele decirse primero: 我姓王 (Wǒ xìng Wáng). Para el nombre completo o nombre de pila, usa 叫. En chino el apellido normalmente precede al nombre.

**Patrón:**

我姓 + apellido。
我叫 + nombre.', 'Preguntar y decir nombre y apellido en una presentación sencilla.', 1, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-details-zh-details-2', 'course-zh-es-a1-zh-details', 'Preguntar por idioma y nacionalidad', '## Preguntar por idioma y nacionalidad

**Objetivo:** Decir qué idioma hablas y preguntar si alguien habla chino.

### 会 + verbo para habilidades
会 antes de un verbo expresa una habilidad aprendida: 会说中文 es «saber hablar chino». La pregunta de sí o no termina en 吗.

**Patrón:**

我会说 + idioma。
你会说中文吗？', 'Decir qué idioma hablas y preguntar si alguien habla chino.', 2, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-details-zh-details-3', 'course-zh-es-a1-zh-details', 'Números del cero al diez', '## Números del cero al diez

**Objetivo:** Reconocer números y decir una edad sencilla.

### Números y edad
Forma los números del 11 al 99 con decenas y unidades. Para la edad, se dice número + 岁; no se usa un verbo equivalente a «tener».

**Patrón:**

十一 = 十 + 一
我二十岁。→ Tengo veinte años.', 'Reconocer números y decir una edad sencilla.', 3, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-details-zh-details-4', 'course-zh-es-a1-zh-details', 'Teléfono y números de contacto', '## Teléfono y números de contacto

**Objetivo:** Preguntar y decir un número de teléfono usando cifras.

### Preguntar un número con 多少
多少 se usa para preguntar por una cantidad no conocida. Para el teléfono, di 你的电话号码是多少？; es natural leer los dígitos uno por uno.

**Patrón:**

电话号码是多少？→ ¿Cuál es el número de teléfono?
请 + petición cortés', 'Preguntar y decir un número de teléfono usando cifras.', 4, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-details-zh-details-5', 'course-zh-es-a1-zh-details', 'Días, meses y fechas sencillas', '## Días, meses y fechas sencillas

**Objetivo:** Nombrar días de la semana y decir una fecha básica.

### Orden de la fecha en chino
La fecha va de mayor a menor: año + mes + día. Los días de la semana se forman con 星期 y el número; domingo suele ser 星期日 o 星期天.

**Patrón:**

五月十号 = 10 de mayo
星期三 = miércoles', 'Nombrar días de la semana y decir una fecha básica.', 5, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-family-zh-family-1', 'course-zh-es-a1-zh-family', 'Personas de mi familia', '## Personas de mi familia

**Objetivo:** Nombrar familiares y decir quiénes están en tu familia.

### 有 para hablar de la familia
有 (yǒu) significa «tener» o «haber». Para decir que tienes un familiar, usa 我有 + número/clasificador + familiar. La negación es 没有 (méiyǒu).

**Patrón:**

我有一个哥哥。
我没有妹妹。', 'Nombrar familiares y decir quiénes están en tu familia.', 1, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-family-zh-family-2', 'course-zh-es-a1-zh-family', 'Decir quién es quién', '## Decir quién es quién

**Objetivo:** Presentar a un familiar y expresar relaciones con 的.

### La partícula 的
的 une un poseedor con algo o alguien: 我的姐姐 significa «mi hermana mayor». Con familiares cercanos a menudo se omite 的: 我妈妈.

**Patrón:**

我 + 的 + familiar
这是我的姐姐。', 'Presentar a un familiar y expresar relaciones con 的.', 2, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-family-zh-family-3', 'course-zh-es-a1-zh-family', 'Rutinas y horarios', '## Rutinas y horarios

**Objetivo:** Hablar de actividades cotidianas y de cuándo las haces.

### Orden de tiempo y verbo
Las expresiones de tiempo suelen ir antes del verbo: 我每天学习 (estudio todos los días), 我七点起床 (me levanto a las siete).

**Patrón:**

Sujeto + tiempo + verbo。
我晚上看书。', 'Hablar de actividades cotidianas y de cuándo las haces.', 3, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-work-zh-work-1', 'course-zh-es-a1-zh-work', 'Estudios y profesiones', '## Estudios y profesiones

**Objetivo:** Decir qué estudias y nombrar una profesión frecuente.

### 是 para profesiones
Con un sustantivo de profesión, usa 是: 我是学生 (soy estudiante). En mandarín no se añade un artículo equivalente a «un/una».

**Patrón:**

我是 + profesión。
他是医生。', 'Decir qué estudias y nombrar una profesión frecuente.', 1, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-work-zh-work-2', 'course-zh-es-a1-zh-work', 'Lugares y horarios de trabajo', '## Lugares y horarios de trabajo

**Objetivo:** Decir dónde trabajas o estudias y mencionar una hora.

### En y 在
在 (zài) delante de un lugar indica dónde sucede una acción: 我在公司工作. La hora suele colocarse antes del verbo: 我八点上班.

**Patrón:**

我在 + lugar + verbo。
我八点上班。', 'Decir dónde trabajas o estudias y mencionar una hora.', 2, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-work-zh-work-3', 'course-zh-es-a1-zh-work', 'Habilidades y permisos', '## Habilidades y permisos

**Objetivo:** Expresar una habilidad y pedir permiso de manera sencilla.

### 会, 能 y 可以
会 se usa para una destreza aprendida; 能 expresa capacidad o posibilidad; 可以 suele pedir o conceder permiso. Las tres van antes del verbo.

**Patrón:**

会写汉字 = saber escribir caracteres
可以进来吗？= ¿Puedo pasar?', 'Expresar una habilidad y pedir permiso de manera sencilla.', 3, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-work-zh-work-4', 'course-zh-es-a1-zh-work', 'Aficiones y preferencias', '## Aficiones y preferencias

**Objetivo:** Hablar de una afición y decir qué te gusta hacer.

### 喜欢 + sustantivo o acción
喜欢 va antes de lo que te gusta. Si es una acción, se conserva el verbo: 我喜欢听音乐. Para negar, usa 不喜欢.

**Patrón:**

我喜欢 + actividad。
我不喜欢喝咖啡。', 'Hablar de una afición y decir qué te gusta hacer.', 4, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-home-zh-home-1', 'course-zh-es-a1-zh-home', 'Habitaciones y muebles', '## Habitaciones y muebles

**Objetivo:** Nombrar habitaciones y muebles de una vivienda.

### Clasificadores 个 y 把
En chino, los sustantivos suelen llevar un clasificador después del número. 个 es muy general; 把 se usa con objetos que se agarran, como una silla.

**Patrón:**

一个房间 = una habitación
一把椅子 = una silla', 'Nombrar habitaciones y muebles de una vivienda.', 1, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-home-zh-home-2', 'course-zh-es-a1-zh-home', 'Ubicar objetos', '## Ubicar objetos

**Objetivo:** Decir dónde están objetos usando 这, 那 y 在.

### 在 para ubicación
Para decir dónde está algo, usa sustantivo + 在 + lugar. Una palabra de posición como 上 puede ir detrás del objeto de referencia: 桌子上 (encima de la mesa).

**Patrón:**

书在桌子上。
杯子在这里。', 'Decir dónde están objetos usando 这, 那 y 在.', 2, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-home-zh-home-3', 'course-zh-es-a1-zh-home', 'Describir una vivienda', '## Describir una vivienda

**Objetivo:** Describir una vivienda y decir si algo es grande o pequeño.

### 很 con adjetivos
En una frase descriptiva, 很 suele ir entre el sujeto y el adjetivo: 房间很大. A menudo funciona como enlace natural y no significa «muy» con énfasis.

**Patrón:**

房间很大。→ La habitación es grande.
房间不大。→ La habitación no es grande.', 'Describir una vivienda y decir si algo es grande o pequeño.', 3, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-travel-zh-travel-1', 'course-zh-es-a1-zh-travel', 'Lugares de la ciudad', '## Lugares de la ciudad

**Objetivo:** Preguntar por un lugar y nombrar destinos frecuentes.

### Preguntar con 哪里
哪里 (nǎlǐ) pregunta «dónde». En una pregunta sencilla conserva el orden: lugar + 在 + 哪里. También se oye 哪儿 (nǎr), especialmente en el norte.

**Patrón:**

地铁站在哪里？
商店在哪儿？', 'Preguntar por un lugar y nombrar destinos frecuentes.', 1, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-travel-zh-travel-2', 'course-zh-es-a1-zh-travel', 'Direcciones sencillas', '## Direcciones sencillas

**Objetivo:** Comprender indicaciones sencillas para ir a un lugar.

### Indicaciones con palabras de posición
Usa 在 antes de una ubicación: 在左边, 在前面. Para dar una instrucción breve, el verbo puede ir solo: 一直走 (sigue recto).

**Patrón:**

一直走，然后向右。
银行在左边。', 'Comprender indicaciones sencillas para ir a un lugar.', 2, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-travel-zh-travel-3', 'course-zh-es-a1-zh-travel', 'Transporte y planes de viaje', '## Transporte y planes de viaje

**Objetivo:** Nombrar transportes y decir cómo vas a un lugar.

### 坐 + transporte + 去
Para decir cómo te desplazas, usa 坐 + transporte + 去 + destino. Para volver a casa, se dice 回家, sin añadir 在.

**Patrón:**

我坐地铁去公司。
他坐公共汽车回家。', 'Nombrar transportes y decir cómo vas a un lugar.', 3, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-shopping-zh-shopping-1', 'course-zh-es-a1-zh-shopping', 'Comida y bebidas', '## Comida y bebidas

**Objetivo:** Nombrar comida y decir qué quieres comer o beber.

### 吃 y 喝
吃 (chī) se usa para comer y 喝 (hē) para beber. Si dices lo que quieres, 想 va antes del verbo: 我想喝茶.

**Patrón:**

我想吃米饭。
我想喝水。', 'Nombrar comida y decir qué quieres comer o beber.', 1, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-shopping-zh-shopping-2', 'course-zh-es-a1-zh-shopping', 'Pedir en un restaurante', '## Pedir en un restaurante

**Objetivo:** Pedir un plato y usar una expresión cortés.

### Peticiones con 请给我
请给我… significa «por favor, deme…». Para pedir comida también es natural 我要…; el clasificador depende del recipiente: 一碗面条 (un tazón de fideos).

**Patrón:**

请给我菜单。
我要一碗面条。', 'Pedir un plato y usar una expresión cortés.', 2, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-shopping-zh-shopping-3', 'course-zh-es-a1-zh-shopping', 'Comprar y preguntar el precio', '## Comprar y preguntar el precio

**Objetivo:** Preguntar cuánto cuesta algo y comprar una cantidad.

### Preguntar cuánto cuesta
Para preguntar el precio, di 多少钱 al final: 这个多少钱？块 es una forma coloquial de contar yuanes.

**Patrón:**

这个多少钱？
十块 = diez yuanes', 'Preguntar cuánto cuesta algo y comprar una cantidad.', 3, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-shopping-zh-shopping-4', 'course-zh-es-a1-zh-shopping', 'Cantidades y clasificadores', '## Cantidades y clasificadores

**Objetivo:** Contar objetos sencillos usando el clasificador adecuado.

### Número + clasificador + sustantivo
Coloca un clasificador entre el número y el sustantivo. 本 se usa con libros; 杯 con bebidas; 张 con papel y superficies planas; 个 es el general.

**Patrón:**

两本书 = dos libros
一杯茶 = una taza de té', 'Contar objetos sencillos usando el clasificador adecuado.', 4, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-stories-zh-stories-1', 'course-zh-es-a1-zh-stories', 'El tiempo y las estaciones', '## El tiempo y las estaciones

**Objetivo:** Describir el tiempo con adjetivos sencillos.

### Describir el tiempo
Para describir el tiempo usa 天气 + 很 + adjetivo. Para decir que llueve, el verbo es 下雨; no necesita un sujeto equivalente a «está».

**Patrón:**

今天天气很热。
明天下雨。', 'Describir el tiempo con adjetivos sencillos.', 1, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-stories-zh-stories-2', 'course-zh-es-a1-zh-stories', 'Planes para el fin de semana', '## Planes para el fin de semana

**Objetivo:** Decir qué quieres hacer y proponer un plan sencillo.

### 想 + verbo y la partícula 吧
想 expresa un deseo antes de un verbo: 我想去公园. Al final, 吧 suaviza una propuesta: 我们去公园吧 (vamos al parque).

**Patrón:**

我想看电影。
我们一起去吧。', 'Decir qué quieres hacer y proponer un plan sencillo.', 2, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-zh-es-a1-zh-stories-zh-stories-3', 'course-zh-es-a1-zh-stories', 'Contar una actividad terminada', '## Contar una actividad terminada

**Objetivo:** Decir que hiciste una actividad sencilla recientemente.

### 了 para una acción terminada
了 después del verbo puede indicar una acción completada: 我看了电影 (vi una película). La expresión de tiempo, como 昨天, suele ir antes del sujeto o del verbo.

**Patrón:**

昨天我看了电影。
我吃了饭。', 'Decir que hiciste una actividad sencilla recientemente.', 3, 7, '{"source_curriculum_key":"zh"}'::jsonb),
('course-ja-es-a1-ja-greetings-ja-greetings-1', 'course-ja-es-a1-ja-greetings', 'Saludar y despedirse', '## Saludar y despedirse

**Objetivo:** Elegir saludos y despedidas sencillas según el momento.

### Saludos según el momento
こんにちは es un saludo habitual durante el día. おはようございます se usa por la mañana y es cortés; con amigos se suele decir おはよう. こんばんは se usa al saludar por la tarde-noche.

**Patrón:**

おはようございます。→ Buenos días.
こんにちは。→ Hola.
こんばんは。→ Buenas tardes/noches.', 'Elegir saludos y despedidas sencillas según el momento.', 1, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-greetings-ja-greetings-2', 'course-ja-es-a1-ja-greetings', 'Decir tu nombre', '## Decir tu nombre

**Objetivo:** Presentarte y preguntar el nombre de otra persona.

### Presentarse con は y です
Para presentarte, usa わたしは + nombre + です. La partícula は marca el tema y se pronuncia wa. En una primera presentación, はじめまして y どうぞよろしくお願いします son fórmulas naturales.

**Patrón:**

わたしはマリアです。
はじめまして。', 'Presentarte y preguntar el nombre de otra persona.', 2, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-greetings-ja-greetings-3', 'course-ja-es-a1-ja-greetings', 'Preguntar cómo está alguien', '## Preguntar cómo está alguien

**Objetivo:** Preguntar cómo está una persona y responder con cortesía.

### Preguntas corteses con か
Añade か al final de una frase cortés con です para hacer una pregunta: 元気ですか. はい es «sí» e いいえ es «no».

**Patrón:**

元気です。→ Estoy bien.
元気ですか。→ ¿Está bien?', 'Preguntar cómo está una persona y responder con cortesía.', 3, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-greetings-ja-greetings-4', 'course-ja-es-a1-ja-greetings', 'Dar las gracias y pedir disculpas', '## Dar las gracias y pedir disculpas

**Objetivo:** Usar expresiones básicas de agradecimiento y disculpa.

### Expresiones de cortesía
ありがとうございます expresa agradecimiento cortés. すみません sirve para disculparse o llamar la atención. お願いします se usa al pedir algo o al cerrar una presentación.

**Patrón:**

ありがとうございます。→ Muchas gracias.
すみません。→ Disculpe / lo siento.', 'Usar expresiones básicas de agradecimiento y disculpa.', 4, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-details-ja-details-1', 'course-ja-es-a1-ja-details', 'Países y nacionalidades', '## Países y nacionalidades

**Objetivo:** Decir de dónde eres y preguntar por el país de alguien.

### País + 人 y から来ました
Para decir nacionalidad, añade 人 al país: スペイン人. Para decir de dónde vienes, usa país + から来ました. から marca el origen.

**Patrón:**

スペイン人です。→ Soy español/a.
スペインから来ました。→ Vengo de España.', 'Decir de dónde eres y preguntar por el país de alguien.', 1, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-details-ja-details-2', 'course-ja-es-a1-ja-details', 'Idiomas y estudios', '## Idiomas y estudios

**Objetivo:** Decir qué idioma estudias y preguntar si alguien habla japonés.

### を con actividades
La partícula を marca el objeto directo de un verbo. Se escribe を y normalmente se pronuncia o: 日本語を勉強します (estudio japonés).

**Patrón:**

日本語を勉強します。
スペイン語を話します。', 'Decir qué idioma estudias y preguntar si alguien habla japonés.', 2, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-details-ja-details-3', 'course-ja-es-a1-ja-details', 'Números y edad', '## Números y edad

**Objetivo:** Contar hasta cien y decir tu edad de manera sencilla.

### Números y edad
Para preguntar la edad se dice 何歳ですか. La respuesta se forma con número + 歳 + です. Veinte años tiene una lectura especial: 二十歳 (はたち).

**Patrón:**

二十歳です。→ Tengo veinte años.
何歳ですか。→ ¿Cuántos años tiene?', 'Contar hasta cien y decir tu edad de manera sencilla.', 3, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-details-ja-details-4', 'course-ja-es-a1-ja-details', 'Teléfono y datos de contacto', '## Teléfono y datos de contacto

**Objetivo:** Preguntar un número de teléfono y pedir que lo repitan.

### の para unir sustantivos
La partícula の une dos sustantivos y expresa relación: 電話番号 es literalmente «número de teléfono». Para preguntar, usa 何ですか; para pedir repetición, もう一度お願いします.

**Patrón:**

電話 + 番号 = 電話番号
もう一度お願いします。', 'Preguntar un número de teléfono y pedir que lo repitan.', 4, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-details-ja-details-5', 'course-ja-es-a1-ja-details', 'Días, meses y fechas', '## Días, meses y fechas

**Objetivo:** Nombrar un día de la semana y decir una fecha sencilla.

### Fechas y partícula に
En japonés, el año va primero, luego el mes y el día. Para indicar cuándo ocurre algo, に puede ir después de la fecha o el día: 月曜日に行きます.

**Patrón:**

五月五日 = 5 de mayo
月曜日に行きます。', 'Nombrar un día de la semana y decir una fecha sencilla.', 5, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-family-ja-family-1', 'course-ja-es-a1-ja-family', 'Personas de mi familia', '## Personas de mi familia

**Objetivo:** Nombrar familiares y decir quiénes están en tu familia.

### Hablar de la familia propia
Al hablar de tu propia familia con otras personas, suelen usarse formas como 母 y 父. Para decir que tienes un familiar, puedes usar がいます, que indica que una persona existe.

**Patrón:**

兄がいます。→ Tengo un hermano mayor.
妹がいます。→ Tengo una hermana menor.', 'Nombrar familiares y decir quiénes están en tu familia.', 1, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-family-ja-family-2', 'course-ja-es-a1-ja-family', 'Familia y posesión', '## Familia y posesión

**Objetivo:** Presentar a un familiar y decir a quién pertenece algo.

### La partícula の
の conecta sustantivos y expresa posesión o relación: 家族の写真 (foto de la familia), 母の名前 (nombre de mi madre).

**Patrón:**

わたしの家族。
母の写真。', 'Presentar a un familiar y decir a quién pertenece algo.', 2, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-family-ja-family-3', 'course-ja-es-a1-ja-family', 'Actividades cotidianas', '## Actividades cotidianas

**Objetivo:** Hablar de una rutina con verbos corteses en presente.

### Verbos corteses en ます
La forma ます expresa presente o futuro de manera cortés. El verbo no cambia según la persona: わたしは食べます y 友だちは食べます.

**Patrón:**

毎日、学校へ行きます。
朝ごはんを食べます。', 'Hablar de una rutina con verbos corteses en presente.', 3, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-work-ja-work-1', 'course-ja-es-a1-ja-work', 'Estudios y profesiones', '## Estudios y profesiones

**Objetivo:** Decir qué estudias y nombrar una profesión frecuente.

### Sustantivo + です
Para decir profesión u ocupación, usa sustantivo + です. No hay artículo: 学生です significa «soy estudiante».

**Patrón:**

学生です。→ Soy estudiante.
先生です。→ Es profesor/a.', 'Decir qué estudias y nombrar una profesión frecuente.', 1, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-work-ja-work-2', 'course-ja-es-a1-ja-work', 'Dónde estudias o trabajas', '## Dónde estudias o trabajas

**Objetivo:** Decir el lugar donde estudias o trabajas.

### で para el lugar de una acción
La partícula で marca el lugar donde se realiza una actividad: 図書館で勉強します (estudio en la biblioteca). No se usa で para indicar dónde está una cosa.

**Patrón:**

学校で勉強します。
会社で働きます。', 'Decir el lugar donde estudias o trabajas.', 2, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-work-ja-work-3', 'course-ja-es-a1-ja-work', 'Habilidades y actividades', '## Habilidades y actividades

**Objetivo:** Decir qué sabes hacer con una expresión sencilla.

### Expresar habilidad con できます
できます expresa que puedes hacer algo. Para una habilidad, usa sustantivo + ができます; con una acción, puedes usar la forma de diccionario + ことができます.

**Patrón:**

料理ができます。
泳ぐことができます。', 'Decir qué sabes hacer con una expresión sencilla.', 3, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-work-ja-work-4', 'course-ja-es-a1-ja-work', 'Aficiones y gustos', '## Aficiones y gustos

**Objetivo:** Hablar de algo que te gusta y proponer una actividad.

### 好きです y が
Para expresar gustos, se usa sustantivo + が好きです. Aunque en español decimos «me gusta», en japonés la cosa que gusta se marca con が.

**Patrón:**

音楽が好きです。
映画が好きです。', 'Hablar de algo que te gusta y proponer una actividad.', 4, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-home-ja-home-1', 'course-ja-es-a1-ja-home', 'Habitaciones y muebles', '## Habitaciones y muebles

**Objetivo:** Nombrar habitaciones y muebles de una vivienda.

### Describir con あります
あります indica que existe o hay una cosa. La cosa suele llevar が: 机があります (hay un escritorio). Para una descripción sencilla, 小さいです significa «es pequeño/a».

**Patrón:**

部屋に机があります。
家は小さいです。', 'Nombrar habitaciones y muebles de una vivienda.', 1, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-home-ja-home-2', 'course-ja-es-a1-ja-home', 'Dónde están las cosas', '## Dónde están las cosas

**Objetivo:** Ubicar un objeto dentro o encima de un lugar.

### Partículas de lugar に y の
La estructura lugar + に + objeto + が + あります indica dónde hay algo. の une el lugar con una posición: 机の上 (encima del escritorio).

**Patrón:**

机の上に本があります。
かばんの中に本があります。', 'Ubicar un objeto dentro o encima de un lugar.', 2, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-home-ja-home-3', 'course-ja-es-a1-ja-home', 'Personas y animales en casa', '## Personas y animales en casa

**Objetivo:** Decir dónde está una persona o una mascota.

### います para seres vivos
Usa います para personas y animales; usa あります para objetos. El lugar va con に y el ser vivo suele llevar が: 庭に猫がいます.

**Patrón:**

猫がいます。
庭に子どもがいます。', 'Decir dónde está una persona o una mascota.', 3, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-travel-ja-travel-1', 'course-ja-es-a1-ja-travel', 'Lugares de la ciudad', '## Lugares de la ciudad

**Objetivo:** Preguntar dónde está un lugar frecuente.

### Preguntar dónde está algo
どこ significa «dónde». Para preguntar por un lugar, di lugar + はどこですか. あそこ señala un lugar alejado de quien habla y de quien escucha.

**Patrón:**

駅はどこですか。
学校はあそこです。', 'Preguntar dónde está un lugar frecuente.', 1, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-travel-ja-travel-2', 'course-ja-es-a1-ja-travel', 'Transporte y desplazamientos', '## Transporte y desplazamientos

**Objetivo:** Decir a dónde vas y qué transporte usas.

### へ y で para desplazarse
へ marca el destino y se pronuncia e. で indica el medio de transporte: バスで駅へ行きます (voy a la estación en autobús).

**Patrón:**

駅へ行きます。
電車で学校へ行きます。', 'Decir a dónde vas y qué transporte usas.', 2, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-travel-ja-travel-3', 'course-ja-es-a1-ja-travel', 'Pedir indicaciones y ayuda', '## Pedir indicaciones y ayuda

**Objetivo:** Pedir ayuda y entender una indicación breve.

### Peticiones con てください
Para pedir una acción de manera cortés, se usa el verbo en forma て + ください. En instrucciones iniciales puedes aprender frases completas como まっすぐ行ってください.

**Patrón:**

右へ行ってください。
もう一度言ってください。', 'Pedir ayuda y entender una indicación breve.', 3, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-shopping-ja-shopping-1', 'course-ja-es-a1-ja-shopping', 'Comida y bebidas', '## Comida y bebidas

**Objetivo:** Nombrar alimentos y pedir algo para comer o beber.

### を con comida y bebida
La partícula を marca lo que comes o bebes: 水を飲みます, ごはんを食べます. Para pedir algo de forma sencilla, sustantivo + をください.

**Patrón:**

水をください。
お茶を飲みます。', 'Nombrar alimentos y pedir algo para comer o beber.', 1, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-shopping-ja-shopping-2', 'course-ja-es-a1-ja-shopping', 'Comprar y preguntar el precio', '## Comprar y preguntar el precio

**Objetivo:** Preguntar cuánto cuesta algo y comprarlo.

### Preguntar el precio con いくら
いくら pregunta el precio. Usa これはいくらですか (¿cuánto cuesta esto?). La moneda se nombra con 円; el precio va antes de です.

**Patrón:**

これはいくらですか。
五百円です。', 'Preguntar cuánto cuesta algo y comprarlo.', 2, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-shopping-ja-shopping-3', 'course-ja-es-a1-ja-shopping', 'Cantidades y contadores', '## Cantidades y contadores

**Objetivo:** Pedir cantidades pequeñas de alimentos y bebidas.

### Contadores básicos
Los objetos se cuentan con un contador. 一つ y 二つ sirven para muchas cosas; 杯 cuenta vasos o tazas. El contador va después del número.

**Patrón:**

りんごを一つ。
水を一杯。', 'Pedir cantidades pequeñas de alimentos y bebidas.', 3, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-shopping-ja-shopping-4', 'course-ja-es-a1-ja-shopping', 'Restaurante y preferencias', '## Restaurante y preferencias

**Objetivo:** Pedir comida y expresar qué quieres comer.

### たいです para expresar deseos
Para decir que quieres hacer algo, usa la raíz del verbo + たいです: 食べます → 食べたいです (quiero comer). El objeto suele llevar を.

**Patrón:**

すしを食べたいです。
水を飲みたいです。', 'Pedir comida y expresar qué quieres comer.', 4, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-stories-ja-stories-1', 'course-ja-es-a1-ja-stories', 'El tiempo y las estaciones', '## El tiempo y las estaciones

**Objetivo:** Describir el tiempo con adjetivos sencillos.

### Adjetivos y tiempo
暑い y 寒い son adjetivos que terminan en い; pueden ir antes de です: 今日は暑いです. Para hablar de lluvia, 雨です significa que llueve o que está lluvioso.

**Patrón:**

今日は暑いです。
冬は寒いです。', 'Describir el tiempo con adjetivos sencillos.', 1, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-stories-ja-stories-2', 'course-ja-es-a1-ja-stories', 'Planes para el fin de semana', '## Planes para el fin de semana

**Objetivo:** Proponer un plan y decir qué quieres hacer.

### Invitar con ましょう
ましょう se añade a la raíz del verbo para hacer una propuesta: 行きましょう (vamos). Para decir lo que quieres hacer, usa la forma たいです.

**Patrón:**

映画を見ましょう。
いっしょに行きましょう。', 'Proponer un plan y decir qué quieres hacer.', 2, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ja-es-a1-ja-stories-ja-stories-3', 'course-ja-es-a1-ja-stories', 'Contar una actividad pasada', '## Contar una actividad pasada

**Objetivo:** Decir qué hiciste ayer y negar una actividad pasada.

### Pasado cortés: ました
Para expresar una acción pasada, cambia la forma ます a ました: 見ます → 見ました. Para negar en pasado, usa ませんでした: 行きませんでした.

**Patrón:**

昨日、映画を見ました。
昨日、学校へ行きませんでした。', 'Decir qué hiciste ayer y negar una actividad pasada.', 3, 7, '{"source_curriculum_key":"ja"}'::jsonb),
('course-ar-es-a1-ar-greetings-ar-greetings-1', 'course-ar-es-a1-ar-greetings', 'Saludar según la situación', '## Saludar según la situación

**Objetivo:** Saludar y despedirte con expresiones habituales del árabe estándar moderno (MSA).

### Saludos y orientación de la escritura
En árabe estándar moderno (MSA), muchas expresiones de saludo son fórmulas completas. El árabe se escribe de derecha a izquierda; las letras se conectan dentro de la palabra, aunque algunas no se unen con la letra siguiente. Empieza leyendo la línea desde su extremo derecho.

**Patrón:**

مَرْحَبًا = hola · صَبَاحُ الْخَيْرِ = buenos días
اتجاه الكتابة: ← من اليمين إلى اليسار', 'Saludar y despedirte con expresiones habituales del árabe estándar moderno (MSA).', 1, 8, '{"source_curriculum_key":"ar"}'::jsonb),
('course-ar-es-a1-ar-greetings-ar-greetings-2', 'course-ar-es-a1-ar-greetings', 'Decir quién soy', '## Decir quién soy

**Objetivo:** Decir tu nombre y preguntar cómo se llama otra persona.

### Pronombres y presentación nominal
Los pronombres أَنَا (yo) y أَنْتَ (tú, hombre) suelen aparecer antes del nombre o adjetivo. En presente, una frase nominal no necesita el verbo «ser»: أَنَا طَالِبٌ significa «soy estudiante». El posesivo ـي al final de اِسْمِي significa «mi».

**Patrón:**

أَنَا + nombre/adjetivo · أَنَا طَالِبٌ = soy estudiante
اِسْمِي + nombre = me llamo… · مَا اسْمُكَ؟ = ¿cómo te llamas? (hombre)', 'Decir tu nombre y preguntar cómo se llama otra persona.', 2, 8, '{"source_curriculum_key":"ar"}'::jsonb),
('course-ar-es-a1-ar-greetings-ar-greetings-3', 'course-ar-es-a1-ar-greetings', 'Cortesía y pedir que repitan', '## Cortesía y pedir que repitan

**Objetivo:** Dar las gracias y pedir que repitan una frase lentamente.

### Petición cortés e imperativo
En MSA, una petición breve puede usar el imperativo. Para hablar con un hombre, أَعِدْ significa «repite» y تَكَلَّمْ, «habla». Añadir مِنْ فَضْلِكَ («por favor», a un hombre) suaviza la petición.

**Patrón:**

Imperativo + مِنْ فَضْلِكَ
أَعِدْ = repite · تَكَلَّمْ بِبُطْءٍ = habla despacio', 'Dar las gracias y pedir que repitan una frase lentamente.', 3, 8, '{"source_curriculum_key":"ar"}'::jsonb),
('course-ar-es-a1-ar-greetings-ar-greetings-4', 'course-ar-es-a1-ar-greetings', 'Letras, sonidos y números', '## Letras, sonidos y números

**Objetivo:** Reconocer letras árabes iniciales y contar del uno al cinco.

### Leer letras y vocales breves
El alfabeto árabe tiene 28 letras y se lee de derecha a izquierda. Las vocales breves suelen escribirse como signos encima o debajo de consonantes en materiales para principiantes, pero a menudo se omiten en textos cotidianos. La forma de varias letras cambia según su posición en la palabra.

**Patrón:**

بَ = ba · بِ = bi · بُ = bu
ا، ب، ت، ث → se leen de derecha a izquierda', 'Reconocer letras árabes iniciales y contar del uno al cinco.', 4, 8, '{"source_curriculum_key":"ar"}'::jsonb),
('course-ar-es-a1-ar-details-ar-details-1', 'course-ar-es-a1-ar-details', 'Nombre, origen e idiomas', '## Nombre, origen e idiomas

**Objetivo:** Preguntar por el origen y decir qué idiomas hablas.

### Preguntar con مِنْ أَيْنَ
La expresión interrogativa مِنْ أَيْنَ significa «de dónde». La respuesta comienza con أَنَا مِنْ («soy de»). Los nombres de idiomas suelen llevar artículo definido cuando son el objeto de أَتَكَلَّمُ («hablo»).

**Patrón:**

مِنْ أَيْنَ أَنْتَ؟ → أَنَا مِنْ + país
أَتَكَلَّمُ + الْعَرَبِيَّةَ / الْإِسْبَانِيَّةَ', 'Preguntar por el origen y decir qué idiomas hablas.', 1, 8, '{"source_curriculum_key":"ar"}'::jsonb),
('course-ar-es-a1-ar-details-ar-details-2', 'course-ar-es-a1-ar-details', 'Números, teléfono y dirección', '## Números, teléfono y dirección

**Objetivo:** Decir un número de teléfono ficticio y preguntar dónde está una dirección.

### Posesivo ـي y preguntas con مَا
El sufijo ـي unido a un nombre significa «mi»: هَاتِفِي, «mi teléfono»; عُنْوَانِي, «mi dirección». Para preguntar por un dato, مَا precede al nombre: مَا رَقْمُ هَاتِفِكَ؟ («¿cuál es tu número?» a un hombre).

**Patrón:**

nombre + ـي = mi nombre · هَاتِفِي = mi teléfono
مَا + nombre…؟ = ¿cuál / qué…?', 'Decir un número de teléfono ficticio y preguntar dónde está una dirección.', 2, 8, '{"source_curriculum_key":"ar"}'::jsonb),
('course-ar-es-a1-ar-details-ar-details-3', 'course-ar-es-a1-ar-details', 'Formularios, citas y ayuda', '## Formularios, citas y ayuda

**Objetivo:** Reconocer datos básicos de un formulario y pedir ayuda.

### Pedir algo con هَلْ يُمْكِنُكَ
هَلْ يُمْكِنُكَ أَنْ…؟ permite preguntar cortésmente «¿puedes…?» a un hombre. Después de أَنْ aparece el verbo en subjuntivo; para A1 puedes aprender la expresión completa هَلْ يُمْكِنُكَ أَنْ تُسَاعِدَنِي؟

**Patrón:**

هَلْ يُمْكِنُكَ أَنْ + verbo…؟
سَاعِدْنِي = ayúdame · مِنْ فَضْلِكَ = por favor (a un hombre)', 'Reconocer datos básicos de un formulario y pedir ayuda.', 3, 8, '{"source_curriculum_key":"ar"}'::jsonb),
('course-ar-es-a1-ar-details-ar-details-4', 'course-ar-es-a1-ar-details', 'Cómo estás y qué hora es', '## Cómo estás y qué hora es

**Objetivo:** Preguntar cómo está alguien y decir una hora en punto.

### Preguntar por el estado y la hora
كَيْفَ حَالُكَ؟ pregunta «¿cómo estás?» a un hombre; con una mujer, كَيْفَ حَالُكِ؟. Para preguntar la hora se dice كَمِ السَّاعَةُ؟ y se responde con السَّاعَةُ seguida del número ordinal femenino.

**Patrón:**

كَيْفَ حَالُكَ؟ → أَنَا بِخَيْرٍ، شُكْرًا.
كَمِ السَّاعَةُ؟ → السَّاعَةُ الثَّامِنَةُ.', 'Preguntar cómo está alguien y decir una hora en punto.', 4, 8, '{"source_curriculum_key":"ar"}'::jsonb),
('course-ar-es-a1-ar-details-ar-details-5', 'course-ar-es-a1-ar-details', 'Meses, días y fechas', '## Meses, días y fechas

**Objetivo:** Nombrar días y meses y dar una fecha sencilla.

### Fechas con فِي y يوم
فِي significa «en» y se usa con un mes: فِي يَنَايِرَ. Para un día de la semana, يَوْمُ الْجُمُعَةِ significa «el viernes». El orden habitual al expresar el día puede variar según la frase.

**Patrón:**

فِي + mes = en + mes
يَوْمُ + día = el + día · عِيدُ مِيلَادِي فِي… = mi cumpleaños es en…', 'Nombrar días y meses y dar una fecha sencilla.', 5, 8, '{"source_curriculum_key":"ar"}'::jsonb),
('course-ar-es-a1-ar-family-ar-family-1', 'course-ar-es-a1-ar-family', 'Personas de mi familia', '## Personas de mi familia

**Objetivo:** Nombrar familiares y decir quiénes forman parte de tu familia.

### Género y concordancia básica
Los nombres árabes tienen género gramatical. هَذَا («este») acompaña a un nombre masculino, como أَب; هَذِهِ («esta») acompaña a un nombre femenino, como أُمّ. El sufijo ـي expresa «mi».

**Patrón:**

هَذَا + masculino · هَذِهِ + femenino
أَبِي = mi padre · أُمِّي = mi madre', 'Nombrar familiares y decir quiénes forman parte de tu familia.', 1, 8, '{"source_curriculum_key":"ar"}'::jsonb),
('course-ar-es-a1-ar-family-ar-family-2', 'course-ar-es-a1-ar-family', 'De dónde soy y dónde vivo', '## De dónde soy y dónde vivo

**Objetivo:** Decir tu país, ciudad y nacionalidad con frases sencillas.

### Concordar el gentilicio
Los gentilicios concuerdan con el género de la persona. إِسْبَانِيٌّ es masculino; إِسْبَانِيَّةٌ es femenino. Para decir dónde vives, usa أَسْكُنُ فِي («vivo en»).

**Patrón:**

masculino: أَنَا إِسْبَانِيٌّ · femenino: أَنَا إِسْبَانِيَّةٌ
أَسْكُنُ فِي + ciudad', 'Decir tu país, ciudad y nacionalidad con frases sencillas.', 2, 8, '{"source_curriculum_key":"ar"}'::jsonb)
ON CONFLICT (id) DO NOTHING;
