# Customization
This repo is there to customize the original OWASP DevSecOps Maturity Model.

## Generation of yaml and usage of it
```bash
cd DevSecOps-MaturityModel-custom
mkdir -p /tmp/generated
docker run  -e "IS_IMPLEMENTED_WHEN_EVIDENCE=true" -v $(pwd)/data/custom:/var/www/html/src/assets/YAML/custom -v /tmp/generated:/var/www/html/generated wurstbrot/dsomm-yaml-generation:5.1.0
docker run  -p 8080:8080 -v /tmp/generated/model.yaml:/srv/assets/YAML/default/model.yaml:ro -v $(pwd)/evidence-images:/srv/assets/evidence-images -v $(pwd)/data/meta.yaml:/srv/assets/YAML/meta.yaml:ro wurstbrot/dsomm:latest
```
Notes:
- The generator writes `<working-dir>/generated/model.yaml`, i.e. `/var/www/html/generated/model.yaml` in the `dsomm-yaml-generation` image. Mount the output directory there (not under `src/assets/YAML/generated`).
- The app loads the model from `assets/YAML/default/model.yaml`, so mount the generated `model.yaml` file there (see `activityFiles` in `data/meta.yaml`).
- `data/meta.yaml` is an example `meta.yaml` with the team names used by the example evidence in `data/custom` (`A`, `B`, `platformZ`). Edit the `teams`/`teamGroups` entries to your own teams.
You can set the environment variable `IS_IMPLEMENTED_WHEN_EVIDENCE=true` to enable an activity if evidence is set.
 # Development
 ```bash
mkdir -p generated
docker run -ti -v $(pwd)/../DevSecOps-MaturityModel-data/yaml-generation/:/var/www/html/yaml-generation/  -e "IS_IMPLEMENTED_WHEN_EVIDENCE=true" -v $(pwd)/data/custom:/var/www/html/src/assets/YAML/custom -v $(pwd)/generated:/var/www/html/generated  wurstbrot/dsomm-yaml-generation:5.1.0 bash
```
The mounted `yaml-generation` folder needs its Composer dependencies installed (`composer install` in that folder), because the generator loads `vendor/autoload.php`.

## Definition of Yaml files
You can use the following script to include all actvities from DSOMM
```
rm data/custom/*/*.yaml 
for file in $(find ../DevSecOps-MaturityModel-data/src/assets/YAML/default/*/*.yaml | grep -v _meta.yaml); do baseFileName=$(basename $file); cat $file | grep "^    [a-Z]\|^  [a-Z]\|^[a-Z]" > data/custom/definition/definition-$baseFileName;done
```
