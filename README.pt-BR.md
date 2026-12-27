# 🙏 ARA 5353 · Guia · Gratidão Diária

[![CI](https://github.com/allyxzs/ara5353/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5353/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5353/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5353/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5353/)

## Sobre
Agent local-first e trilíngue para **Gratidão Diária** no papel de **Guia**. Registre momentos e monte a retrospectiva.

- 🙏 Metas de gratidão diária
- 🙏 Kit de gratidão diária
- 🙏 Calendário de gratidão diária
- 🙏 Favoritos de gratidão diária

## Print
![ARA 5353 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5353 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Conteúdo educativo de bem-estar: não faz diagnóstico e não substitui terapia nem acompanhamento profissional. Em crise, procure ajuda profissional ou de emergência.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5353.cr` with specs in `spec/ara5353_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
