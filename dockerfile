FROM python:3.12-alpine

WORKDIR /app

#Создание юзера отдельным слоем так как тепрь в зависимостях не только фреимворк,
#а так же другие библиотеки, а юзер скорее всего меняться не будет
RUN adduser -D usr

COPY requirements.txt .

RUN apk update && apk upgrade && \
    pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt
    

COPY --chown=usr:usr app.py .

USER usr

EXPOSE 5000

HEALTHCHECK --interval=30s --timeout=30s --start-period=5s --retries=3 \
    CMD wget -qO- http://localhost:5000 || exit 1

CMD ["python", "app.py"]