.PHONY: build deploy restart clean status logs

# Эмодзи для красоты вывода
GREEN=\033[0;32m
NC=\033[0m
PREFIX=""

deploy: build apply
	@echo "${GREEN}${PREFIX} Деплой успешно завершен!${NC}"
	@echo "Для доступа к Ingress не забудьте запустить: minikube tunnel"

build:
	@echo "${GREEN}${PREFIX} Переключаемся на Minikube Docker daemon и собираем образы...${NC}"
	@eval $$(minikube -p minikube docker-env) && \
	docker build -t backend:latest ./backend && \
	docker build -t frontend:latest ./frontend

apply:
	@echo "${GREEN}${PREFIX} Применяем манифесты Kubernetes...${NC}"
	kubectl apply -f manifest.yaml

clean:
	@echo "${GREEN}${PREFIX} Удаляем ресурсы...${NC}"
	kubectl delete -f manifest.yaml

status:
	kubectl get pods,svc,ingress

logs-backend:
	kubectl logs -l app=backend -f
