# Thermal Image Analyzer

![Assembly](https://img.shields.io/badge/Assembly-x86-blue?style=for-the-badge)
![NASM](https://img.shields.io/badge/NASM-32%20bits-red?style=for-the-badge)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)

## Sobre o projeto

Analisador de imagens de inspeção térmica desenvolvido em Assembly x86 de 32 bits, utilizando NASM e chamadas de sistema do Linux.

O programa realiza o processamento de imagens no formato PGM, identificando regiões de maior intensidade e gerando uma máscara binária que destaca possíveis pontos de atenção em uma inspeção térmica simulada.

O projeto foi desenvolvido durante a disciplina de Arquitetura de Computadores do curso de Engenharia da Computação da Universidade Federal da Paraíba (UFPB).

## Funcionamento

O programa utiliza uma técnica de processamento de imagens conhecida como *thresholding* (limiarização).

Cada pixel da imagem original é analisado individualmente:

| Intensidade original | Intensidade resultante |
|---|---|
| Pixel > 180 | 255 — Branco |
| Pixel ≤ 180 | 0 — Preto |

### Fluxo de processamento

```text
Imagem original (.pgm)
          |
          v
   Leitura do cabeçalho
          |
          v
 Leitura de 640 bytes por linha
          |
          v
 Comparação das intensidades
          |
          v
   Geração da máscara binária
          |
          v
Imagem processada (.pgm)
```

## Especificações

| Característica | Descrição |
|---|---|
| Arquitetura | x86 — 32 bits |
| Montador | NASM |
| Sistema operacional | Linux |
| Formato da imagem | PGM (P5) |
| Resolução | 640 × 480 |
| Quantidade de pixels | 307.200 |
| Cabeçalho | 15 bytes |
| Limiar de intensidade | 180 |

## Implementação

A manipulação dos arquivos é realizada diretamente por chamadas de sistema do Linux, utilizando a interrupção `int 80h`.

| System call | EAX | Operação |
|---|---:|---|
| `sys_read` | 3 | Leitura |
| `sys_write` | 4 | Escrita |
| `sys_open` | 5 | Abertura |
| `sys_close` | 6 | Fechamento |
| `sys_creat` | 8 | Criação |

As funções `printf` e `scanf` são utilizadas exclusivamente para a comunicação com o usuário.

## Compilação e execução

### Dependências

- NASM
- GCC com suporte a 32 bits

### Compilação

```bash
nasm -f elf32 main.asm -o main.o
gcc -m32 -no-pie main.o -o main
```

### Execução

Coloque uma imagem PGM compatível no diretório do executável e execute:

```bash
./main
```

Informe os nomes dos arquivos quando solicitado:

```text
Digite o nome do arquivo de entrada: exemplo.pgm
Digite o nome do arquivo de saida: resultado.pgm
```

## Resultados

| Imagem original | Imagem processada |
| :---: | :---: |
| ![Imagem original](images/original.png) | ![Imagem processada](images/processed.png) |
| Imagem em tons de cinza | Máscara binária |

## Validação

O processamento foi validado verificando:

- Preservação do cabeçalho original.
- Tamanho final de 307.215 bytes.
- Presença exclusiva das intensidades 0 e 255.
- Correspondência entre os 307.200 pixels processados e a regra de limiarização.

## Conceitos aplicados

- Programação de baixo nível.
- Registradores e endereçamento de memória.
- Manipulação de arquivos binários.
- Chamadas de sistema do Linux.
- Estruturas condicionais e laços aninhados.
- Manipulação de vetores.
- Gerenciamento e alinhamento da pilha.
- Integração entre Assembly e bibliotecas C.

---

Universidade Federal da Paraíba — UFPB  
Engenharia da Computação | Arquitetura de Computadores | 2026