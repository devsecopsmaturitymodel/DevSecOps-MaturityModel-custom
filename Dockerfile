FROM wurstbrot/dsomm-yaml-generation:5.1.0 AS yaml
COPY data/custom /var/www/html/src/assets/YAML/custom
RUN ls /var/www/html/src/assets/YAML/ && cd /var/www/html && php yaml-generation/generateDimensions.php

FROM wurstbrot/dsomm:latest
COPY --from=yaml ["/var/www/html/generated/model.yaml", "/srv/assets/YAML/default/model.yaml"]
COPY data/meta.yaml /srv/assets/YAML/meta.yaml
COPY evidence-images /srv/assets/evidence-images
