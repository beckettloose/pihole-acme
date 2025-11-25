#!/bin/env sh

/home/user/.acme.sh/acme.sh --issue \
	-w "/home/user/docker/acme-nginx/nginx_webroot" \
	-d "${NGINX_FQDN}" \
	--server "https://root-ca.tld/directory" \
	--ca-bundle "/usr/local/share/ca-certificates/homelab-root-ca.crt" \
	--reloadcmd "cp /home/user/.acme.sh/pihole.tld_ecc/fullchain.cer /home/user/docker/pihole/tls.pem; cat /home/user/.acme.sh/pihole.tld/pihole.tld.key >> /home/user/docker/pihole/tls.pem; docker restart pihole"
