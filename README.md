# site-docker

Site estático (HTML/CSS) containerizado com nginx sobre Alpine Linux.

## Stack

- nginx 1.31 (Alpine)
- Docker

## Execução

```bash
git clone https://github.com/guilhermesa-tech/site-docker.git
cd site-docker
docker build -t site-docker .
docker run -d -p 8080:80 --name site site-docker
```

Disponível em [http://localhost:8080](http://localhost:8080).

## Estrutura

```
site-docker/
├── .dockerignore
├── Dockerfile
├── index.html
└── style.css
```

## Decisões técnicas

- **Imagem base `nginx:1.31-alpine`**: imagem final com cerca de 50 MB.
- **Versão fixada**: builds reproduzíveis; atualizações do nginx entram por commit.
- **`COPY` explícito**: apenas os arquivos do site entram na imagem.
- **`.dockerignore`**: `.git` e arquivos de projeto ficam fora do contexto de build.

## Operação

| Comando | Descrição |
| --- | --- |
| `docker ps` | containers em execução |
| `docker logs site` | logs de acesso do nginx |
| `docker stop site` / `docker start site` | parar / iniciar |
| `docker rm -f site` | remover o container |

Rebuild após alterações no conteúdo:

```bash
docker rm -f site && docker build -t site-docker . && docker run -d -p 8080:80 --name site site-docker
```