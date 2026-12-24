// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HTTPHealthCheckResponse({
  /// The value of the host header in the HTTP health check request. If left empty (default value), the host header is set to the destination IP address to which health check packets are sent. The destination IP address depends on the type of load balancer. For details, see: https://cloud.google.com/load-balancing/docs/health-check-concepts#hc-packet-dest
  required final pulumi.Input<String> host,

  /// The TCP port number to which the health check prober sends packets. The default value is 80. Valid values are 1 through 65535.
  required final pulumi.Input<int> port,

  /// Not supported.
  required final pulumi.Input<String> portName,

  /// Specifies how a port is selected for health checking. Can be one of the following values: USE_FIXED_PORT: Specifies a port number explicitly using the port field in the health check. Supported by backend services for pass-through load balancers and backend services for proxy load balancers. Also supported in legacy HTTP health checks for target pools. The health check supports all backends supported by the backend service provided the backend can be health checked. For example, GCE_VM_IP network endpoint groups, GCE_VM_IP_PORT network endpoint groups, and instance group backends. USE_NAMED_PORT: Not supported. USE_SERVING_PORT: Provides an indirect method of specifying the health check port by referring to the backend service. Only supported by backend services for proxy load balancers. Not supported by target pools. Not supported by backend services for pass-through load balancers. Supports all backends that can be health checked; for example, GCE_VM_IP_PORT network endpoint groups and instance group backends. For GCE_VM_IP_PORT network endpoint group backends, the health check uses the port number specified for each endpoint in the network endpoint group. For instance group backends, the health check uses the port number determined by looking up the backend service's named port in the instance group's list of named ports.
  required final pulumi.Input<String> portSpecification,

  /// Specifies the type of proxy header to append before sending data to the backend, either NONE or PROXY_V1. The default is NONE.
  required final pulumi.Input<String> proxyHeader,

  /// The request path of the HTTP health check request. The default value is /.
  required final pulumi.Input<String> requestPath,

  /// Creates a content-based HTTP health check. In addition to the required HTTP 200 (OK) status code, you can configure the health check to pass only when the backend sends this specific ASCII response string within the first 1024 bytes of the HTTP response body. For details, see: https://cloud.google.com/load-balancing/docs/health-check-concepts#criteria-protocol-http
  required final pulumi.Input<String> response,

  /// Weight report mode. used for weighted Load Balancing.
  required final pulumi.Input<String> weightReportMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': host,
      'port': port,
      'portName': portName,
      'portSpecification': portSpecification,
      'proxyHeader': proxyHeader,
      'requestPath': requestPath,
      'response': response,
      'weightReportMode': weightReportMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      portName: pulumi.decodeInput(map['portName'], pulumi.decodeString),
      portSpecification: pulumi.decodeInput(
        map['portSpecification'],
        pulumi.decodeString,
      ),
      proxyHeader: pulumi.decodeInput(map['proxyHeader'], pulumi.decodeString),
      requestPath: pulumi.decodeInput(map['requestPath'], pulumi.decodeString),
      response: pulumi.decodeInput(map['response'], pulumi.decodeString),
      weightReportMode: pulumi.decodeInput(
        map['weightReportMode'],
        pulumi.decodeString,
      ),
    );
  }
}
