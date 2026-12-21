# Venganzas del Pasado [![Build Status](https://travis-ci.com/jschwindt/Venganzas-del-Pasado.svg?branch=master)](https://travis-ci.com/jschwindt/Venganzas-del-Pasado)

Este es el código fuente del sitio Venganzas del Pasado
([https://venganzasdelpasado.com.ar](https://venganzasdelpasado.com.ar)).

## Tecnología

*   Web Framework: Ruby on Rails v8.0
*   CSS Framework: [Bulma](https://bulma.io)
*   DB: Mysql v8.0
*   Buscador: MeiliSearch v1.14
*   Cache: Redis
*   Webfonts: Lucide Icons [Lucide](https://lucide.dev/icons/))


## Desarrollo

Está abierto a todos los que quieran participar. La forma de hacerlo es
haciendo fork del repositorio y mandando pull requests con alguno de los temas
de la wishlist.

### Entorno local

Requisitos: [mise](https://mise.jdx.dev) y Docker con Docker Compose.

```sh
mise install          # Ruby, Node y Bun en las versiones de mise.toml
cp .env.example .env  # variables locales (opcional)
mise run services     # MySQL, Redis y MeiliSearch desde docker/docker-compose.yml
bin/setup --skip-server
```

Tareas principales (`mise tasks` lista todas):

*   `mise run dev`: levanta los servicios y arranca el servidor de desarrollo.
*   `mise run test`: levanta los servicios y corre los tests y los tests de
    sistema.
*   `mise run ci`: levanta los servicios y corre el CI completo (`bin/ci`).
*   `mise run services:down`: detiene los servicios.

`dev`, `test` y `ci` esperan a que los contenedores estén sanos antes de
arrancar, así que no hace falta levantar Docker Compose a mano.

## Wishlist (desordenada)

*   Sitemap.  ✔
*   Redirects del sitio viejo para mantener SEO.  ✔
*   Player en popup de manera de poder seguir escuchando mientras se navega el
    sitio.  ✔
*   Limitación del largo de un comentario y la frecuencia (tal vez con lo del
    karma alcance).
*   RSS feeds de posts ✔, torrents ✘ y, tal vez, comentarios ✘.
*   Comentarios con usuario logueado.  ✔
*   Aprobación automática para usuarios con buen karma.  ✔
*   Moderación para usuarios nuevos o con mal karma.  ✔
*   Perfiles: moderador de comentarios, editor (puede actualizar posts) y
    admin.  ✔
*   Post con markdown y sin html.  ✔
*   Comentarios con markdown.  ✔
*   Página del usuario con su gravatar (más grande) y todos sus comentarios. ✔
*   Admin sencillo que sirva inicialmente para moderar, cambiar karma
    manualmente y crear posts.  ✔
*   Gravatars. ✔
*   Migración del contenido actual: Post, audios, comentarios, usuarios y tal
    vez páginas. ✔
*   Resetear contraseña para usuarios migrados ya que el hashing no es
    standard. ✔


## Author

Juan Schwindt juan (at) schwindt.org

## Contributors

Federico Cingolani [https://github.com/fcingolani](https://github.com/fcingolani)

## License

MIT License. Copyright 2011-2020 Juan Schwindt.
