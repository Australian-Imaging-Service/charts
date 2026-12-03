{{- define "xnat-web.xnat.archivePath" -}}
{{- with (index .Values "xnat-web") -}}
{{- if (kindIs "slice" .volumes) -}}
{{ .archivePath }}
{{- else -}}
{{- if .volumes.archive.mountPath -}}
{{ .volumes.archive.mountPath }}
{{- else -}}
/data/xnat/archive
{{- end }}
{{- end }}
{{- end }}
{{- end -}}

{{- define "xnat-web.xnat.prearchivePath" -}}
{{- with (index .Values "xnat-web") -}}
{{- if (kindIs "slice" .volumes) -}}
{{ .prearchivePath }}
{{- else -}}
{{- if .volumes.prearchive.mountPath -}}
{{ .volumes.prearchive.mountPath }}
{{- else -}}
/data/xnat/prearchive
{{- end }}
{{- end }}
{{- end }}
{{- end -}}

{{- define "xnat-web.xnat.siteUrl" -}}
{{- $proto := "https" -}}
{{- $domain := "localhost" -}}
{{- $port := "8080" -}}
{{- $path := "" -}}
{{- with index .Values "xnat-web" -}}
{{- if .httpRoute.enabled -}}
  {{- $proto = "https" -}}
  {{- $domain = index .httpRoute.hostnames 0 -}}
  {{- $port = "" -}}
  {{- $path = "" -}}
{{- else if .ingress.enabled -}}
  {{- $proto = (ternary "http" "https" (empty .ingress.tls)) -}}
  {{- $domain = index .ingress.hosts 0 "host" -}}
  {{- $port = "" -}}
  {{- $path = "" -}}
{{- end }}
{{- end }}
{{- $proto }}://{{ $domain }}{{- if $port }}:{{ $port }}{{- end }}{{- if $path }}{{ $path }}{{- end }}
{{- end -}}
