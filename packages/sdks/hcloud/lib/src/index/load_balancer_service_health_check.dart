// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_service_health_check_http.dart';

class const LoadBalancerServiceHealthCheck({
  /// HTTP configuration. Required if `protocol` is `http`.
  final pulumi.Input<LoadBalancerServiceHealthCheckHttp?>? http,

  /// Interval how often the health check will be performed, in seconds.
  required final pulumi.Input<int> interval,

  /// Port the health check tries to connect to, required if protocol is `tcp`. Can be everything between `1` and `65535`. Must be unique per Load Balancer.
  required final pulumi.Input<int> port,

  /// Protocol the health check uses. `http` or `tcp`
  required final pulumi.Input<String> protocol,

  /// Number of tries a health check will be performed until a target will be listed as `unhealthy`.
  required final pulumi.Input<int> retries,

  /// Timeout when a health check try will be canceled if there is no response, in seconds.
  required final pulumi.Input<int> timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'http':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerServiceHealthCheckHttp,
            Map<String, dynamic>
          >(http, (value) => value.toMap()),
      'interval': interval,
      'port': port,
      'protocol': protocol,
      'retries': retries,
      'timeout': timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      http: pulumi.decodeOptionalObjectInput(
        map['http'],
        LoadBalancerServiceHealthCheckHttp.fromMap,
      ),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      retries: pulumi.decodeInput(map['retries'], pulumi.decodeInt),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeInt),
    );
  }
}
