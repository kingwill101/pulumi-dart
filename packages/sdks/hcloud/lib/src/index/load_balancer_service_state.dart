// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_service_health_check.dart';
import 'load_balancer_service_http.dart';

/// Input properties used for looking up and filtering LoadBalancerService resources.
class const LoadBalancerServiceState({
  /// Port the service connects to the targets on, required if protocol is `tcp`. Can be everything between `1` and `65535`.
  final pulumi.Input<int?>? destinationPort,

  /// Health Check configuration when `protocol` is `http` or `https`.
  final pulumi.Input<LoadBalancerServiceHealthCheck?>? healthCheck,

  /// HTTP configuration when `protocol` is `http` or `https`.
  final pulumi.Input<LoadBalancerServiceHttp?>? http,

  /// Port the service listen on, required if protocol is `tcp`. Can be everything between `1` and `65535`. Must be unique per Load Balancer.
  final pulumi.Input<int?>? listenPort,

  /// Id of the load balancer this service belongs to.
  final pulumi.Input<String?>? loadBalancerId,

  /// Protocol of the service. `http`, `https` or `tcp`
  final pulumi.Input<String?>? protocol,

  /// Enable proxyprotocol.
  final pulumi.Input<bool?>? proxyprotocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPort': ?destinationPort,
      'healthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerServiceHealthCheck,
            Map<String, dynamic>
          >(healthCheck, (value) => value.toMap()),
      'http':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerServiceHttp,
            Map<String, dynamic>
          >(http, (value) => value.toMap()),
      'listenPort': ?listenPort,
      'loadBalancerId': ?loadBalancerId,
      'protocol': ?protocol,
      'proxyprotocol': ?proxyprotocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPort: pulumi.decodeOptionalInput(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      healthCheck: pulumi.decodeOptionalObjectInput(
        map['healthCheck'],
        LoadBalancerServiceHealthCheck.fromMap,
      ),
      http: pulumi.decodeOptionalObjectInput(
        map['http'],
        LoadBalancerServiceHttp.fromMap,
      ),
      listenPort: pulumi.decodeOptionalInput(
        map['listenPort'],
        pulumi.decodeInt,
      ),
      loadBalancerId: pulumi.decodeOptionalInput(
        map['loadBalancerId'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      proxyprotocol: pulumi.decodeOptionalInput(
        map['proxyprotocol'],
        pulumi.decodeBool,
      ),
    );
  }
}
