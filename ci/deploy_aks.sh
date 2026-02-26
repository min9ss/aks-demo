#!/bin/bash
set -e
echo "Deploying app to AKS..."
helm upgrade --install backend ../../charts/app -f ../../configs/dev.env
helm upgrade --install monitoring ../../charts/monitoring -f ../../configs/dev.env
