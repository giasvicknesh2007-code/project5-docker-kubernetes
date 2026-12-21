# Project 5 - Docker, Kubernetes and AWS EKS

## Objective
Deploy a containerized web application using Docker,
Amazon ECR, Amazon EKS and Kubernetes.

## AWS Infrastructure
- Region: ap-south-1
- EKS Cluster: project5-eks-cluster
- Kubernetes: v1.35.11
- Worker: t3.small
- Container Registry: Amazon ECR
- Repository: vicky-cloud-app

## Kubernetes
- Deployment: vicky-cloud-app
- Replicas: 3
- Service: ClusterIP, port 80
- CPU request: 100m
- CPU limit: 250m
- Memory request: 64Mi
- Memory limit: 128Mi
- Readiness and liveness probes configured

## Demonstrated Skills
- Docker image creation
- Amazon ECR image management
- EKS cluster deployment
- Kubernetes deployment and services
- Replica scaling
- Resource requests and limits
- Health probes
- Rolling updates
- Deployment history
- Rollback and recovery

## Final Verification
- Worker node: Ready
- Application replicas: 3/3
- Application image: v1
- Rollback: Successful
