apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: mern-ingress
  namespace: mern-app
  annotations:
    nginx.ingress.kubernetes.io/rewrite-target: /$1
spec:
  rules:
    - host: mern.local
      http:
        paths:
          # frontend root
          - path: /(.*)
            pathType: Prefix
            backend:
              service:
                name: frontend-service
                port:
                  number: 80
          # backend routes (no /api prefix)
          - path: /(auth|users|products|orders|cart|brands|categories|address|reviews|wishlist)(.*)
            pathType: Prefix
            backend:
              service:
                name: backend-service
                port:
                  number: 8000



