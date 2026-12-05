@Library('jenkins-shared-library@main') _

buildAndDeployService(
  serviceName: 'frontend',
  ecrRepo: 'ecommerce-frontend',
  helmValuesFile: '5-gitops-infra-and-helm/helm-charts/ecommerce-microservice-chart/values-frontend.yaml',
  awsRegion: 'ap-south-1',
  testCommand: 'test -f app/index.html && test -f nginx.conf',
  sonarProjectKey: 'ecommerce-frontend-service',
  gitopsRepoUrl: 'github.com/Praveen230389/5-gitops-infra-and-helm.git'
)
