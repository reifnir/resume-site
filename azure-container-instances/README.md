# Deploying a simple static site through ACI

This ended up being a pain in the neck.

In order to reach your container instances via TLS, you need to do one of the following:

#### Sidecar container

https://docs.microsoft.com/en-us/azure/container-instances/container-instances-container-group-ssl

#### Put App Gateway in front of it

This can get pretty expensive compared to the cost of a tiny container.

#### Put the TLS cert in your container

Obviously you'd mount it as a secret. On the one hand, this seems like a pain in the neck, but on the other, even if we're doing SSL termination at App Gateway, we should be re-encrypting for end-to-end protection anyway.
