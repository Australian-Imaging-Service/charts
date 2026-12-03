# XNAT

## Artemis (ActiveMQ) message bus

Pre-requisites
* Managed message bus
  * [Kubernetes Apache Artemis message broker operator](https://github.com/arkmq-org/arkmq-org-broker-operator)
  * [Amazon MQ (PaaS)](https://aws.amazon.com/amazon-mq/)

## Example deployment snippets

Apache Artemis operator

```yaml
apiVersion: broker.amq.io/v1beta1
kind: ActiveMQArtemis
metadata:
  name: xnat-xnat-web-artemis
spec:
  acceptors:
    - name: xnat-web
      port: 61616
      protocols: all
  console:
    expose: true
  deploymentPlan:
    size: 1
    persistenceEnabled: false
```

XNAT Apache Artemis configuration

```yaml
apache-artemis:
  enabled: false
  auth:
    existingSecret: ""
    secretKeys:
      brokerUrlKey: brokerUrl
      passwordKey: password
      usernameKey: username
```

## Non-production only

The Apache Artemis helm chart is **ONLY for development, testing and proof of concept (PoC)**.
Under no circumstance should you utilise this for production deployments.

```yaml
apache-artemis:
  enabled: true
  httpRoute:
    enabled: true
    annotations: {}
    parentRefs:
      - name: external
        sectionName: https
    hostnames:
      - artemis.fake.sydney.edu.au
    rules:
      - matches:
        - path:
            type: PathPrefix
            value: /
```
