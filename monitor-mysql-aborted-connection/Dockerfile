FROM docker.elastic.co/elasticsearch/elasticsearch:7.17.24

USER root

# Copy our custom entrypoint script into the container
COPY entrypoint.sh /usr/share/elasticsearch/custom-entrypoint.sh
RUN chmod +x /usr/share/elasticsearch/custom-entrypoint.sh

# Revert back to the default elasticsearch user for safety
USER elasticsearch

# Swap the entrypoint to our custom script
ENTRYPOINT ["/usr/share/elasticsearch/custom-entrypoint.sh"]