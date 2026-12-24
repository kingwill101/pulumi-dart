// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerHealthcheck({
  /// The number of seconds between two consecutive health checks. If not specified, the default value is `10`.
  final pulumi.Input<int?>? checkIntervalSeconds,

  /// The number of times a health check must pass for a backend Droplet to be marked "healthy" and be re-added to the pool. If not specified, the default value is `5`.
  final pulumi.Input<int?>? healthyThreshold,

  /// The path on the backend Droplets to which the Load Balancer instance will send a request.
  final pulumi.Input<String?>? path,

  /// An integer representing the port on the backend Droplets on which the health check will attempt a connection.
  required final pulumi.Input<int> port,

  /// The protocol used for health checks sent to the backend Droplets. The possible values are `http`, `https` or `tcp`.
  required final pulumi.Input<String> protocol,

  /// The number of seconds the Load Balancer instance will wait for a response until marking a health check as failed. If not specified, the default value is `5`.
  final pulumi.Input<int?>? responseTimeoutSeconds,

  /// The number of times a health check must fail for a backend Droplet to be marked "unhealthy" and be removed from the pool. If not specified, the default value is `3`.
  final pulumi.Input<int?>? unhealthyThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkIntervalSeconds': ?checkIntervalSeconds,
      'healthyThreshold': ?healthyThreshold,
      'path': ?path,
      'port': port,
      'protocol': protocol,
      'responseTimeoutSeconds': ?responseTimeoutSeconds,
      'unhealthyThreshold': ?unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkIntervalSeconds: pulumi.decodeOptionalInput(
        map['checkIntervalSeconds'],
        pulumi.decodeInt,
      ),
      healthyThreshold: pulumi.decodeOptionalInput(
        map['healthyThreshold'],
        pulumi.decodeInt,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      responseTimeoutSeconds: pulumi.decodeOptionalInput(
        map['responseTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      unhealthyThreshold: pulumi.decodeOptionalInput(
        map['unhealthyThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
