@deployconip:
	@ docker run -d --name=deploy -p 7000:5000 ghcr.io/jordy5073/holaflask:1.0.0


deploy:
	@ docker stack deploy --with-registry-auth -c stack.yml jsantillan

network:
	@ docker network create --driver overlay --scope swarn jsantillan-net || true

volumen:
	@ docker volume create v_jsantillan 