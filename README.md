# Docker image for PHP with Composer

## Run
```
 docker run --rm -it -u $(id -u):$(id -g) -v "$PWD":/app -w /app mnaufalhilmym/php-composer:php-8.1.33-composer-2.8.10 bash
```
You can also add `-u $(id -u):$(id -g)`
