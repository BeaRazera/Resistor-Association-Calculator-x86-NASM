**Português** | [ English ](README.md)

# Calculadora de Associação de Resistores (x86 / NASM)

Um programa interativo de linha de comando desenvolvido em Assembly x86 com sintaxe NASM e chamadas de sistema do Linux (`int 0x80`) para calcular associações de resistores em série e em paralelo, armazenar o resultado equivalente e reutilizá-lo em novas operações.

![Assembly](https://img.shields.io/badge/Assembly-NASM-blue?style=flat-square)
![Platform](https://img.shields.io/badge/Platform-Linux%20x86-lightgrey?style=flat-square)

## Funcionalidades

- **Leitura de Dois Resistores:** Solicita os valores de dois resistores (`R1` e `R2`) e converte os dígitos ASCII para valores numéricos.
- **Escolha da Associação:** Pergunta qual associação realizar: série (`1`) ou paralelo (`2`).
- **Cálculo da Resistência Equivalente:** Calcula $R_{eq} = R_1 + R_2$ em série e $R_{eq} = \frac{R_1 \cdot R_2}{R_1 + R_2}$ (divisão inteira) em paralelo, validando soma nula no denominador.
- **Reuso do Resultado:** Armazena o resultado obtido (`req_guardado`) e pergunta se deseja realizar nova operação com ele (`S`/`s` ou `N`/`n`). Ao confirmar, solicita um novo valor e retorna para a escolha do tipo de associação.
- **Saída Formatada:** Converte o resultado numérico para caracteres ASCII sem zeros à esquerda e imprime na tela.

## Conceitos Aplicados

- Chamadas de sistema Linux (`sys_read` / `eax = 3`, `sys_write` / `eax = 4`, `sys_exit` / `eax = 1`) via `int 0x80`.
- Conversão ASCII para inteiro e inteiro para ASCII por divisões sucessivas por `10`.
- Instruções aritméticas (`add`, `imul`, `div`) e verificação de divisão por zero.
- Organização de variáveis e controle de estado nas seções `.data` e `.bss`.
- Desvios condicionais (`cmp`, `je`, `jne`, `jl`, `jg`, `jnz`) para menu, laço de reuso e tratamento de erro.

## Como Executar

### Online (Sem Instalação)
1. Acesse o [Compilador NASM Online no JDoodle](https://www.jdoodle.com/compile-assembler-nasm-online).
2. Cole o código-fonte em Assembly no editor e execute direto no navegador.

### Localmente no Linux
Requer **NASM** e o ligador `ld` (suporte a binários 32-bit `elf_i386`):
