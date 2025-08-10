FROM n8nio/n8n:latest

# Copy workflows into the container
COPY ./workflow /home/node/.n8n/workflows

# Set working directory
WORKDIR /home/node

# Environment variables for Render
ENV N8N_PORT=$PORT
ENV N8N_HOST=0.0.0.0
ENV WEBHOOK_URL=https://${RENDER_EXTERNAL_HOSTNAME}

# Use the built-in n8n entrypoint
ENTRYPOINT ["tini", "--", "n8n"]

# Start n8n
CMD ["start"]
