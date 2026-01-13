# Terraform Azure – Data Engineering (DataCorp)
Objectif

Ce projet a pour but de découvrir et valider l’utilisation de Terraform pour automatiser le déploiement d’une infrastructure cloud simple sur Microsoft Azure dans un contexte Data Engineering.

# Infrastructure déployée

Un compte de stockage Azure avec un conteneur Blob privé pour le stockage de données.

Une machine virtuelle Linux avec des ressources basiques pour exécuter des traitements ou des tests.

Une Web App Azure servant de base pour exposer ultérieurement des services ou des résultats de données.

# Organisation

L’infrastructure est définie sous forme d’Infrastructure as Code et organisée en modules Terraform afin de garantir la lisibilité et la réutilisabilité du code.

# Configuration

Les paramètres principaux (noms des ressources, tailles, emplacements) sont définis dans le fichier variables.tf.

# Déploiement

terraform init 

terraform plan 

terraform apply 