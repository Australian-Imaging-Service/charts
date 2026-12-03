{{/*
*/}}
{{- define "xnat.activemq.existingSecret" -}}
{{- index .Values "apache-artemis" "auth" "brokerUrl" | default (printf "%s-apache-artemis" .Release.Name) }}
{{- end }}

{{/*
*/}}
{{- define "xnat.activemq.brokerUrl" -}}
{{- if (index .Values "apache-artemis" "auth" "brokerUrl") -}}
value: {{ index .Values "apache-artemis" "auth" "brokerUrl" }}
{{- else }}
valueFrom:
  secretKeyRef:
    name: {{ include "xnat.activemq.existingSecret" . }}
    key: {{ index .Values "apache-artemis" "auth" "secretKeys" "brokerUrlKey" }}
{{- end }}
{{- end }}

{{/*
*/}}
{{- define "xnat.activemq.password" -}}
valueFrom:
  secretKeyRef:
    name: {{ include "xnat.activemq.existingSecret" . }}
    key: {{ index .Values "apache-artemis" "auth" "secretKeys" "passwordKey" }}
{{- end }}

{{/*
*/}}
{{- define "xnat.activemq.username" -}}
valueFrom:
  secretKeyRef:
    name: {{ include "xnat.activemq.existingSecret" . }}
    key: {{ index .Values "apache-artemis" "auth" "secretKeys" "usernameKey" }}
{{- end }}

{{/*
*/}}
{{- define "xnat.activemq.configured" -}}
{{- with index .Values "apache-artemis" -}}
{{- if or .enabled .auth.existingSecret -}}true{{- end -}}
{{- end -}}
{{- end -}}
