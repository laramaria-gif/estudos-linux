# Organizador de Arquivos - Estudos Linux

## O que é?

Script desenvolvido em Shell Script (Bash) para organizar automaticamente os arquivos de uma pasta, separando-os em diretórios de acordo com suas extensões.

##Como funciona o código?

### 1. Variável

```bash
PASTA="$1"
```

Armazena o caminho da pasta informado pelo usuário. O `$1` representa o primeiro argumento recebido pelo script.

### 2. Estrutura condicional (if)

```bash
if [ -z "$PASTA" ] || [ ! -d "$PASTA" ]; then
```

Verifica se o usuário informou uma pasta e se ela existe.

- `-z`: verifica se a variável está vazia.
- `-d`: verifica se o diretório existe.
- `||`: representa OU.

### 3. Laço de repetição (for)

Percorre os arquivos encontrados na pasta para identificar suas extensões.

### 4. Organização dos arquivos

O script identifica o tipo de arquivo, cria diretórios quando necessário e move os arquivos para suas respectivas pastas.

## Como executar?

**1. Dar permissão de execução:**

```bash
chmod +x organizar.sh
```

**2. Criar arquivos para teste:**

```bash
mkdir teste
touch teste/a.txt teste/b.pdf teste/c.jpg
```

**3. Executar o script:**

```bash
./organizar.sh teste
```

## Tecnologias utilizadas

- Linux
- Shell Script (Bash)
- Git
- GitHub

## Final

- Utilização de variáveis.
- Estruturas condicionais (`if`).
- Laços de repetição (`for`).
- Manipulação de arquivos e diretórios.
- Permissões de execução com `chmod`.
- Versionamento com Git.

## Prints do projeto

### 1. Repositório organizado

![Repositório organizado](imagens/Print2.png)

### 2. Comandos executados

![Comandos executados](imagens/Print1.png)



