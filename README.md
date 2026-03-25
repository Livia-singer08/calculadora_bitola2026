# Atividade 03 - Calculadora de Bitola

## Descrição do Projeto

O projeto consiste em uma **Calculadora de Bitola de Fios Elétricos**, desenvolvida com o objetivo de auxiliar no dimensionamento correto de cabos em instalações elétricas residenciais.

A aplicação permite ao usuário calcular a bitola ideal do fio com base em dois dados principais:

* > Distância (em metros): comprimento do circuito elétrico

* > Corrente (em amperes): intensidade da corrente que passará pelo fio

* Após preencher os campos, o usuário pode clicar no botão **"Calcular"** para visualizar o resultado.

* O sistema retorna automaticamente:

  * Bitola recomendada para **127V**
  * Bitola recomendada para **220V**

---

## Fórmulas Utilizadas

* > bitola127 = (2 * corrente * distância) / 294.64
* > bitola220 = (2 * corrente * distância) / 510.4

---

## Print das Telas

![bitola](./assets/print1.png)
![bitola](./assets/print2.png)

---

## Tecnologias

* > Dart – linguagem principal do projeto
* > Flutter – framework utilizado para construção da interface
* > Material Design – padrão visual utilizado nos componentes

---

## Passo a passo de como executar

1. Instalar o Flutter

```git hub
Baixe em: https://flutter.dev/docs/get-started/install
```

2. Verifique a instalação:

```git hub 
flutter doctor
```

3. Clonar o repositório

```git hub
git clone <url-do-repositorio>
```

4. Acessar a pasta do projeto

```git hub
cd nome-do-projeto
```

5. Instalar dependências

```git hub
flutter pub get
```

6. Executar o projeto

```git hub 
flutter run
```

7. Utilizar o app

```git hub
Preencha a distância em metros
Informe a corrente em amperes
Clique em Calcular
Visualize a bitola recomendada para 127V e 220V
```