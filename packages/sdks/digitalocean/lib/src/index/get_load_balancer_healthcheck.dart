// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerHealthcheck({
  /// the number of seconds between between two consecutive health checks
  required final pulumi.Input<int> checkIntervalSeconds,

  /// the number of times a health check must pass for a backend droplet to be marked 'healthy' and be re-added to the pool
  required final pulumi.Input<int> healthyThreshold,

  /// the path on the backend Droplets to which the Load Balancer will send a request
  required final pulumi.Input<String> path,

  /// the port on the backend droplets on which the health check will attempt a connection
  required final pulumi.Input<int> port,

  /// the protocol used for health checks sent to the backend droplets
  required final pulumi.Input<String> protocol,

  /// the number of seconds to wait for a response until marking a health check as failed
  required final pulumi.Input<int> responseTimeoutSeconds,

  /// The number of times a health check must fail for a backend droplet to be marked 'unhealthy' and be removed from the pool
  required final pulumi.Input<int> unhealthyThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkIntervalSeconds': checkIntervalSeconds,
      'healthyThreshold': healthyThreshold,
      'path': path,
      'port': port,
      'protocol': protocol,
      'responseTimeoutSeconds': responseTimeoutSeconds,
      'unhealthyThreshold': unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkIntervalSeconds: pulumi.decodeInput(
        map['checkIntervalSeconds'],
        pulumi.decodeInt,
      ),
      healthyThreshold: pulumi.decodeInput(
        map['healthyThreshold'],
        pulumi.decodeInt,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      responseTimeoutSeconds: pulumi.decodeInput(
        map['responseTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      unhealthyThreshold: pulumi.decodeInput(
        map['unhealthyThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
