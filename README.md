# Future setup

next time, the setup of docker will be like this

.. code::

    version: '3.8'
    services:
    fe-rs:
        build:
        context: ./service/node/image
        dockerfile: node20.dockerfile
        container_name: fe-rs
        ports:
        - "3000:3000"
        - "5173:5173"
        volumes:
        - ./mounted/src/frontend:/var/www/frontend
        working_dir: /var/www/frontend
        entrypoint: ["npm","run","dev"]
        networks:
        - nest-next-rs

    player-rs:
        build:
        context: ./service/node/image
        dockerfile: node20.dockerfile
        container_name: player-rs
        ports:
        - "8001:8001"
        volumes:
        - ./mounted/src/backend:/var/www/backend
        working_dir: /var/www/backend
        entrypoint: ["npm","run","dev"]
        networks:
        - nest-next-rs

    admin-rs:
        build:
        context: ./service/node/image
        dockerfile: node20.dockerfile
        container_name: admin-rs
        ports:
        - "8002:8002"
        volumes:
        - ./mounted/src/backend:/var/www/backend
        working_dir: /var/www/backend
        entrypoint: ["npm","run","dev"]
        networks:
        - nest-next-rs

    # Another Microservice, including Wallet API (maybe, or on player service can handling wallet api)
    # Socket Server
    # Nginx, Mysql, 

    # Networks
    networks:
    next-nest-rs:
        driver: bridge

And in the nginx will has 

.. code ::

    server {
        listen 80;

        server_name localhost;

        location / {
            proxy_pass http://localhost:3000/;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
        }

        location /player/ {
            proxy_pass http://localhost:8001/;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
        }

        location /admin/ {
            proxy_pass http://localhost:8002/;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
        }

    }

# Project Structure Naming Convention

In this project, directory naming follows a clear architectural intention:

`src/` contains the source code of the project

`mod/` (short for modules) is used as a grouping structure for modular components. 

meanwhile `app/` is used for framework-specific layers, particularly those tightly coupled with the application runtime (e.g., HTTP controllers, middleware, routing). It represents the application entry and delivery layer.
