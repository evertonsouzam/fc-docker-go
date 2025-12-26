# Desafio Full Cycle - Docker com Go

Este projeto faz parte do desafio do curso Full Cycle. O objetivo é criar uma imagem Docker com Go que tenha menos de 2MB e exiba a mensagem "Full Cycle Rocks!!".

## Como rodar

A imagem está hospedada no Docker Hub. Para executar, basta rodar o comando:

docker run --rm evertonsouzam/fullcycle-rocks

## Link para a imagem no Docker Hub

https://hub.docker.com/r/evertonsouzam/fullcycle-rocks

## Evidencia do tamanho do pacote:

Docker history fullcycle-rocks
IMAGE          CREATED                  CREATED BY                             SIZE      COMMENT
b9fc5cd687e4   Less than a second ago   CMD ["./hello"]                        0B        buildkit.dockerfile.v0
<missing>      Less than a second ago   COPY /usr/src/app/hello . # buildkit   1.51MB    buildkit.dockerfile.v0
<missing>      Less than a second ago   WORKDIR /                              0B        buildkit.dockerfile.v0