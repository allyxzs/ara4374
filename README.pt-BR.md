# ⏱️ ARA 4374 · Curador · Curtas-metragens

[![CI](https://github.com/allyxzs/ara4374/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4374/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4374/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4374/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4374/)

## Sobre
Agent local-first e trilíngue para **Curtas-metragens** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- ⏱️ História de cinco minutos
- ⏱️ Uma locação
- ⏱️ Circuito de festivais
- ⏱️ Micro orçamento

## Print
![ARA 4374 screenshot](docs/screenshot.png)

## Demonstração
![ARA 4374 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: não baixa nem redistribui obras protegidas.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara4374.cr` with specs in `spec/ara4374_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
