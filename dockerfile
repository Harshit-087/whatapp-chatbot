FROM n8nio/n8n:latest

# Copy workflows into the container
COPY ./workflow /home/node/.n8n/workflows

# Set working directory
WORKDIR /home/node

# Use Render's assigned port
ENV N8N_PORT=$PORT
ENV N8N_HOST=0.0.0.0
ENV WEBHOOK_URL=https://${RENDER_EXTERNAL_HOSTNAME}

# Copy .env variables into container
# (Optional: you can set env vars in Render dashboard instead)
COPY .env /home/node/.n8n/.env

# Start n8n
CMD ["n8n", "start"]
