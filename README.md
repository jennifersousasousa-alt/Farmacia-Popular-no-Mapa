# Farmácia Popular no Mapa

Projeto Integrador do curso de Sistemas de Informação da Unifacisa. A aplicação tem como objetivo facilitar a localização de estabelecimentos participantes do Programa Farmácia Popular, inicialmente em Campina Grande/PB, utilizando uma interface responsiva e um mapa interativo.

O projeto é educacional, demonstrativo e sem fins lucrativos. A homepage também apresenta o objetivo, a justificativa, o cronograma, os recursos técnicos e as referências do projeto acadêmico.

## O que foi implementado nesta versão

- Base nacional importada para `data/farmacias.db` com 27.538 registros e as 27 UFs.
- Índice por município e UF para permitir expansão futura.
- Recorte de 34 estabelecimentos de Campina Grande/PB em `data/farmacias-campina-grande.json`.
- Mapa Google Maps carregado somente quando uma chave é configurada.
- 25 dos 34 registros locais possuem coordenadas preparadas; os demais permanecem sinalizados para conferência.
- Localização do usuário pelo navegador, quando autorizada.
- Marcadores com razão social, endereço, bairro, CNPJ e data da base.
- Botão “Ver rota” usando um link externo do Google Maps, sem chamada à Routes API a cada clique.
- Modo de fallback sem chave, para que a página continue apresentando o projeto mesmo antes da configuração do mapa.
- Scripts reproduzíveis para importar a planilha e exportar um município.

A planilha utilizada foi `FarmaciasparticipantesdoPFPB-02.10.2026.xlsx`, informada como atualizada em 02/10/2026. Antes de qualquer uso público, os dados e os endereços devem ser conferidos diretamente com os estabelecimentos.

## Estrutura principal

```text
index.html                         entrada da homepage para GitHub Pages
config.js                           configuração local da chave do mapa
data/farmacias.db                   base SQLite nacional
data/farmacias-campina-grande.json  recorte consumido pela página
scripts/import_excel.py             recria/atualiza o SQLite a partir do Excel
scripts/export_municipio.py         gera o JSON de um município e UF
```

O GitHub Pages hospeda arquivos estáticos e não consulta SQLite diretamente no navegador. Por isso, o SQLite é a fonte de dados organizada para manutenção e futuras APIs, enquanto o JSON municipal é a exportação leve usada pela homepage estática.

## Configuração do mapa

A página pode ser aberta por duplo clique. Os dados municipais possuem um fallback embutido no `index.html`, evitando o erro de `fetch()` bloqueado pelo navegador em `file://`. O mapa real só aparece quando `config.js` contém uma chave válida.

Para a demonstração acadêmica, a opção recomendada é obter uma **Maps Demo Key** oficial, destinada a prototipação e sem necessidade de informar faturamento. Ela possui limites diários e não deve ser usada como chave de produção. Consulte a documentação oficial:

- [Maps Demo Key](https://developers.google.com/maps/documentation/javascript/demo-key)
- [Configuração da Maps JavaScript API](https://developers.google.com/maps/documentation/javascript/get-api-key)
- [Preços e limites do Google Maps Platform](https://developers.google.com/maps/billing-and-pricing/overview)

Depois de obter a chave, edite `config.js`:

```javascript
window.FARMACIA_CONFIG = {
  apiKey: 'COLE_AQUI_SUA_MAPS_DEMO_KEY',
  enableGoogleMaps: true
};
```

Não compartilhe uma chave sem restrições. Ao usar uma chave comum, limite-a à Maps JavaScript API e ao domínio publicado. Em um repositório público, lembre-se de que a chave ficará visível no código do site; por isso, ela deve ter restrições de aplicação e de API.

## Execução local

O navegador pode bloquear `fetch()` quando o HTML é aberto diretamente como `file://`. Para testar localmente, instale Python 3 e execute, na raiz do projeto:

```bash
python3 -m http.server 8000
```

Em seguida, acesse:

```text
http://localhost:8000/
```

Não há dependências de Node.js, banco de dados ou servidor backend para visualizar a demonstração. Python é necessário apenas para servir os arquivos localmente e para executar os scripts de manutenção da base.

## Atualização da base

Para recriar o SQLite a partir da planilha original:

```bash
python3 scripts/import_excel.py
python3 scripts/export_municipio.py --municipio "CAMPINA GRANDE" --uf PB
```

O script de importação preserva as coordenadas já associadas aos CNPJs quando o banco anterior existe. Se a planilha for substituída por uma versão nova, revise a data da base e valide novamente os endereços.

Para incluir outra cidade no futuro, gere outro JSON com o script de exportação e altere `DATA_URL` no HTML. Uma evolução posterior pode substituir os arquivos JSON por uma API que consulte o SQLite.

## Rotas e custos

O botão de rota abre o Google Maps em outra aba usando uma URL externa de direções. A aplicação não usa a Routes API para calcular uma rota a cada clique. O mapa interativo, quando ativado, ainda depende da política e dos limites da chave usada.

A demonstração não confirma estoque, disponibilidade de medicamentos, horário de atendimento ou validade cadastral em tempo real. O usuário deve confirmar essas informações diretamente com a farmácia antes de se deslocar.

## Publicação no GitHub Pages

1. Suba o conteúdo deste diretório para o repositório GitHub.
2. Confirme que `index.html`, `config.js` e a pasta `data/` estão no mesmo nível.
3. Em **Settings > Pages**, selecione a branch `main` e a pasta `/root` como fonte de publicação.
4. Acesse a URL fornecida pelo GitHub Pages.
5. Se o mapa não carregar, confira a chave, as restrições do domínio e o console do navegador.

O arquivo `config.js` deste pacote não contém uma chave real. Isso evita incluir credenciais no ZIP e permite que cada ambiente de demonstração configure sua própria chave. O SQLite e o JSON continuam no pacote para manutenção e publicação; o fallback embutido existe apenas para permitir a abertura direta do HTML.

## Referências do projeto

- BRASIL. Ministério da Saúde. [Programa Farmácia Popular do Brasil](https://www.gov.br/saude/pt-br/composicao/sectics/farmacia-popular).
- IBGE. [Mapa Índice Digital](https://www.ibge.gov.br/geociencias/cartas-e-mapas/folhas-topograficas/31409-mapa-indicedigital.html).
- SOMMERVILLE, Ian. *Software Engineering*. 10. ed. Harlow: Pearson Education, 2015.
