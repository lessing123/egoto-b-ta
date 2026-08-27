Déploiement Cloud Run (simple)

Ce fichier décrit un flux simple pour construire et déployer l'application sur Google Cloud Run.

Prérequis
- Installer et configurer gcloud localement
- Avoir un projet GCP et activer Cloud Run + Cloud Build
- Avoir les variables d'environnement ou secrets GitHub définis (voir plus bas)

Déploiement local (bash)

```bash
export PROJECT_ID=your-gcp-project-id
export REGION=europe-west3
export SERVICE_NAME=your-service-name
# optionnel: IMAGE_TAG (par défaut 'latest')
./scripts/deploy-cloud-run.sh
```

Déploiement local (PowerShell)

```powershell
$env:PROJECT_ID = 'your-gcp-project-id'
$env:REGION = 'europe-west3'
$env:SERVICE_NAME = 'your-service-name'
.\scripts\deploy-cloud-run.ps1
```

GitHub Actions (suggestion)
- Créez un secret `GCP_SA_KEY` contenant la clé JSON du compte de service
- Créez les secrets `GCP_PROJECT_ID`, `GCP_REGION`, `GCP_SERVICE_NAME`
- Le workflow `.github/workflows/deploy-cloudrun.yml` déployera automatiquement sur push vers `main`.

Notes
- Le backend fourni par l'URL de test exige un flux navigateur pour l'auth; ce déploiement mettra à jour l'application front uniquement.
