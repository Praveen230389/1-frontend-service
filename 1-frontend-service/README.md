# 1-frontend-service

Customer-facing HTML/JS E-Commerce storefront served by non-root Nginx on port `8080`.

## Dynamic Microservice Routing (`nginx.conf`)
- `/api/products` -> `http://product-catalog-svc:8001` (`2-product-catalog-service`)
- `/api/cart` -> `http://cart-service-svc:8002` (`3-cart-service`)
- `/api/orders` -> `http://order-payment-svc:8003` (`4-order-payment-service`)
- `/health` -> `200 OK` for ALB & Kubernetes probes

## Progressive Rollout Behavior
Uses CoreDNS dynamic `resolver` variables so Nginx starts cleanly even before `3-cart-service` or `4-order-payment-service` are deployed. The UI automatically displays `"Service Not Deployed Yet"` until those services come online.
