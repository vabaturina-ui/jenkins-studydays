FROM python:3.12-slim
RUN apt-get update && apt-get install -y nginx && rm -rf /var/lib/apt/lists/* && pip install 'Flask>=3.1,<4' 'gunicorn>=23,<27'
COPY nginx.conf /etc/nginx/sites-enabled/default
COPY start.sh /start.sh
CMD ["sh", "/start.sh"]
