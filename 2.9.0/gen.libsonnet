{
  // The certGenerator section contains the configuration for the cert-generator Job.
  certGenerator: {
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { certGenerator+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { certGenerator+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapTolerations(f): { certGenerator+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { certGenerator+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // The affinity of the cert-generator pod.
    withAffinity(affinity): { certGenerator+: { affinity: affinity } },
    // The affinity of the cert-generator pod.
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { certGenerator+: { affinity+: affinity } },
    // agentTLSSecretName: The name of the base Secret containing TLS CA, certificate, and key for the NGINX Agent to securely
    // communicate with the NGINX Gateway Fabric control plane. Must exist in the same namespace that the
    // NGINX Gateway Fabric control plane is running in (default namespace: nginx-gateway).
    //
    // Default: `"agent-tls"`
    withAgentTLSSecretName(agentTLSSecretName): { certGenerator+: { agentTLSSecretName: agentTLSSecretName } },
    // The annotations of the cert-generator Job.
    withAnnotations(annotations): { certGenerator+: { annotations: annotations } },
    // The annotations of the cert-generator Job.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { certGenerator+: { annotations+: annotations } },
    // automountServiceAccountToken controls whether the Kubernetes service account token is automatically
    // mounted into the cert-generator pod. Set to false to disable automatic token mounting.
    // When disabled, use certGenerator.extraVolumes to mount a projected token if required.
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { certGenerator+: { automountServiceAccountToken: automountServiceAccountToken } },
    // enable: Enable the cert-generator Job. If this is disabled, then cert-manager or some other method must be used to create the required Secrets.
    //
    // Default: `true`
    withEnable(enable): { certGenerator+: { enable: enable } },
    // extraVolumeMounts are the additional volume mounts for the cert-generator container.
    withExtraVolumeMounts(extraVolumeMounts): { certGenerator+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // extraVolumeMounts are the additional volume mounts for the cert-generator container.
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { certGenerator+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // extraVolumes for the cert-generator pod. Use in conjunction with certGenerator.extraVolumeMounts
    // to mount additional volumes into the container (e.g. a projected service account token).
    withExtraVolumes(extraVolumes): { certGenerator+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // extraVolumes for the cert-generator pod. Use in conjunction with certGenerator.extraVolumeMounts
    // to mount additional volumes into the container (e.g. a projected service account token).
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { certGenerator+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // The nodeSelector of the cert-generator pod.
    withNodeSelector(nodeSelector): { certGenerator+: { nodeSelector: nodeSelector } },
    // The nodeSelector of the cert-generator pod.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { certGenerator+: { nodeSelector+: nodeSelector } },
    // overwrite: Overwrite existing TLS Secrets on startup.
    //
    // Default: `false`
    withOverwrite(overwrite): { certGenerator+: { overwrite: overwrite } },
    // serverTLSSecretName: The name of the Secret containing TLS CA, certificate, and key for the NGINX Gateway Fabric control plane
    // to securely communicate with the NGINX Agent. Must exist in the same namespace that the NGINX Gateway Fabric
    // control plane is running in (default namespace: nginx-gateway).
    //
    // Default: `"server-tls"`
    withServerTLSSecretName(serverTLSSecretName): { certGenerator+: { serverTLSSecretName: serverTLSSecretName } },
    // tolerations: Tolerations for the cert-generator pod.
    withTolerations(tolerations): { certGenerator+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // tolerations: Tolerations for the cert-generator pod.
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { certGenerator+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints: The topology spread constraints for the cert-generator pod.
    withTopologySpreadConstraints(topologySpreadConstraints): { certGenerator+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // topologySpreadConstraints: The topology spread constraints for the cert-generator pod.
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { certGenerator+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // ttlSecondsAfterFinished: How long to wait after the cert generator job has finished before it is removed by the job controller.
    //
    // Default: `30`
    withTtlSecondsAfterFinished(ttlSecondsAfterFinished): { certGenerator+: { ttlSecondsAfterFinished: ttlSecondsAfterFinished } },
  },
  // Transforms each element using the function f.
  mapExtraObjects(f): { extraObjects: std.map(f, super.extraObjects) },
  // The nginx section contains the configuration for all NGINX data plane deployments
  // installed by the NGINX Gateway Fabric control plane.
  nginx: {
    // autoscaling: Autoscaling configuration for the NGINX data plane.
    autoscaling: {
      // Transforms each element using the function f.
      mapMetrics(f): { nginx+: { autoscaling+: { metrics: std.map(f, super.metrics) } } },
      // Set of custom annotations for the HPA object.
      withAnnotations(annotations): { nginx+: { autoscaling+: { annotations: annotations } } },
      // Set of custom annotations for the HPA object.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { nginx+: { autoscaling+: { annotations+: annotations } } },
      // The full HPA `spec.behavior` object, passed as-is to the HPA resource. Accepts any valid Kubernetes HPA behavior spec. See the [Kubernetes docs](https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/#configurable-scaling-behavior) for all available fields.
      withBehavior(behavior): { nginx+: { autoscaling+: { behavior: behavior } } },
      // The full HPA `spec.behavior` object, passed as-is to the HPA resource. Accepts any valid Kubernetes HPA behavior spec. See the [Kubernetes docs](https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/#configurable-scaling-behavior) for all available fields.
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { nginx+: { autoscaling+: { behavior+: behavior } } },
      // enable: Enable or disable Horizontal Pod Autoscaler for the NGINX data plane.
      //
      // Default: `false`
      withEnable(enable): { nginx+: { autoscaling+: { enable: enable } } },
      // maxReplicas: Maximum number of replicas for the NGINX data plane HPA.
      //
      // Default: `10`
      withMaxReplicas(maxReplicas): { nginx+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // scaleDown:
      //    stabilizationWindowSeconds: 300
      //    policies:
      //    - type: Pods
      //      value: 1
      //      periodSeconds: 180
      //  scaleUp:
      //    stabilizationWindowSeconds: 300
      //      policies:
      //      - type: Pods
      //        value: 2
      //        periodSeconds: 60
      // Custom or additional autoscaling metrics. https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/#scaling-on-custom-metrics
      withMetrics(metrics): { nginx+: { autoscaling+: { metrics: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // scaleDown:
      //    stabilizationWindowSeconds: 300
      //    policies:
      //    - type: Pods
      //      value: 1
      //      periodSeconds: 180
      //  scaleUp:
      //    stabilizationWindowSeconds: 300
      //      policies:
      //      - type: Pods
      //        value: 2
      //        periodSeconds: 60
      // Custom or additional autoscaling metrics. https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/#scaling-on-custom-metrics
      //
      // **Note:** This function appends passed data to existing values
      withMetricsMixin(metrics): { nginx+: { autoscaling+: { metrics+: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // minReplicas: Minimum number of replicas for the NGINX data plane HPA.
      //
      // Default: `1`
      withMinReplicas(minReplicas): { nginx+: { autoscaling+: { minReplicas: minReplicas } } },
      // targetCPUUtilizationPercentage: Target CPU utilization percentage for the NGINX data plane HPA. Requires `nginx.container.resources` to be set.
      //
      // Default: `50`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { nginx+: { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // targetMemoryUtilizationPercentage: Target memory utilization percentage for the NGINX data plane HPA. Requires `nginx.container.resources` to be set. |
      //
      // Default: `50`
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { nginx+: { autoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    // The configuration for the data plane that is contained in the NginxProxy resource. This is applied globally to all Gateways
    // managed by this instance of NGINX Gateway Fabric.
    config: {
      // DNSResolver specifies the DNS resolver configuration for external name resolution. This enables support for routing to ExternalName Services.
      dnsResolver: {
        // Helpers to construct a single item of `addresses`.
        //
        // List of DNS server addresses. Each address specifies a type and value.
        addresses: {
          // Type specifies the type of address.
          //
          // Allowed values: `"IPAddress"`, `"Hostname"`
          withType(type): { type: type },
          // Value specifies the address value.
          withValue(value): { value: value },
        },
        // Transforms each element using the function f.
        mapAddresses(f): { nginx+: { config+: { dnsResolver+: { addresses: std.map(f, super.addresses) } } } },
        // List of DNS server addresses. Each address specifies a type and value.
        withAddresses(addresses): { nginx+: { config+: { dnsResolver+: { addresses: if std.isArray(v=addresses) then addresses else [addresses] } } } },
        // List of DNS server addresses. Each address specifies a type and value.
        //
        // **Note:** This function appends passed data to existing values
        withAddressesMixin(addresses): { nginx+: { config+: { dnsResolver+: { addresses+: if std.isArray(v=addresses) then addresses else [addresses] } } } },
        // CacheTTL specifies how long to cache DNS responses.
        withCacheTTL(cacheTTL): { nginx+: { config+: { dnsResolver+: { cacheTTL: cacheTTL } } } },
        // DisableIPv6 disables DisableIPv6 lookups. If not specified, or set to false, IPv6 lookups will be enabled.
        withDisableIPv6(disableIPv6): { nginx+: { config+: { dnsResolver+: { disableIPv6: disableIPv6 } } } },
        // Timeout specifies the timeout for name resolution.
        withTimeout(timeout): { nginx+: { config+: { dnsResolver+: { timeout: timeout } } } },
      },
      // Logging defines logging related settings for NGINX.
      logging: {
        // AccessLog defines the access log settings.
        accessLog: {
          // Disable turns off access logging when set to true.
          withDisable(disable): { nginx+: { config+: { logging+: { accessLog+: { disable: disable } } } } },
          // Escape specifies how to escape characters in variables for access log. If not specified, 'default' escaping is used.
          //
          // Allowed values: `"default"`, `"json"`, `"none"`
          withEscape(escape): { nginx+: { config+: { logging+: { accessLog+: { escape: escape } } } } },
          // Format specifies the custom log format string. If not specified, NGINX default 'combined' format is used.
          withFormat(format): { nginx+: { config+: { logging+: { accessLog+: { format: format } } } } },
        },
        // AccessLog defines the access log settings.
        withAccessLog(accessLog): { nginx+: { config+: { logging+: { accessLog: accessLog } } } },
        // AccessLog defines the access log settings.
        //
        // **Note:** This function merges passed data with existing values
        withAccessLogMixin(accessLog): { nginx+: { config+: { logging+: { accessLog+: accessLog } } } },
        // Allowed values: `"debug"`, `"info"`, `"error"`, `"panic"`, `"fatal"`
        withAgentLevel(agentLevel): { nginx+: { config+: { logging+: { agentLevel: agentLevel } } } },
        // Allowed values: `"debug"`, `"info"`, `"notice"`, `"warn"`, `"error"`, `"crit"`, `"alert"`, `"emerg"`
        withErrorLevel(errorLevel): { nginx+: { config+: { logging+: { errorLevel: errorLevel } } } },
      },
      // Metrics defines the configuration for Prometheus scraping metrics.
      metrics: {
        withDisable(disable): { nginx+: { config+: { metrics+: { disable: disable } } } },
        withPort(port): { nginx+: { config+: { metrics+: { port: port } } } },
      },
      // NginxPlus specifies NGINX Plus additional settings.
      nginxPlus: {
        // Helpers to construct a single item of `allowedAddresses`.
        allowedAddresses: {
          // Allowed values: `"CIDR"`, `"IPAddress"`
          withType(type): { type: type },
          withValue(value): { value: value },
        },
        // Transforms each element using the function f.
        mapAllowedAddresses(f): { nginx+: { config+: { nginxPlus+: { allowedAddresses: std.map(f, super.allowedAddresses) } } } },
        withAllowedAddresses(allowedAddresses): { nginx+: { config+: { nginxPlus+: { allowedAddresses: if std.isArray(v=allowedAddresses) then allowedAddresses else [allowedAddresses] } } } },
        // **Note:** This function appends passed data to existing values
        withAllowedAddressesMixin(allowedAddresses): { nginx+: { config+: { nginxPlus+: { allowedAddresses+: if std.isArray(v=allowedAddresses) then allowedAddresses else [allowedAddresses] } } } },
      },
      // RewriteClientIP defines configuration for rewriting the client IP to the original client's IP.
      rewriteClientIP: {
        // Transforms each element using the function f.
        mapTrustedAddresses(f): { nginx+: { config+: { rewriteClientIP+: { trustedAddresses: std.map(f, super.trustedAddresses) } } } },
        // Helpers to construct a single item of `trustedAddresses`.
        trustedAddresses: {
          // Allowed values: `"CIDR"`, `"IPAddress"`, `"Hostname"`
          withType(type): { type: type },
          withValue(value): { value: value },
        },
        // Allowed values: `"ProxyProtocol"`, `"XForwardedFor"`
        withMode(mode): { nginx+: { config+: { rewriteClientIP+: { mode: mode } } } },
        withSetIPRecursively(setIPRecursively): { nginx+: { config+: { rewriteClientIP+: { setIPRecursively: setIPRecursively } } } },
        withTrustedAddresses(trustedAddresses): { nginx+: { config+: { rewriteClientIP+: { trustedAddresses: if std.isArray(v=trustedAddresses) then trustedAddresses else [trustedAddresses] } } } },
        // **Note:** This function appends passed data to existing values
        withTrustedAddressesMixin(trustedAddresses): { nginx+: { config+: { rewriteClientIP+: { trustedAddresses+: if std.isArray(v=trustedAddresses) then trustedAddresses else [trustedAddresses] } } } },
      },
      // Telemetry specifies the OpenTelemetry configuration.
      telemetry: {
        exporter: {
          withBatchCount(batchCount): { nginx+: { config+: { telemetry+: { exporter+: { batchCount: batchCount } } } } },
          withBatchSize(batchSize): { nginx+: { config+: { telemetry+: { exporter+: { batchSize: batchSize } } } } },
          withEndpoint(endpoint): { nginx+: { config+: { telemetry+: { exporter+: { endpoint: endpoint } } } } },
          withInterval(interval): { nginx+: { config+: { telemetry+: { exporter+: { interval: interval } } } } },
        },
        // Transforms each element using the function f.
        mapDisabledFeatures(f): { nginx+: { config+: { telemetry+: { disabledFeatures: std.map(f, super.disabledFeatures) } } } },
        // Transforms each element using the function f.
        mapSpanAttributes(f): { nginx+: { config+: { telemetry+: { spanAttributes: std.map(f, super.spanAttributes) } } } },
        // Helpers to construct a single item of `spanAttributes`.
        spanAttributes: {
          withKey(key): { key: key },
          withValue(value): { value: value },
        },
        withDisabledFeatures(disabledFeatures): { nginx+: { config+: { telemetry+: { disabledFeatures: if std.isArray(v=disabledFeatures) then disabledFeatures else [disabledFeatures] } } } },
        // **Note:** This function appends passed data to existing values
        withDisabledFeaturesMixin(disabledFeatures): { nginx+: { config+: { telemetry+: { disabledFeatures+: if std.isArray(v=disabledFeatures) then disabledFeatures else [disabledFeatures] } } } },
        withExporter(exporter): { nginx+: { config+: { telemetry+: { exporter: exporter } } } },
        // **Note:** This function merges passed data with existing values
        withExporterMixin(exporter): { nginx+: { config+: { telemetry+: { exporter+: exporter } } } },
        withServiceName(serviceName): { nginx+: { config+: { telemetry+: { serviceName: serviceName } } } },
        withSpanAttributes(spanAttributes): { nginx+: { config+: { telemetry+: { spanAttributes: if std.isArray(v=spanAttributes) then spanAttributes else [spanAttributes] } } } },
        // **Note:** This function appends passed data to existing values
        withSpanAttributesMixin(spanAttributes): { nginx+: { config+: { telemetry+: { spanAttributes+: if std.isArray(v=spanAttributes) then spanAttributes else [spanAttributes] } } } },
      },
      // WAF configures NGINX App Protect WAF.
      waf: {
        // BundleFailOpen controls the behavior when a WAF policy bundle has not yet been successfully fetched. When true, traffic is served without WAF protection until the bundle is available. When false (default), configuration is withheld until the bundle is fetched.
        withBundleFailOpen(bundleFailOpen): { nginx+: { config+: { waf+: { bundleFailOpen: bundleFailOpen } } } },
        // DisableCookieSeed disables the app_protect_cookie_seed directive.
        withDisableCookieSeed(disableCookieSeed): { nginx+: { config+: { waf+: { disableCookieSeed: disableCookieSeed } } } },
        // Enabled enables NGINX App Protect WAF functionality.
        withEnabled(enabled): { nginx+: { config+: { waf+: { enabled: enabled } } } },
      },
      // DisableHTTP2 defines if http2 should be disabled for all servers.
      withDisableHTTP2(disableHTTP2): { nginx+: { config+: { disableHTTP2: disableHTTP2 } } },
      // DisableSNIHostValidation disables the validation that ensures the SNI hostname matches the Host header in HTTPS requests. This resolves HTTP/2 connection coalescing issues with wildcard certificates but introduces security risks as described in Gateway API GEP-3567.
      withDisableSNIHostValidation(disableSNIHostValidation): { nginx+: { config+: { disableSNIHostValidation: disableSNIHostValidation } } },
      // DNSResolver specifies the DNS resolver configuration for external name resolution. This enables support for routing to ExternalName Services.
      withDnsResolver(dnsResolver): { nginx+: { config+: { dnsResolver: dnsResolver } } },
      // DNSResolver specifies the DNS resolver configuration for external name resolution. This enables support for routing to ExternalName Services.
      //
      // **Note:** This function merges passed data with existing values
      withDnsResolverMixin(dnsResolver): { nginx+: { config+: { dnsResolver+: dnsResolver } } },
      // IPFamily specifies the IP family to be used by the NGINX.
      //
      // Allowed values: `"ipv4"`, `"ipv6"`, `"dual"`
      withIpFamily(ipFamily): { nginx+: { config+: { ipFamily: ipFamily } } },
      // Logging defines logging related settings for NGINX.
      withLogging(logging): { nginx+: { config+: { logging: logging } } },
      // Logging defines logging related settings for NGINX.
      //
      // **Note:** This function merges passed data with existing values
      withLoggingMixin(logging): { nginx+: { config+: { logging+: logging } } },
      // Metrics defines the configuration for Prometheus scraping metrics.
      withMetrics(metrics): { nginx+: { config+: { metrics: metrics } } },
      // Metrics defines the configuration for Prometheus scraping metrics.
      //
      // **Note:** This function merges passed data with existing values
      withMetricsMixin(metrics): { nginx+: { config+: { metrics+: metrics } } },
      // NginxPlus specifies NGINX Plus additional settings.
      withNginxPlus(nginxPlus): { nginx+: { config+: { nginxPlus: nginxPlus } } },
      // NginxPlus specifies NGINX Plus additional settings.
      //
      // **Note:** This function merges passed data with existing values
      withNginxPlusMixin(nginxPlus): { nginx+: { config+: { nginxPlus+: nginxPlus } } },
      // RewriteClientIP defines configuration for rewriting the client IP to the original client's IP.
      withRewriteClientIP(rewriteClientIP): { nginx+: { config+: { rewriteClientIP: rewriteClientIP } } },
      // RewriteClientIP defines configuration for rewriting the client IP to the original client's IP.
      //
      // **Note:** This function merges passed data with existing values
      withRewriteClientIPMixin(rewriteClientIP): { nginx+: { config+: { rewriteClientIP+: rewriteClientIP } } },
      // Sets the `server_tokens` directive. Accepts 'off', 'on', or 'build' for NGINX OSS, and any string or variable for NGINX Plus.
      withServerTokens(serverTokens): { nginx+: { config+: { serverTokens: serverTokens } } },
      // Telemetry specifies the OpenTelemetry configuration.
      withTelemetry(telemetry): { nginx+: { config+: { telemetry: telemetry } } },
      // Telemetry specifies the OpenTelemetry configuration.
      //
      // **Note:** This function merges passed data with existing values
      withTelemetryMixin(telemetry): { nginx+: { config+: { telemetry+: telemetry } } },
      // UseClusterIP configures NGINX to route to the Service ClusterIP and port instead of individual Pod IPs. Applies only when the target Service has a ClusterIP; headless (ClusterIP:None) and ExternalName Services use normal endpoint resolution. Not applied to L4/stream upstreams. A UseClusterIP value set in an UpstreamSettingsPolicy for a Service takes precedence over this setting. Defaults to false.
      withUseClusterIP(useClusterIP): { nginx+: { config+: { useClusterIP: useClusterIP } } },
      // WAF configures NGINX App Protect WAF.
      withWaf(waf): { nginx+: { config+: { waf: waf } } },
      // WAF configures NGINX App Protect WAF.
      //
      // **Note:** This function merges passed data with existing values
      withWafMixin(waf): { nginx+: { config+: { waf+: waf } } },
      // The number of worker connections for NGINX. Default is 1024.
      withWorkerConnections(workerConnections): { nginx+: { config+: { workerConnections: workerConnections } } },
      // The number of NGINX worker processes (an integer between 1 and 1024). Omit to use "auto" (one worker per CPU core).
      withWorkerProcesses(workerProcesses): { nginx+: { config+: { workerProcesses: workerProcesses } } },
      // Sets the `worker_rlimit_nofile` directive, the maximum number of open files for worker processes. Omit to inherit the OS limit.
      withWorkerRlimitNofile(workerRlimitNofile): { nginx+: { config+: { workerRlimitNofile: workerRlimitNofile } } },
    },
    // The container configuration for the NGINX container. This is applied globally to all Gateways managed by this
    // instance of NGINX Gateway Fabric.
    container: {
      // Helpers to construct a single item of `hostPorts`.
      //
      // hostPorts: A list of HostPorts to expose on the host.
      // This configuration allows containers to bind to a specific port on the host node,
      // enabling external network traffic to reach the container directly through the host's IP address and port.
      // Use this option when you need to expose container ports on the host for direct access,
      // such as for debugging, legacy integrations, or when NodePort/LoadBalancer services are not suitable.
      // Note: Using hostPort may have security and scheduling implications, as it ties pods to specific nodes and ports.
      hostPorts: {
        withContainerPort(containerPort): { containerPort: containerPort },
        withPort(port): { port: port },
      },
      // Transforms each element using the function f.
      mapHostPorts(f): { nginx+: { container+: { hostPorts: std.map(f, super.hostPorts) } } },
      // Transforms each element using the function f.
      mapVolumeMounts(f): { nginx+: { container+: { volumeMounts: std.map(f, super.volumeMounts) } } },
      // hostPorts: A list of HostPorts to expose on the host.
      // This configuration allows containers to bind to a specific port on the host node,
      // enabling external network traffic to reach the container directly through the host's IP address and port.
      // Use this option when you need to expose container ports on the host for direct access,
      // such as for debugging, legacy integrations, or when NodePort/LoadBalancer services are not suitable.
      // Note: Using hostPort may have security and scheduling implications, as it ties pods to specific nodes and ports.
      withHostPorts(hostPorts): { nginx+: { container+: { hostPorts: if std.isArray(v=hostPorts) then hostPorts else [hostPorts] } } },
      // hostPorts: A list of HostPorts to expose on the host.
      // This configuration allows containers to bind to a specific port on the host node,
      // enabling external network traffic to reach the container directly through the host's IP address and port.
      // Use this option when you need to expose container ports on the host for direct access,
      // such as for debugging, legacy integrations, or when NodePort/LoadBalancer services are not suitable.
      // Note: Using hostPort may have security and scheduling implications, as it ties pods to specific nodes and ports.
      //
      // **Note:** This function appends passed data to existing values
      withHostPortsMixin(hostPorts): { nginx+: { container+: { hostPorts+: if std.isArray(v=hostPorts) then hostPorts else [hostPorts] } } },
      // The lifecycle hooks for the NGINX container. See https://kubernetes.io/docs/tasks/configure-pod-container/define-lifecycle-hook/
      withLifecycle(lifecycle): { nginx+: { container+: { lifecycle: lifecycle } } },
      // The lifecycle hooks for the NGINX container. See https://kubernetes.io/docs/tasks/configure-pod-container/define-lifecycle-hook/
      //
      // **Note:** This function merges passed data with existing values
      withLifecycleMixin(lifecycle): { nginx+: { container+: { lifecycle+: lifecycle } } },
      // readinessProbe: # -- Defines the settings for the data plane readiness probe. This probe returns Ready when the NGINX data plane is ready to serve traffic.
      withReadinessProbe(readinessProbe): { nginx+: { container+: { readinessProbe: readinessProbe } } },
      // readinessProbe: # -- Defines the settings for the data plane readiness probe. This probe returns Ready when the NGINX data plane is ready to serve traffic.
      //
      // **Note:** This function merges passed data with existing values
      withReadinessProbeMixin(readinessProbe): { nginx+: { container+: { readinessProbe+: readinessProbe } } },
      // resources: The resource requirements of the NGINX container. You should set this value if you want to use dataplane Autoscaling(HPA).
      withResources(resources): { nginx+: { container+: { resources: resources } } },
      // resources: The resource requirements of the NGINX container. You should set this value if you want to use dataplane Autoscaling(HPA).
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { nginx+: { container+: { resources+: resources } } },
      // volumeMounts are the additional volume mounts for the NGINX container.
      withVolumeMounts(volumeMounts): { nginx+: { container+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } } },
      // volumeMounts are the additional volume mounts for the NGINX container.
      //
      // **Note:** This function appends passed data to existing values
      withVolumeMountsMixin(volumeMounts): { nginx+: { container+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } } },
    },
    // image
    image: {
      // pullPolicy
      //
      // Allowed values: `"Always"`, `"IfNotPresent"`, `"Never"`
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { nginx+: { image+: { pullPolicy: pullPolicy } } },
      // repository: The NGINX image to use.
      //
      // Default: `"ghcr.io/nginx/nginx-gateway-fabric/nginx"`
      withRepository(repository): { nginx+: { image+: { repository: repository } } },
      // tag
      //
      // Default: `"2.9.0"`
      withTag(tag): { nginx+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { nginx+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapPatches(f): { nginx+: { patches: std.map(f, super.patches) } },
    // nginxInstanceManager: Configuration for NGINX Instance Manager.
    nginxInstanceManager: {
      // endpointHost: The Endpoint host that the NGINX Instance Manager telemetry data will be sent to.
      //
      // Default: `""`
      withEndpointHost(endpointHost): { nginx+: { nginxInstanceManager+: { endpointHost: endpointHost } } },
      // endpointPort: The endpoint port that the NGINX Instance Manager telemetry data will be sent to.
      //
      // Default: `4317`
      withEndpointPort(endpointPort): { nginx+: { nginxInstanceManager+: { endpointPort: endpointPort } } },
    },
    // nginxOneConsole: Configuration for NGINX One Console.
    nginxOneConsole: {
      // dataplaneKeySecretName: Name of the secret which holds the dataplane key that is required to authenticate with the NGINX One Console.
      // Secret must exist in the same namespace that the NGINX Gateway Fabric control plane is running in
      // (default namespace: nginx-gateway).
      //
      // Default: `""`
      withDataplaneKeySecretName(dataplaneKeySecretName): { nginx+: { nginxOneConsole+: { dataplaneKeySecretName: dataplaneKeySecretName } } },
      // endpointHost: The Endpoint host that the NGINX One Console telemetry metrics will be sent to.
      //
      // Default: `"agent.connect.nginx.com"`
      withEndpointHost(endpointHost): { nginx+: { nginxOneConsole+: { endpointHost: endpointHost } } },
      // endpointPort: The endpoint port that the NGINX One Console telemetry metrics will be sent to.
      //
      // Default: `443`
      withEndpointPort(endpointPort): { nginx+: { nginxOneConsole+: { endpointPort: endpointPort } } },
      // skipVerify: Skip TLS verification for NGINX One Console connections.
      //
      // Default: `false`
      withSkipVerify(skipVerify): { nginx+: { nginxOneConsole+: { skipVerify: skipVerify } } },
    },
    // podDisruptionBudget: PodDisruptionBudget configuration for the NGINX data plane. Only applies when `nginx.kind` is `deployment`.
    // A PodDisruptionBudget is created for every NGINX Deployment provisioned for a Gateway that uses this NginxProxy.
    podDisruptionBudget: {
      // enable: Enable or disable PodDisruptionBudget for the NGINX data plane.
      //
      // Default: `false`
      withEnable(enable): { nginx+: { podDisruptionBudget+: { enable: enable } } },
      // maxUnavailable: Maximum number of pods that can be unavailable after an eviction. Value can be an absolute number (e.g. 1) or a percentage (e.g. 50%). Mutually exclusive with minAvailable.
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { nginx+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
      // minAvailable: Minimum number of pods that must be available after an eviction. Value can be an absolute number (e.g. 1) or a percentage (e.g. 50%). Mutually exclusive with maxUnavailable; set this to "" to use maxUnavailable instead.
      //
      // Default: `"1"`
      withMinAvailable(minAvailable): { nginx+: { podDisruptionBudget+: { minAvailable: minAvailable } } },
      // unhealthyPodEvictionPolicy: Defines when unhealthy pods should be considered for eviction. Valid values are IfHealthyBudget and AlwaysAllow.
      //
      // Allowed values: `""`, `"IfHealthyBudget"`, `"AlwaysAllow"`
      //
      // Default: `""`
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { nginx+: { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    // The service configuration for the NGINX data plane. This is applied globally to all Gateways managed by this
    // instance of NGINX Gateway Fabric.
    service: {
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { nginx+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      // Transforms each element using the function f.
      mapNodePorts(f): { nginx+: { service+: { nodePorts: std.map(f, super.nodePorts) } } },
      // Transforms each element using the function f.
      mapPatches(f): { nginx+: { service+: { patches: std.map(f, super.patches) } } },
      // Helpers to construct a single item of `nodePorts`.
      //
      // nodePorts: A list of NodePorts to expose on the NGINX data plane service. Each NodePort MUST map to a Gateway listener port,
      // otherwise it will be ignored. The default NodePort range enforced by Kubernetes is 30000-32767.
      nodePorts: {
        withListenerPort(listenerPort): { listenerPort: listenerPort },
        withPort(port): { port: port },
      },
      // The externalTrafficPolicy of the service. The value Local preserves the client source IP.
      //
      // Allowed values: `"Cluster"`, `"Local"`
      //
      // Default: `"Local"`
      withExternalTrafficPolicy(externalTrafficPolicy): { nginx+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // loadBalancerClass: LoadBalancerClass is the class of the load balancer implementation this Service belongs to.
      // Requires nginx.service.type set to LoadBalancer.
      //
      // Default: `""`
      withLoadBalancerClass(loadBalancerClass): { nginx+: { service+: { loadBalancerClass: loadBalancerClass } } },
      // loadBalancerIP: The static IP address for the load balancer. Requires nginx.service.type set to LoadBalancer.
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { nginx+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // loadBalancerSourceRanges: The IP ranges (CIDR) that are allowed to access the load balancer. Requires nginx.service.type set to LoadBalancer.
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { nginx+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // loadBalancerSourceRanges: The IP ranges (CIDR) that are allowed to access the load balancer. Requires nginx.service.type set to LoadBalancer.
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { nginx+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // nodePorts: A list of NodePorts to expose on the NGINX data plane service. Each NodePort MUST map to a Gateway listener port,
      // otherwise it will be ignored. The default NodePort range enforced by Kubernetes is 30000-32767.
      withNodePorts(nodePorts): { nginx+: { service+: { nodePorts: if std.isArray(v=nodePorts) then nodePorts else [nodePorts] } } },
      // nodePorts: A list of NodePorts to expose on the NGINX data plane service. Each NodePort MUST map to a Gateway listener port,
      // otherwise it will be ignored. The default NodePort range enforced by Kubernetes is 30000-32767.
      //
      // **Note:** This function appends passed data to existing values
      withNodePortsMixin(nodePorts): { nginx+: { service+: { nodePorts+: if std.isArray(v=nodePorts) then nodePorts else [nodePorts] } } },
      // Custom patches to apply to the NGINX Service.
      withPatches(patches): { nginx+: { service+: { patches: if std.isArray(v=patches) then patches else [patches] } } },
      // Custom patches to apply to the NGINX Service.
      //
      // **Note:** This function appends passed data to existing values
      withPatchesMixin(patches): { nginx+: { service+: { patches+: if std.isArray(v=patches) then patches else [patches] } } },
      // The type of service to create for the NGINX data plane.
      //
      // Allowed values: `"ClusterIP"`, `"NodePort"`, `"LoadBalancer"`
      //
      // Default: `"LoadBalancer"`
      withType(type): { nginx+: { service+: { type: type } } },
    },
    // Defines the configuration of the serviceMonitor for the nginx data plane.
    serviceMonitor: {
      // Set the annotations to be added to the serviceMonitor.
      withAnnotations(annotations): { nginx+: { serviceMonitor+: { annotations: annotations } } },
      // Set the annotations to be added to the serviceMonitor.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { nginx+: { serviceMonitor+: { annotations+: annotations } } },
      // enable: Enable the serviceMonitor for the data plane.
      //
      // Default: `false`
      withEnable(enable): { nginx+: { serviceMonitor+: { enable: enable } } },
      // The scraping interval used by the serviceMonitor when scraping metrics.
      //
      // Default: `""`
      withInterval(interval): { nginx+: { serviceMonitor+: { interval: interval } } },
      // Set the labels to be added to the serviceMonitor.
      withLabels(labels): { nginx+: { serviceMonitor+: { labels: labels } } },
      // Set the labels to be added to the serviceMonitor.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { nginx+: { serviceMonitor+: { labels+: labels } } },
      // The name of the port used for scraping metrics.
      //
      // Default: `"metrics"`
      withPort(port): { nginx+: { serviceMonitor+: { port: port } } },
    },
    // Configuration for NGINX Plus usage reporting.
    usage: {
      // caSecretName: The name of the Secret containing the NGINX Instance Manager CA certificate.
      // Must exist in the same namespace that the NGINX Gateway Fabric control plane is running in (default namespace: nginx-gateway).
      //
      // Default: `""`
      withCaSecretName(caSecretName): { nginx+: { usage+: { caSecretName: caSecretName } } },
      // clientSSLSecretName: The name of the Secret containing the client certificate and key for authenticating with NGINX Instance Manager.
      // Must exist in the same namespace that the NGINX Gateway Fabric control plane is running in (default namespace: nginx-gateway).
      //
      // Default: `""`
      withClientSSLSecretName(clientSSLSecretName): { nginx+: { usage+: { clientSSLSecretName: clientSSLSecretName } } },
      // The endpoint of the NGINX Plus usage reporting server. Default: product.connect.nginx.com
      //
      // Default: `""`
      withEndpoint(endpoint): { nginx+: { usage+: { endpoint: endpoint } } },
      // enforceInitialReport: Enable enforcement of the initial NGINX Plus licensing report. If set to false, the initial report is not enforced.
      //
      // Default: `true`
      withEnforceInitialReport(enforceInitialReport): { nginx+: { usage+: { enforceInitialReport: enforceInitialReport } } },
      // resolver: The nameserver used to resolve the NGINX Plus usage reporting endpoint. Used with NGINX Instance Manager.
      //
      // Default: `""`
      withResolver(resolver): { nginx+: { usage+: { resolver: resolver } } },
      // secretName: The name of the Secret containing the JWT for NGINX Plus usage reporting. Must exist in the same namespace
      // that the NGINX Gateway Fabric control plane is running in (default namespace: nginx-gateway).
      //
      // Default: `"nplus-license"`
      withSecretName(secretName): { nginx+: { usage+: { secretName: secretName } } },
      // skipVerify: Disable client verification of the NGINX Plus usage reporting server certificate.
      //
      // Default: `false`
      withSkipVerify(skipVerify): { nginx+: { usage+: { skipVerify: skipVerify } } },
    },
    // autoscaling: Autoscaling configuration for the NGINX data plane.
    withAutoscaling(autoscaling): { nginx+: { autoscaling: autoscaling } },
    // autoscaling: Autoscaling configuration for the NGINX data plane.
    //
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { nginx+: { autoscaling+: autoscaling } },
    // The configuration for the data plane that is contained in the NginxProxy resource. This is applied globally to all Gateways
    // managed by this instance of NGINX Gateway Fabric.
    withConfig(config): { nginx+: { config: config } },
    // The configuration for the data plane that is contained in the NginxProxy resource. This is applied globally to all Gateways
    // managed by this instance of NGINX Gateway Fabric.
    //
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { nginx+: { config+: config } },
    // The container configuration for the NGINX container. This is applied globally to all Gateways managed by this
    // instance of NGINX Gateway Fabric.
    withContainer(container): { nginx+: { container: container } },
    // The container configuration for the NGINX container. This is applied globally to all Gateways managed by this
    // instance of NGINX Gateway Fabric.
    //
    // **Note:** This function merges passed data with existing values
    withContainerMixin(container): { nginx+: { container+: container } },
    // Enable debugging for NGINX. Uses the nginx-debug binary. The NGINX error log level should be set to debug in the NginxProxy resource.
    //
    // Default: `false`
    withDebug(debug): { nginx+: { debug: debug } },
    // image
    withImage(image): { nginx+: { image: image } },
    // image
    //
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { nginx+: { image+: image } },
    // imagePullSecret: The name of the secret containing docker registry credentials.
    // Secret must exist in the same namespace as the helm release. The control
    // plane will copy this secret into any namespace where NGINX is deployed.
    //
    // Default: `""`
    withImagePullSecret(imagePullSecret): { nginx+: { imagePullSecret: imagePullSecret } },
    // imagePullSecrets: A list of secret names containing docker registry credentials.
    // Secrets must exist in the same namespace as the helm release. The control
    // plane will copy these secrets into any namespace where NGINX is deployed.
    withImagePullSecrets(imagePullSecrets): { nginx+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // imagePullSecrets: A list of secret names containing docker registry credentials.
    // Secrets must exist in the same namespace as the helm release. The control
    // plane will copy these secrets into any namespace where NGINX is deployed.
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { nginx+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // The kind of NGINX deployment.
    //
    // Allowed values: `"deployment"`, `"daemonSet"`
    //
    // Default: `"deployment"`
    withKind(kind): { nginx+: { kind: kind } },
    // nginxInstanceManager: Configuration for NGINX Instance Manager.
    withNginxInstanceManager(nginxInstanceManager): { nginx+: { nginxInstanceManager: nginxInstanceManager } },
    // nginxInstanceManager: Configuration for NGINX Instance Manager.
    //
    // **Note:** This function merges passed data with existing values
    withNginxInstanceManagerMixin(nginxInstanceManager): { nginx+: { nginxInstanceManager+: nginxInstanceManager } },
    // nginxOneConsole: Configuration for NGINX One Console.
    withNginxOneConsole(nginxOneConsole): { nginx+: { nginxOneConsole: nginxOneConsole } },
    // nginxOneConsole: Configuration for NGINX One Console.
    //
    // **Note:** This function merges passed data with existing values
    withNginxOneConsoleMixin(nginxOneConsole): { nginx+: { nginxOneConsole+: nginxOneConsole } },
    // Custom patches to apply to the NGINX Deployment/DaemonSet.
    withPatches(patches): { nginx+: { patches: if std.isArray(v=patches) then patches else [patches] } },
    // Custom patches to apply to the NGINX Deployment/DaemonSet.
    //
    // **Note:** This function appends passed data to existing values
    withPatchesMixin(patches): { nginx+: { patches+: if std.isArray(v=patches) then patches else [patches] } },
    // plus: Is NGINX Plus image being used.
    //
    // Default: `false`
    withPlus(plus): { nginx+: { plus: plus } },
    // The pod configuration for the NGINX data plane pod. This is applied globally to all Gateways managed by this
    // instance of NGINX Gateway Fabric.
    withPod(pod): { nginx+: { pod: pod } },
    // podDisruptionBudget: PodDisruptionBudget configuration for the NGINX data plane. Only applies when `nginx.kind` is `deployment`.
    // A PodDisruptionBudget is created for every NGINX Deployment provisioned for a Gateway that uses this NginxProxy.
    withPodDisruptionBudget(podDisruptionBudget): { nginx+: { podDisruptionBudget: podDisruptionBudget } },
    // podDisruptionBudget: PodDisruptionBudget configuration for the NGINX data plane. Only applies when `nginx.kind` is `deployment`.
    // A PodDisruptionBudget is created for every NGINX Deployment provisioned for a Gateway that uses this NginxProxy.
    //
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { nginx+: { podDisruptionBudget+: podDisruptionBudget } },
    // The pod configuration for the NGINX data plane pod. This is applied globally to all Gateways managed by this
    // instance of NGINX Gateway Fabric.
    //
    // **Note:** This function merges passed data with existing values
    withPodMixin(pod): { nginx+: { pod+: pod } },
    // The number of replicas of the NGINX Deployment. This value is ignored if autoscaling.enable is true.
    //
    // Default: `1`
    withReplicas(replicas): { nginx+: { replicas: replicas } },
    // The service configuration for the NGINX data plane. This is applied globally to all Gateways managed by this
    // instance of NGINX Gateway Fabric.
    withService(service): { nginx+: { service: service } },
    // The service configuration for the NGINX data plane. This is applied globally to all Gateways managed by this
    // instance of NGINX Gateway Fabric.
    //
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { nginx+: { service+: service } },
    // Defines the configuration of the serviceMonitor for the nginx data plane.
    withServiceMonitor(serviceMonitor): { nginx+: { serviceMonitor: serviceMonitor } },
    // Defines the configuration of the serviceMonitor for the nginx data plane.
    //
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { nginx+: { serviceMonitor+: serviceMonitor } },
    // Configuration for NGINX Plus usage reporting.
    withUsage(usage): { nginx+: { usage: usage } },
    // Configuration for NGINX Plus usage reporting.
    //
    // **Note:** This function merges passed data with existing values
    withUsageMixin(usage): { nginx+: { usage+: usage } },
    // wafContainers: Configuration for NGINX App Protect WAF v5 containers.
    // These containers are only deployed when WAF is enabled via nginx.config.waf.enable: true.
    // All settings are optional overrides - defaults are provided by NGF.
    withWafContainers(wafContainers): { nginx+: { wafContainers: wafContainers } },
    // wafContainers: Configuration for NGINX App Protect WAF v5 containers.
    // These containers are only deployed when WAF is enabled via nginx.config.waf.enable: true.
    // All settings are optional overrides - defaults are provided by NGF.
    //
    // **Note:** This function merges passed data with existing values
    withWafContainersMixin(wafContainers): { nginx+: { wafContainers+: wafContainers } },
  },
  // The nginxGateway section contains configuration for the NGINX Gateway Fabric control plane deployment.
  nginxGateway: {
    // autoscaling: Autoscaling configuration for the NGINX Gateway Fabric control plane.
    autoscaling: {
      // Transforms each element using the function f.
      mapMetrics(f): { nginxGateway+: { autoscaling+: { metrics: std.map(f, super.metrics) } } },
      // Set of custom annotations for the HPA object.
      withAnnotations(annotations): { nginxGateway+: { autoscaling+: { annotations: annotations } } },
      // Set of custom annotations for the HPA object.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { nginxGateway+: { autoscaling+: { annotations+: annotations } } },
      // The full HPA `spec.behavior` object, passed as-is to the HPA resource. Accepts any valid Kubernetes HPA behavior spec. See the [Kubernetes docs](https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/#configurable-scaling-behavior) for all available fields.
      withBehavior(behavior): { nginxGateway+: { autoscaling+: { behavior: behavior } } },
      // The full HPA `spec.behavior` object, passed as-is to the HPA resource. Accepts any valid Kubernetes HPA behavior spec. See the [Kubernetes docs](https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/#configurable-scaling-behavior) for all available fields.
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { nginxGateway+: { autoscaling+: { behavior+: behavior } } },
      // enable: Enable or disable Horizontal Pod Autoscaler for the control plane.
      //
      // Default: `false`
      withEnable(enable): { nginxGateway+: { autoscaling+: { enable: enable } } },
      // maxReplicas: Maximum number of replicas for the NGINX data plane HPA.
      //
      // Default: `10`
      withMaxReplicas(maxReplicas): { nginxGateway+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // scaleDown:
      //    stabilizationWindowSeconds: 300
      //    policies:
      //    - type: Pods
      //      value: 1
      //      periodSeconds: 180
      //  scaleUp:
      //    stabilizationWindowSeconds: 300
      //      policies:
      //      - type: Pods
      //        value: 2
      //        periodSeconds: 60
      // Custom or additional autoscaling metrics. https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/#scaling-on-custom-metrics
      withMetrics(metrics): { nginxGateway+: { autoscaling+: { metrics: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // scaleDown:
      //    stabilizationWindowSeconds: 300
      //    policies:
      //    - type: Pods
      //      value: 1
      //      periodSeconds: 180
      //  scaleUp:
      //    stabilizationWindowSeconds: 300
      //      policies:
      //      - type: Pods
      //        value: 2
      //        periodSeconds: 60
      // Custom or additional autoscaling metrics. https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/#scaling-on-custom-metrics
      //
      // **Note:** This function appends passed data to existing values
      withMetricsMixin(metrics): { nginxGateway+: { autoscaling+: { metrics+: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // minReplicas: Minimum number of replicas for the NGINX data plane HPA.
      //
      // Default: `1`
      withMinReplicas(minReplicas): { nginxGateway+: { autoscaling+: { minReplicas: minReplicas } } },
      // targetCPUUtilizationPercentage: Target CPU utilization percentage for the NGINX data plane HPA. Requires `nginx.container.resources` to be set.
      //
      // Default: `50`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { nginxGateway+: { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // targetMemoryUtilizationPercentage: Target memory utilization percentage for the NGINX data plane HPA. Requires `nginx.container.resources` to be set. |
      //
      // Default: `50`
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { nginxGateway+: { autoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    // The dynamic configuration for the control plane that is contained in the NginxGateway resource.
    config: {
      // logging
      logging: {
        // Log level.
        //
        // Allowed values: `"info"`, `"debug"`, `"error"`
        //
        // Default: `"info"`
        withLevel(level): { nginxGateway+: { config+: { logging+: { level: level } } } },
      },
      // logging
      withLogging(logging): { nginxGateway+: { config+: { logging: logging } } },
      // logging
      //
      // **Note:** This function merges passed data with existing values
      withLoggingMixin(logging): { nginxGateway+: { config+: { logging+: logging } } },
    },
    // externalLoadBalancer
    externalLoadBalancer: {
      // enable: Enable ExternalLoadBalancer support. Allows for fronting a Gateway with an external load balancer.
      // Supported load balancers:
      // - F5 BIG-IP, through F5 Container Ingress Services.
      //
      // Default: `false`
      withEnable(enable): { nginxGateway+: { externalLoadBalancer+: { enable: enable } } },
    },
    // gwAPIExperimentalFeatures
    gwAPIExperimentalFeatures: {
      // enable: Enable the experimental features of Gateway API which are supported by NGINX Gateway Fabric. Requires the Gateway
      // APIs installed from the experimental channel.
      //
      // Default: `false`
      withEnable(enable): { nginxGateway+: { gwAPIExperimentalFeatures+: { enable: enable } } },
    },
    // gwAPIInferenceExtension
    gwAPIInferenceExtension: {
      // endpointPicker: EndpointPicker TLS configuration.
      endpointPicker: {
        // disableTLS: Disable TLS for EndpointPicker communication. By default, TLS is enabled.
        // Set to true only for development/testing or when using a service mesh for encryption.
        //
        // Default: `false`
        withDisableTLS(disableTLS): { nginxGateway+: { gwAPIInferenceExtension+: { endpointPicker+: { disableTLS: disableTLS } } } },
        // skipVerify: Disables TLS certificate verification when connecting to the EndpointPicker.
        // If a BackendTLSPolicy is not defined and TLS is enabled, certificate verification is disabled.
        //
        // Default: `false`
        withSkipVerify(skipVerify): { nginxGateway+: { gwAPIInferenceExtension+: { endpointPicker+: { skipVerify: skipVerify } } } },
      },
      // enable: Enable Gateway API Inference Extension support. Allows for configuring InferencePools to route traffic to AI workloads.
      //
      // Default: `false`
      withEnable(enable): { nginxGateway+: { gwAPIInferenceExtension+: { enable: enable } } },
      // endpointPicker: EndpointPicker TLS configuration.
      withEndpointPicker(endpointPicker): { nginxGateway+: { gwAPIInferenceExtension+: { endpointPicker: endpointPicker } } },
      // endpointPicker: EndpointPicker TLS configuration.
      //
      // **Note:** This function merges passed data with existing values
      withEndpointPickerMixin(endpointPicker): { nginxGateway+: { gwAPIInferenceExtension+: { endpointPicker+: endpointPicker } } },
    },
    // The image configuration for the NGINX Gateway Fabric control plane.
    image: {
      // pullPolicy
      //
      // Allowed values: `"Always"`, `"IfNotPresent"`, `"Never"`
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { nginxGateway+: { image+: { pullPolicy: pullPolicy } } },
      // repository: The NGINX Gateway Fabric image to use
      //
      // Default: `"ghcr.io/nginx/nginx-gateway-fabric"`
      withRepository(repository): { nginxGateway+: { image+: { repository: repository } } },
      // tag
      //
      // Default: `"2.9.0"`
      withTag(tag): { nginxGateway+: { image+: { tag: tag } } },
    },
    // leaderElection: The configuration for leader election.
    leaderElection: {
      // Enable leader election. Leader election is used to avoid multiple replicas of the NGINX Gateway Fabric
      // reporting the status of the Gateway API resources. If not enabled, all replicas of NGINX Gateway Fabric
      // will update the statuses of the Gateway API resources.
      //
      // Default: `true`
      withEnable(enable): { nginxGateway+: { leaderElection+: { enable: enable } } },
      // leaseDuration: The duration that non-leader candidates will wait to force acquire leadership. Must be greater than
      // renewDeadline. Must be parsable by https://pkg.go.dev/time#ParseDuration.
      //
      // Default: `""`
      withLeaseDuration(leaseDuration): { nginxGateway+: { leaderElection+: { leaseDuration: leaseDuration } } },
      // lockName: The name of the leader election lock. A Lease object with this name will be created in the same Namespace as
      // the controller.
      //
      // Default: `""`
      withLockName(lockName): { nginxGateway+: { leaderElection+: { lockName: lockName } } },
      // renewDeadline: The duration that the acting leader will retry refreshing leadership before giving up. Must be greater
      // than retryPeriod * 1.2 and less than leaseDuration. Increase this value if leader election is failing due to
      // slow Kubernetes API server responses. Must be parsable by https://pkg.go.dev/time#ParseDuration.
      //
      // Default: `""`
      withRenewDeadline(renewDeadline): { nginxGateway+: { leaderElection+: { renewDeadline: renewDeadline } } },
      // retryPeriod: The duration the leader election clients should wait between action tries. Must be less than renewDeadline.
      // Must be parsable by https://pkg.go.dev/time#ParseDuration.
      //
      // Default: `""`
      withRetryPeriod(retryPeriod): { nginxGateway+: { leaderElection+: { retryPeriod: retryPeriod } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { nginxGateway+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { nginxGateway+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { nginxGateway+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapTolerations(f): { nginxGateway+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { nginxGateway+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapWatchNamespaces(f): { nginxGateway+: { watchNamespaces: std.map(f, super.watchNamespaces) } },
    // Transforms each element using the function f.
    mapWatchSecretNamespaces(f): { nginxGateway+: { watchSecretNamespaces: std.map(f, super.watchSecretNamespaces) } },
    // metrics
    metrics: {
      // Defines the configuration of the serviceMonitor for the nginxGateway control plane.
      serviceMonitor: {
        // Set the annotations to be added to the serviceMonitor.
        withAnnotations(annotations): { nginxGateway+: { metrics+: { serviceMonitor+: { annotations: annotations } } } },
        // Set the annotations to be added to the serviceMonitor.
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { nginxGateway+: { metrics+: { serviceMonitor+: { annotations+: annotations } } } },
        // enable: Enable the serviceMonitor for the control plane.
        //
        // Default: `false`
        withEnable(enable): { nginxGateway+: { metrics+: { serviceMonitor+: { enable: enable } } } },
        // The scraping interval used by the serviceMonitor when scraping metrics.
        //
        // Default: `""`
        withInterval(interval): { nginxGateway+: { metrics+: { serviceMonitor+: { interval: interval } } } },
        // Set the labels to be added to the serviceMonitor.
        withLabels(labels): { nginxGateway+: { metrics+: { serviceMonitor+: { labels: labels } } } },
        // Set the labels to be added to the serviceMonitor.
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { nginxGateway+: { metrics+: { serviceMonitor+: { labels+: labels } } } },
        // tlsConfig is an object that defines the full TLS configuration of the NGINX Gateway Fabric control plane for the Prometheus service monitor.
        // All fields are optional and can be configured by the user. For the full information on the fields that can be used in this object, refer to the official
        // Prometheus documentation: https://prometheus-operator.dev/docs/api-reference/api/#monitoring.coreos.com/v1.TLSConfig
        withTlsConfig(tlsConfig): { nginxGateway+: { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } } },
        // tlsConfig is an object that defines the full TLS configuration of the NGINX Gateway Fabric control plane for the Prometheus service monitor.
        // All fields are optional and can be configured by the user. For the full information on the fields that can be used in this object, refer to the official
        // Prometheus documentation: https://prometheus-operator.dev/docs/api-reference/api/#monitoring.coreos.com/v1.TLSConfig
        //
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { nginxGateway+: { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } } },
      },
      // enable: Enable exposing metrics in the Prometheus format.
      //
      // Default: `true`
      withEnable(enable): { nginxGateway+: { metrics+: { enable: enable } } },
      // Set the port where the Prometheus metrics are exposed.
      //
      // Default: `9113`
      withPort(port): { nginxGateway+: { metrics+: { port: port } } },
      // Enable serving metrics via https. By default metrics are served via http.
      // Please note that this endpoint will be secured with a self-signed certificate.
      //
      // Default: `false`
      withSecure(secure): { nginxGateway+: { metrics+: { secure: secure } } },
      // Defines the configuration of the serviceMonitor for the nginxGateway control plane.
      withServiceMonitor(serviceMonitor): { nginxGateway+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // Defines the configuration of the serviceMonitor for the nginxGateway control plane.
      //
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { nginxGateway+: { metrics+: { serviceMonitor+: serviceMonitor } } },
    },
    // payloadProcessor
    payloadProcessor: {
      // Enable the PayloadProcessor API. PayloadProcessors enable declarative, ordered processing of HTTP request
      // and response payloads by attaching to a Gateway or HTTPRoute, and are used to implement features such as
      // Guardrails for AI workloads.
      //
      // Default: `false`
      withEnable(enable): { nginxGateway+: { payloadProcessor+: { enable: enable } } },
    },
    // plmStorage: Configuration for PLM (Policy Lifecycle Manager) S3-compatible storage.
    // Required when any WAFPolicy uses type: PLM.
    // PLM (f5-waf-policy-controller) must be installed separately.
    plmStorage: {
      // tls
      tls: {
        // caSecretName: The name of the Secret containing the CA certificate for PLM storage TLS verification.
        // Use "namespace/name" format for cross-namespace references.
        //
        // Default: `""`
        withCaSecretName(caSecretName): { nginxGateway+: { plmStorage+: { tls+: { caSecretName: caSecretName } } } },
        // clientSSLSecretName: The name of the Secret containing client TLS certificate and key for mutual TLS with PLM storage.
        // Use "namespace/name" format for cross-namespace references.
        //
        // Default: `""`
        withClientSSLSecretName(clientSSLSecretName): { nginxGateway+: { plmStorage+: { tls+: { clientSSLSecretName: clientSSLSecretName } } } },
        // insecureSkipVerify: Disable TLS certificate verification for PLM storage connections (dev/test only).
        //
        // Default: `false`
        withInsecureSkipVerify(insecureSkipVerify): { nginxGateway+: { plmStorage+: { tls+: { insecureSkipVerify: insecureSkipVerify } } } },
      },
      // credentialsSecretName: The name of the Secret containing S3 credentials for PLM storage.
      // Use "namespace/name" format for cross-namespace references, or plain "name" for the controller namespace.
      //
      // Default: `""`
      withCredentialsSecretName(credentialsSecretName): { nginxGateway+: { plmStorage+: { credentialsSecretName: credentialsSecretName } } },
      // tls
      withTls(tls): { nginxGateway+: { plmStorage+: { tls: tls } } },
      // tls
      //
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { nginxGateway+: { plmStorage+: { tls+: tls } } },
      // url: The URL of the PLM S3-compatible storage endpoint (SeaweedFS filer S3 gateway).
      // Example: https://my-release-f5-waf-seaweed-filer.plm-namespace.svc.cluster.local:9333
      //
      // Default: `""`
      withUrl(url): { nginxGateway+: { plmStorage+: { url: url } } },
    },
    // podDisruptionBudget: PodDisruptionBudget configuration for the NGINX Gateway Fabric control plane.
    podDisruptionBudget: {
      // enable: Enable or disable PodDisruptionBudget for the control plane.
      //
      // Default: `false`
      withEnable(enable): { nginxGateway+: { podDisruptionBudget+: { enable: enable } } },
      // maxUnavailable: Maximum number of pods that can be unavailable after an eviction. Value can be an absolute number (e.g. 1) or a percentage (e.g. 50%). Mutually exclusive with minAvailable.
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { nginxGateway+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
      // minAvailable: Minimum number of pods that must be available after an eviction. Value can be an absolute number (e.g. 1) or a percentage (e.g. 50%). Mutually exclusive with maxUnavailable.
      //
      // Default: `""`
      withMinAvailable(minAvailable): { nginxGateway+: { podDisruptionBudget+: { minAvailable: minAvailable } } },
      // unhealthyPodEvictionPolicy: Defines when unhealthy pods should be considered for eviction. Valid values are IfHealthyBudget and AlwaysAllow.
      //
      // Allowed values: `""`, `"IfHealthyBudget"`, `"AlwaysAllow"`
      //
      // Default: `""`
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { nginxGateway+: { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    // productTelemetry
    productTelemetry: {
      // enable: Enable the collection of product telemetry.
      //
      // Default: `true`
      withEnable(enable): { nginxGateway+: { productTelemetry+: { enable: enable } } },
    },
    // readinessProbe: # Defines the settings for the control plane readiness probe. This probe returns Ready when the controller
    // # has started and is ready to configure NGINX.
    readinessProbe: {
      // enable: Enable the /readyz endpoint on the control plane.
      //
      // Default: `true`
      withEnable(enable): { nginxGateway+: { readinessProbe+: { enable: enable } } },
      // failureThreshold: The number of retries after a failed probe before marking the container as Unready.
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { nginxGateway+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // initialDelaySeconds: The number of seconds after the Pod has started before the readiness probes are initiated.
      //
      // Default: `3`
      withInitialDelaySeconds(initialDelaySeconds): { nginxGateway+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // periodSeconds: How often (in seconds) to perform the readiness probe.
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { nginxGateway+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // port: Port in which the readiness endpoint is exposed.
      //
      // Default: `8081`
      withPort(port): { nginxGateway+: { readinessProbe+: { port: port } } },
      // successThreshold: Minimum consecutive successes for the probe to be considered successful after having failed.
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { nginxGateway+: { readinessProbe+: { successThreshold: successThreshold } } },
      // timeoutSeconds: Number of seconds after which the probe times out.
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { nginxGateway+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // The service configuration for the NGINX Gateway Fabric control plane.
    service: {
      // The annotations of the NGINX Gateway Fabric control plane service.
      withAnnotations(annotations): { nginxGateway+: { service+: { annotations: annotations } } },
      // The annotations of the NGINX Gateway Fabric control plane service.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { nginxGateway+: { service+: { annotations+: annotations } } },
      // The labels of the NGINX Gateway Fabric control plane service.
      withLabels(labels): { nginxGateway+: { service+: { labels: labels } } },
      // The labels of the NGINX Gateway Fabric control plane service.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { nginxGateway+: { service+: { labels+: labels } } },
    },
    // serviceAccount: The serviceaccount configuration for the NGINX Gateway Fabric control plane.
    serviceAccount: {
      // Transforms each element using the function f.
      mapImagePullSecrets(f): { nginxGateway+: { serviceAccount+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } } },
      // Set of custom annotations for the NGINX Gateway Fabric control plane service account.
      withAnnotations(annotations): { nginxGateway+: { serviceAccount+: { annotations: annotations } } },
      // Set of custom annotations for the NGINX Gateway Fabric control plane service account.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { nginxGateway+: { serviceAccount+: { annotations+: annotations } } },
      // automountServiceAccountToken controls whether the Kubernetes service account token is automatically
      // mounted into the control plane pod. Set to false to disable automatic token mounting (e.g. for
      // compliance environments). When disabled, use nginxGateway.extraVolumes to mount a projected token
      // with a custom audience or expiration if required.
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { nginxGateway+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // imagePullSecret: The name of the secret containing docker registry credentials for the control plane.
      // Secret must exist in the same namespace as the helm release.
      //
      // Default: `""`
      withImagePullSecret(imagePullSecret): { nginxGateway+: { serviceAccount+: { imagePullSecret: imagePullSecret } } },
      // imagePullSecrets: A list of secret names containing docker registry credentials for the control plane.
      // Secrets must exist in the same namespace as the helm release.
      withImagePullSecrets(imagePullSecrets): { nginxGateway+: { serviceAccount+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } } },
      // imagePullSecrets: A list of secret names containing docker registry credentials for the control plane.
      // Secrets must exist in the same namespace as the helm release.
      //
      // **Note:** This function appends passed data to existing values
      withImagePullSecretsMixin(imagePullSecrets): { nginxGateway+: { serviceAccount+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } } },
      // The name of the service account of the NGINX Gateway Fabric control plane pods. Used for RBAC.
      //
      // Default: `""`
      withName(name): { nginxGateway+: { serviceAccount+: { name: name } } },
    },
    // snippets
    snippets: {
      // enable: Enable Snippets feature through SnippetsFilter and SnippetsPolicy APIs. SnippetsFilters allow inserting
      // NGINX configuration into the generated NGINX config for HTTPRoute and GRPCRoute resources. SnippetsPolicies
      // allow inserting NGINX configuration into the generated NGINX config for Gateway resources.
      //
      // Default: `false`
      withEnable(enable): { nginxGateway+: { snippets+: { enable: enable } } },
    },
    // snippetsFilters
    snippetsFilters: {
      // This flag is deprecated in favor of the snippets.enable flag. The latter will enable snippets for both SnippetsFilters
      // and SnippetsPolicies. Enable SnippetsFilters feature. SnippetsFilters allow inserting NGINX configuration into
      // the generated NGINX config for HTTPRoute and GRPCRoute resources.
      //
      // Default: `false`
      withEnable(enable): { nginxGateway+: { snippetsFilters+: { enable: enable } } },
    },
    // The affinity of the NGINX Gateway Fabric control plane pod.
    withAffinity(affinity): { nginxGateway+: { affinity: affinity } },
    // The affinity of the NGINX Gateway Fabric control plane pod.
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { nginxGateway+: { affinity+: affinity } },
    // autoscaling: Autoscaling configuration for the NGINX Gateway Fabric control plane.
    withAutoscaling(autoscaling): { nginxGateway+: { autoscaling: autoscaling } },
    // autoscaling: Autoscaling configuration for the NGINX Gateway Fabric control plane.
    //
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { nginxGateway+: { autoscaling+: autoscaling } },
    // The dynamic configuration for the control plane that is contained in the NginxGateway resource.
    withConfig(config): { nginxGateway+: { config: config } },
    // configAnnotations: Set of custom annotations for NginxGateway objects.
    withConfigAnnotations(configAnnotations): { nginxGateway+: { configAnnotations: configAnnotations } },
    // configAnnotations: Set of custom annotations for NginxGateway objects.
    //
    // **Note:** This function merges passed data with existing values
    withConfigAnnotationsMixin(configAnnotations): { nginxGateway+: { configAnnotations+: configAnnotations } },
    // The dynamic configuration for the control plane that is contained in the NginxGateway resource.
    //
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { nginxGateway+: { config+: config } },
    // externalLoadBalancer
    withExternalLoadBalancer(externalLoadBalancer): { nginxGateway+: { externalLoadBalancer: externalLoadBalancer } },
    // externalLoadBalancer
    //
    // **Note:** This function merges passed data with existing values
    withExternalLoadBalancerMixin(externalLoadBalancer): { nginxGateway+: { externalLoadBalancer+: externalLoadBalancer } },
    // extraArgs: Additional command-line arguments for the nginx-gateway container.
    withExtraArgs(extraArgs): { nginxGateway+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // extraArgs: Additional command-line arguments for the nginx-gateway container.
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { nginxGateway+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // extraVolumeMounts are the additional volume mounts for the nginx-gateway container.
    withExtraVolumeMounts(extraVolumeMounts): { nginxGateway+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // extraVolumeMounts are the additional volume mounts for the nginx-gateway container.
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { nginxGateway+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // extraVolumes for the NGINX Gateway Fabric control plane pod. Use in conjunction with
    // nginxGateway.extraVolumeMounts mount additional volumes to the container.
    withExtraVolumes(extraVolumes): { nginxGateway+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // extraVolumes for the NGINX Gateway Fabric control plane pod. Use in conjunction with
    // nginxGateway.extraVolumeMounts mount additional volumes to the container.
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { nginxGateway+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // gatewayClassAnnotations: Set of custom annotations for GatewayClass objects.
    withGatewayClassAnnotations(gatewayClassAnnotations): { nginxGateway+: { gatewayClassAnnotations: gatewayClassAnnotations } },
    // gatewayClassAnnotations: Set of custom annotations for GatewayClass objects.
    //
    // **Note:** This function merges passed data with existing values
    withGatewayClassAnnotationsMixin(gatewayClassAnnotations): { nginxGateway+: { gatewayClassAnnotations+: gatewayClassAnnotations } },
    // The name of the GatewayClass that will be created as part of this release. Every NGINX Gateway
    // Fabric must have a unique corresponding GatewayClass resource. NGINX Gateway Fabric only processes resources that
    // belong to its class - i.e. have the "gatewayClassName" field resource equal to the class.
    //
    // Default: `"nginx"`
    withGatewayClassName(gatewayClassName): { nginxGateway+: { gatewayClassName: gatewayClassName } },
    // gatewayControllerName: The name of the Gateway controller. The controller name must be of the form: DOMAIN/PATH. The controller's domain
    // is gateway.nginx.org.
    //
    // Default: `"gateway.nginx.org/nginx-gateway-controller"`
    withGatewayControllerName(gatewayControllerName): { nginxGateway+: { gatewayControllerName: gatewayControllerName } },
    // gwAPIExperimentalFeatures
    withGwAPIExperimentalFeatures(gwAPIExperimentalFeatures): { nginxGateway+: { gwAPIExperimentalFeatures: gwAPIExperimentalFeatures } },
    // gwAPIExperimentalFeatures
    //
    // **Note:** This function merges passed data with existing values
    withGwAPIExperimentalFeaturesMixin(gwAPIExperimentalFeatures): { nginxGateway+: { gwAPIExperimentalFeatures+: gwAPIExperimentalFeatures } },
    // gwAPIInferenceExtension
    withGwAPIInferenceExtension(gwAPIInferenceExtension): { nginxGateway+: { gwAPIInferenceExtension: gwAPIInferenceExtension } },
    // gwAPIInferenceExtension
    //
    // **Note:** This function merges passed data with existing values
    withGwAPIInferenceExtensionMixin(gwAPIInferenceExtension): { nginxGateway+: { gwAPIInferenceExtension+: gwAPIInferenceExtension } },
    // The image configuration for the NGINX Gateway Fabric control plane.
    withImage(image): { nginxGateway+: { image: image } },
    // The image configuration for the NGINX Gateway Fabric control plane.
    //
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { nginxGateway+: { image+: image } },
    // The kind of the NGINX Gateway Fabric installation - currently, only deployment is supported.
    //
    // Allowed values: `"deployment"`
    //
    // Default: `"deployment"`
    withKind(kind): { nginxGateway+: { kind: kind } },
    // Set of labels to be added for NGINX Gateway Fabric deployment.
    withLabels(labels): { nginxGateway+: { labels: labels } },
    // Set of labels to be added for NGINX Gateway Fabric deployment.
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { nginxGateway+: { labels+: labels } },
    // leaderElection: The configuration for leader election.
    withLeaderElection(leaderElection): { nginxGateway+: { leaderElection: leaderElection } },
    // leaderElection: The configuration for leader election.
    //
    // **Note:** This function merges passed data with existing values
    withLeaderElectionMixin(leaderElection): { nginxGateway+: { leaderElection+: leaderElection } },
    // The lifecycle hooks for the nginx-gateway container. See https://kubernetes.io/docs/tasks/configure-pod-container/define-lifecycle-hook/
    withLifecycle(lifecycle): { nginxGateway+: { lifecycle: lifecycle } },
    // The lifecycle hooks for the nginx-gateway container. See https://kubernetes.io/docs/tasks/configure-pod-container/define-lifecycle-hook/
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { nginxGateway+: { lifecycle+: lifecycle } },
    // metrics
    withMetrics(metrics): { nginxGateway+: { metrics: metrics } },
    // metrics
    //
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { nginxGateway+: { metrics+: metrics } },
    // The name of the NGINX Gateway Fabric deployment - if not present, then by default uses release name given during installation.
    //
    // Default: `""`
    withName(name): { nginxGateway+: { name: name } },
    // The nodeSelector of the NGINX Gateway Fabric control plane pod.
    withNodeSelector(nodeSelector): { nginxGateway+: { nodeSelector: nodeSelector } },
    // The nodeSelector of the NGINX Gateway Fabric control plane pod.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { nginxGateway+: { nodeSelector+: nodeSelector } },
    // payloadProcessor
    withPayloadProcessor(payloadProcessor): { nginxGateway+: { payloadProcessor: payloadProcessor } },
    // payloadProcessor
    //
    // **Note:** This function merges passed data with existing values
    withPayloadProcessorMixin(payloadProcessor): { nginxGateway+: { payloadProcessor+: payloadProcessor } },
    // plmStorage: Configuration for PLM (Policy Lifecycle Manager) S3-compatible storage.
    // Required when any WAFPolicy uses type: PLM.
    // PLM (f5-waf-policy-controller) must be installed separately.
    withPlmStorage(plmStorage): { nginxGateway+: { plmStorage: plmStorage } },
    // plmStorage: Configuration for PLM (Policy Lifecycle Manager) S3-compatible storage.
    // Required when any WAFPolicy uses type: PLM.
    // PLM (f5-waf-policy-controller) must be installed separately.
    //
    // **Note:** This function merges passed data with existing values
    withPlmStorageMixin(plmStorage): { nginxGateway+: { plmStorage+: plmStorage } },
    // podAnnotations: Set of custom annotations for the NGINX Gateway Fabric pods.
    withPodAnnotations(podAnnotations): { nginxGateway+: { podAnnotations: podAnnotations } },
    // podAnnotations: Set of custom annotations for the NGINX Gateway Fabric pods.
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { nginxGateway+: { podAnnotations+: podAnnotations } },
    // podDisruptionBudget: PodDisruptionBudget configuration for the NGINX Gateway Fabric control plane.
    withPodDisruptionBudget(podDisruptionBudget): { nginxGateway+: { podDisruptionBudget: podDisruptionBudget } },
    // podDisruptionBudget: PodDisruptionBudget configuration for the NGINX Gateway Fabric control plane.
    //
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { nginxGateway+: { podDisruptionBudget+: podDisruptionBudget } },
    // priorityClassName: The priority class name for the NGINX Gateway Fabric control plane pod.
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { nginxGateway+: { priorityClassName: priorityClassName } },
    // productTelemetry
    withProductTelemetry(productTelemetry): { nginxGateway+: { productTelemetry: productTelemetry } },
    // productTelemetry
    //
    // **Note:** This function merges passed data with existing values
    withProductTelemetryMixin(productTelemetry): { nginxGateway+: { productTelemetry+: productTelemetry } },
    // readinessProbe: # Defines the settings for the control plane readiness probe. This probe returns Ready when the controller
    // # has started and is ready to configure NGINX.
    withReadinessProbe(readinessProbe): { nginxGateway+: { readinessProbe: readinessProbe } },
    // readinessProbe: # Defines the settings for the control plane readiness probe. This probe returns Ready when the controller
    // # has started and is ready to configure NGINX.
    //
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { nginxGateway+: { readinessProbe+: readinessProbe } },
    // The number of replicas of the NGINX Gateway Fabric Deployment. This value is ignored if autoscaling.enable is true.
    //
    // Default: `1`
    withReplicas(replicas): { nginxGateway+: { replicas: replicas } },
    // resources: The resource requests and/or limits of the nginx-gateway container.
    withResources(resources): { nginxGateway+: { resources: resources } },
    // resources: The resource requests and/or limits of the nginx-gateway container.
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { nginxGateway+: { resources+: resources } },
    // The service configuration for the NGINX Gateway Fabric control plane.
    withService(service): { nginxGateway+: { service: service } },
    // serviceAccount: The serviceaccount configuration for the NGINX Gateway Fabric control plane.
    withServiceAccount(serviceAccount): { nginxGateway+: { serviceAccount: serviceAccount } },
    // serviceAccount: The serviceaccount configuration for the NGINX Gateway Fabric control plane.
    //
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { nginxGateway+: { serviceAccount+: serviceAccount } },
    // The service configuration for the NGINX Gateway Fabric control plane.
    //
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { nginxGateway+: { service+: service } },
    // snippets
    withSnippets(snippets): { nginxGateway+: { snippets: snippets } },
    // snippetsFilters
    withSnippetsFilters(snippetsFilters): { nginxGateway+: { snippetsFilters: snippetsFilters } },
    // snippetsFilters
    //
    // **Note:** This function merges passed data with existing values
    withSnippetsFiltersMixin(snippetsFilters): { nginxGateway+: { snippetsFilters+: snippetsFilters } },
    // snippets
    //
    // **Note:** This function merges passed data with existing values
    withSnippetsMixin(snippets): { nginxGateway+: { snippets+: snippets } },
    // terminationGracePeriodSeconds: The termination grace period of the NGINX Gateway Fabric control plane pod.
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { nginxGateway+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // tolerations: Tolerations for the NGINX Gateway Fabric control plane pod.
    withTolerations(tolerations): { nginxGateway+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // tolerations: Tolerations for the NGINX Gateway Fabric control plane pod.
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { nginxGateway+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints: The topology spread constraints for the NGINX Gateway Fabric control plane pod.
    withTopologySpreadConstraints(topologySpreadConstraints): { nginxGateway+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // topologySpreadConstraints: The topology spread constraints for the NGINX Gateway Fabric control plane pod.
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { nginxGateway+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // watchNamespaces: List of namespaces to watch for resources. If not set, all namespaces are watched.
    // The controller's own namespace is always included.
    // NOTE: If PLM is installed and configured via nginxGateway.plmStorage, ensure PLM's
    // policyController.watchNamespace covers the namespaces where APPolicy and APLogConf
    // resources will be created.
    withWatchNamespaces(watchNamespaces): { nginxGateway+: { watchNamespaces: if std.isArray(v=watchNamespaces) then watchNamespaces else [watchNamespaces] } },
    // watchNamespaces: List of namespaces to watch for resources. If not set, all namespaces are watched.
    // The controller's own namespace is always included.
    // NOTE: If PLM is installed and configured via nginxGateway.plmStorage, ensure PLM's
    // policyController.watchNamespace covers the namespaces where APPolicy and APLogConf
    // resources will be created.
    //
    // **Note:** This function appends passed data to existing values
    withWatchNamespacesMixin(watchNamespaces): { nginxGateway+: { watchNamespaces+: if std.isArray(v=watchNamespaces) then watchNamespaces else [watchNamespaces] } },
    // watchSecretLabelSelector: Label selector to restrict which Secrets the controller watches and caches
    // (e.g. "gateway.nginx.org/watch=true"). If not set, all Secrets in the watch scope are watched.
    // Secrets in the NGF namespace are always watched, and Secrets that NGF provisions for Gateways
    // are labeled automatically.
    // NOTE: Label every Secret referenced by Gateway resources (TLS certificates, etc.) with a label
    // matching the selector before enabling this option to avoid breaking existing Gateway configurations.
    //
    // Default: `""`
    withWatchSecretLabelSelector(watchSecretLabelSelector): { nginxGateway+: { watchSecretLabelSelector: watchSecretLabelSelector } },
    // watchSecretNamespaces: List of namespaces to watch for Secrets. If not set, Secrets are watched in the same namespaces as all
    // other resources (see watchNamespaces). The controller's own namespace is always included. When set, the
    // chart grants Secret permissions only in these namespaces and the release namespace, instead of cluster-wide.
    // NOTE: Every namespace that contains a Gateway, or a Secret referenced by Gateway API or NGINX Gateway Fabric
    // resources, must be listed; Secrets in other namespaces are treated as if they do not exist. If watchNamespaces
    // is also set, these namespaces must be a subset of it.
    withWatchSecretNamespaces(watchSecretNamespaces): { nginxGateway+: { watchSecretNamespaces: if std.isArray(v=watchSecretNamespaces) then watchSecretNamespaces else [watchSecretNamespaces] } },
    // watchSecretNamespaces: List of namespaces to watch for Secrets. If not set, Secrets are watched in the same namespaces as all
    // other resources (see watchNamespaces). The controller's own namespace is always included. When set, the
    // chart grants Secret permissions only in these namespaces and the release namespace, instead of cluster-wide.
    // NOTE: Every namespace that contains a Gateway, or a Secret referenced by Gateway API or NGINX Gateway Fabric
    // resources, must be listed; Secrets in other namespaces are treated as if they do not exist. If watchNamespaces
    // is also set, these namespaces must be a subset of it.
    //
    // **Note:** This function appends passed data to existing values
    withWatchSecretNamespacesMixin(watchSecretNamespaces): { nginxGateway+: { watchSecretNamespaces+: if std.isArray(v=watchSecretNamespaces) then watchSecretNamespaces else [watchSecretNamespaces] } },
  },
  // The certGenerator section contains the configuration for the cert-generator Job.
  withCertGenerator(certGenerator): { certGenerator: certGenerator },
  // The certGenerator section contains the configuration for the cert-generator Job.
  //
  // **Note:** This function merges passed data with existing values
  withCertGeneratorMixin(certGenerator): { certGenerator+: certGenerator },
  // clusterDomain: The DNS cluster domain of your Kubernetes cluster.
  //
  // Default: `"cluster.local"`
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  // extraObjects: A list of extra Kubernetes manifests to deploy. Each item is a raw YAML string representing a complete
  // Kubernetes resource. Useful for deploying additional resources (e.g. ConfigMaps, Secrets, NetworkPolicies)
  // alongside the chart without creating a separate chart.
  withExtraObjects(extraObjects): { extraObjects: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // extraObjects: A list of extra Kubernetes manifests to deploy. Each item is a raw YAML string representing a complete
  // Kubernetes resource. Useful for deploying additional resources (e.g. ConfigMaps, Secrets, NetworkPolicies)
  // alongside the chart without creating a separate chart.
  //
  // **Note:** This function appends passed data to existing values
  withExtraObjectsMixin(extraObjects): { extraObjects+: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // fullnameOverride: String to fully override the generated resource names.
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // gateways: (list/map) Gateway objects, either as a list or as a map keyed by Gateway name. View
  // https://gateway-api.sigs.k8s.io/reference/api-spec/#gateway for full Gateway reference.
  // Prefer the map form when layering values files: Helm replaces lists wholesale, so overriding one
  // field of one gateway in a list means re-declaring every gateway, whereas maps are deep-merged.
  // `spec.listeners` accepts the same two shapes, keyed by listener name.
  withGateways(gateways): { gateways: gateways },
  // gateways: (list/map) Gateway objects, either as a list or as a map keyed by Gateway name. View
  // https://gateway-api.sigs.k8s.io/reference/api-spec/#gateway for full Gateway reference.
  // Prefer the map form when layering values files: Helm replaces lists wholesale, so overriding one
  // field of one gateway in a list means re-declaring every gateway, whereas maps are deep-merged.
  // `spec.listeners` accepts the same two shapes, keyed by listener name.
  //
  // **Note:** This function merges passed data with existing values
  withGatewaysMixin(gateways): { gateways+: gateways },
  // global: Global values are values that can be accessed from any chart or subchart by exactly the same name.
  withGlobal(global): { global: global },
  // global: Global values are values that can be accessed from any chart or subchart by exactly the same name.
  //
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // nameOverride: String to partially override the chart name used for resource naming.
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // The nginx section contains the configuration for all NGINX data plane deployments
  // installed by the NGINX Gateway Fabric control plane.
  withNginx(nginx): { nginx: nginx },
  // The nginxGateway section contains configuration for the NGINX Gateway Fabric control plane deployment.
  withNginxGateway(nginxGateway): { nginxGateway: nginxGateway },
  // The nginxGateway section contains configuration for the NGINX Gateway Fabric control plane deployment.
  //
  // **Note:** This function merges passed data with existing values
  withNginxGatewayMixin(nginxGateway): { nginxGateway+: nginxGateway },
  // The nginx section contains the configuration for all NGINX data plane deployments
  // installed by the NGINX Gateway Fabric control plane.
  //
  // **Note:** This function merges passed data with existing values
  withNginxMixin(nginx): { nginx+: nginx },
  // serverTLSDomain: The domain suffix used in the server TLS certificate SAN and agent config host. Defaults to "svc".
  //
  // Default: `"svc"`
  withServerTLSDomain(serverTLSDomain): { serverTLSDomain: serverTLSDomain },
}
