#import "report-theme.typ": report-theme

#show: report-theme.with(
  title: "Farmácia Popular no Mapa: aplicação web para localização de estabelecimentos participantes",
  author: "Jennifer de Sousa e Ryan Gabriel Goiana Gomes",
  rhythm: "longform",
  running-header: false,
)

#align(center)[
  #text(weight: "bold")[FARMÁCIA POPULAR NO MAPA: APLICAÇÃO WEB PARA LOCALIZAÇÃO DE ESTABELECIMENTOS PARTICIPANTES]
  #v(0.6em)
  Jennifer de Sousa; Ryan Gabriel Goiana Gomes
]

#v(0.8em)

*Resumo:* Este trabalho apresenta a atualização de um protótipo web responsivo para localização de estabelecimentos participantes do Programa Farmácia Popular do Brasil, com recorte inicial em Campina Grande/PB. A aplicação foi desenvolvida como página estática para navegador e GitHub Pages, utilizando uma base nacional estruturada em SQLite com 27.538 registros, distribuídos pelas 27 unidades federativas, e uma exportação municipal em JSON. A fonte dos dados foi a publicação oficial do Ministério da Saúde, cuja lista utilizada corresponde à atualização de 02/10/2026. No recorte municipal foram identificados 34 estabelecimentos, dos quais 25 possuem coordenadas preparadas para exibição no Google Maps. O protótipo permite consultar marcadores, visualizar endereço e abrir rotas por link externo, sem chamada individual à Routes API. A validação técnica confirmou o carregamento das áreas de cronograma, meses, Gantt e materiais. Os resultados indicaram viabilidade da solução para demonstração educacional e futura expansão, embora permaneçam limitações relacionadas à atualização cadastral, à geocodificação parcial, à ausência de backend, à dependência de configuração da chave do mapa e à inexistência de confirmação de estoque ou funcionamento em tempo real.

*Palavras-chave:* Farmácia Popular; mapas digitais; aplicação web; dados públicos; engenharia de software.

*Área de conhecimento:* Ciências Exatas e da Terra — Ciência da Computação — Engenharia de Software.

= Introdução

O acesso rápido a informações sobre estabelecimentos de saúde pode reduzir o tempo de busca e apoiar decisões cotidianas de usuários que procuram medicamentos e serviços próximos. Nesse contexto, o Programa Farmácia Popular do Brasil reúne estabelecimentos participantes em diferentes municípios, mas a consulta à lista oficial nem sempre oferece uma visualização geográfica direta para o cidadão. O projeto integrador do curso de Sistemas de Informação da Unifacisa foi organizado para responder a esse problema por meio de uma interface simples, responsiva e acessível pelo navegador, com foco inicial em Campina Grande/PB.

A questão orientadora foi: como transformar uma listagem oficial de estabelecimentos em uma experiência de consulta geográfica rápida, sem exigir a construção imediata de um aplicativo móvel ou de um backend? O objetivo geral foi desenvolver e validar uma aplicação web demonstrativa capaz de localizar e exibir no mapa as farmácias participantes do programa no recorte definido. Como objetivos específicos, buscou-se: (a) organizar a base nacional em estrutura SQLite; (b) gerar um recorte municipal leve para publicação estática; (c) integrar o Google Maps e a localização do navegador; (d) disponibilizar links externos para cálculo de rotas; e (e) documentar limitações, procedimentos de manutenção e possibilidades de expansão.

= Delineamento e procedimentos

Foi adotada uma abordagem aplicada, de natureza exploratória e orientada ao desenvolvimento de software. O público-alvo considerado foi formado por pessoas que procuram informação rápida sobre farmácias participantes em Campina Grande/PB, especialmente usuários de dispositivos móveis. O processo foi executado em etapas ordenadas.

Primeiramente, foi identificada a publicação oficial do Ministério da Saúde denominada *Lista de Farmácias Participantes do Programa Farmácia Popular do Brasil* e utilizada a planilha `Farmacias participantes do PFPB - 02.10.2026.xlsx`, indicada na fonte como lista de 02/10/2026. Em seguida, os campos de CNPJ, razão social, endereço, bairro, município e UF foram importados para um banco SQLite nacional. Consultas por município e UF produziram o arquivo JSON com os 34 registros de Campina Grande/PB. A etapa de preparação geográfica associou coordenadas a 25 registros locais, mantendo os demais sinalizados para conferência.

Na implementação, foi construída uma página estática em HTML, CSS e JavaScript, com componentes responsivos, marcadores, busca de localização do navegador e cartão de detalhes. O Google Maps foi configurado por meio de uma Maps Demo Key em `config.js`. Para evitar custos adicionais por interação, o botão de rota abre uma URL externa do Google Maps, sem solicitar a Routes API a cada clique. Como instrumento de coleta e validação, foram utilizados a planilha oficial, consultas SQLite, inspeção dos arquivos JSON e testes funcionais em navegador Chromium headless. A análise foi qualitativa e técnica, considerando carregamento, consistência dos registros, funcionamento dos controles e adequação ao objetivo de demonstração.

= Resultados e discussão

<<<<<<< Updated upstream
O resultado foi um protótipo funcional, responsivo e compatível com a proposta de primeira disponibilização no GitHub Pages. A separação entre SQLite nacional e JSON municipal produziu uma solução adequada ao ambiente estático: o banco preservou a abrangência de 27.538 registros para futuras expansões, enquanto a página carregou apenas o recorte de 34 estabelecimentos necessário à demonstração inicial. Essa decisão reduziu a complexidade do navegador e manteve a possibilidade de geração de novos recortes por município e UF.
=======
O resultado foi um protótipo funcional, responsivo e utilizado na apresentação acadêmica realizada em dezembro de 2026, mantendo a compatibilidade com a proposta de disponibilização no GitHub Pages. A separação entre SQLite nacional e JSON municipal produziu uma solução adequada ao ambiente estático: o banco preservou a abrangência de 27.538 registros para futuras expansões, enquanto a página carregou apenas o recorte de 34 estabelecimentos necessário à demonstração. Essa decisão reduziu a complexidade do navegador e manteve a possibilidade de geração de novos recortes por município e UF.
>>>>>>> Stashed changes

A integração com o mapa tornou a consulta mais concreta do que a listagem textual original. Os 25 registros com coordenadas preparadas puderam ser representados por marcadores e associados a endereço, bairro, CNPJ e data da base. A localização do navegador e os links de rota ampliaram a utilidade prática sem introduzir uma chamada de rota própria a cada ação. A validação técnica também confirmou que o cronograma, os meses, o gráfico de Gantt e a área de materiais e recursos foram carregados corretamente, corrigindo o problema anterior de conteúdo que permanecia ausente.

A principal vantagem foi combinar uma fonte pública oficial, uma estrutura nacional reutilizável e uma interface de consulta rápida em uma arquitetura simples de publicar e manter. A solução também foi compatível com uma demonstração acadêmica sem fins lucrativos, pois o mapa foi configurado para uso com Maps Demo Key e a rota foi delegada a um serviço externo. Entretanto, a aplicação ainda não substituiu uma consulta oficial nem comprovou impacto com usuários reais. Nove registros locais aguardaram conferência de coordenadas; a base depende de atualização manual; não houve backend para sincronização; a chave do mapa precisa ser configurada por cada ambiente; e o sistema não informa estoque, disponibilidade de medicamentos, horário de atendimento ou confirmação cadastral em tempo real. Assim, o protótipo demonstrou viabilidade técnica, mas seu uso público exigiria validação dos endereços, testes de usabilidade, política de atualização e controles de segurança da chave.

= Considerações finais

O projeto alcançou o objetivo de transformar uma base oficial de estabelecimentos em uma aplicação web demonstrativa para consulta geográfica em Campina Grande/PB. A base nacional foi organizada em SQLite, o recorte municipal foi exportado para JSON, os marcadores foram preparados para o Google Maps e as rotas foram disponibilizadas por links externos. Também foram documentados o processo de configuração, a publicação no GitHub Pages e as limitações que impediram a interpretação da ferramenta como serviço de informação em tempo real.

Os objetivos específicos foram atendidos no estágio atual, mas a solução permaneceu dependente de conferência cadastral e de evolução técnica. Como continuidade, foram indicados a validação das coordenadas restantes, a atualização periódica da fonte, a realização de testes com usuários e a eventual criação de um backend ou aplicativo móvel. Dessa forma, o protótipo forneceu uma base funcional e documentada para a disciplina e para futuras versões do projeto.

= Referências

BRASIL. Ministério da Saúde. *Lista de Farmácias Participantes do Programa Farmácia Popular do Brasil*. Brasília, DF, 2 out. 2026. Disponível em: https://www.gov.br/saude/pt-br/composicao/sectics/farmacia-popular/publicacoes/farmacias-participante-do-programa-farmacia-popular/view. Acesso em: 4 dez. 2026.

GOOGLE. *Maps JavaScript API: Maps Demo Key*. Disponível em: https://developers.google.com/maps/documentation/javascript/demo-key. Acesso em: 4 dez. 2026.

IBGE. *Mapa Índice Digital*. Disponível em: https://www.ibge.gov.br/geociencias/cartas-e-mapas/folhas-topograficas/31409-mapa-indicedigital.html. Acesso em: 4 dez. 2026.

SOMMERVILLE, Ian. *Software Engineering*. 10. ed. Harlow: Pearson Education, 2015.
