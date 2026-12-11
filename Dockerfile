
# Red Hat UBI 9 base image
FROM registry.access.redhat.com/ubi9/ubi:9.6

# Install Node.js 22 and required utilities
RUN dnf module install -y nodejs:22 && \
    dnf install -y shadow-utils && \
    dnf clean all

# Set application directory
WORKDIR /opt/nodejs-app

# Create non-root user
RUN groupadd -g 1001 nodejs && \
    useradd -u 1001 -g 1001 -m nodejs

# Copy package configuration
COPY package.json ./

# Install application dependencies
RUN npm install --omit=dev && \
    npm cache clean --force

# Copy application source code
COPY server.js ./

# Set permissions
RUN chown -R 1001:1001 /opt/nodejs-app

# Set environment variables
ENV NODE_ENV=production
ENV PORT=3000

# Run as non-root user
USER 1001

# Expose application port
EXPOSE 3000

# Start Node.js application
CMD ["npm", "start"]

