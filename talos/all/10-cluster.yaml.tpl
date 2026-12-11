---
machine:
  certSANs:
    - "127.0.0.1"
    - "192.168.1.10"
    - "home-cluster.mebays.org"
  features:
    diskQuotaSupport: true
  # talos-logs-relay listens here on the host network.
  logging:
    destinations:
      - endpoint: tcp://127.0.0.1:6050/
        format: json_lines
        extraTags:
          node: "{{ .Node.Host }}"
---
apiVersion: v1alpha1
kind: KubeNetworkConfig
podSubnets: ["10.42.0.0/16"]
serviceSubnets: ["10.43.0.0/16"]
---
apiVersion: v1alpha1
kind: KmsgLogConfig
name: talos-logs-relay
url: tcp://127.0.0.1:6050/
