// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_service_health_check.dart';
import 'get_load_balancer_service_http.dart';

class const GetLoadBalancerService({
  /// (int) Port the service connects to the targets on. Can be everything between `1` and `65535`.
  required final pulumi.Input<int> destinationPort,

  /// (list) List of http configurations when `protocol` is `http` or `https`.
  required final pulumi.Input<List<GetLoadBalancerServiceHealthCheck>>
  healthChecks,

  /// (list) List of http configurations when `protocol` is `http` or `https`.
  required final pulumi.Input<List<GetLoadBalancerServiceHttp>> https,

  /// (int) Port the service listen on. Can be everything between `1` and `65535`. Must be unique per Load Balancer.
  required final pulumi.Input<int> listenPort,

  /// (string) Protocol the health check uses. `http`, `https` or `tcp`
  required final pulumi.Input<String> protocol,

  /// (bool) Enable proxyprotocol.
  required final pulumi.Input<bool> proxyprotocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPort': destinationPort,
      'healthChecks':
          pulumi.Input.mapInputValue<
            List<GetLoadBalancerServiceHealthCheck>,
            List<Map<String, dynamic>>
          >(
            healthChecks,
            (value) =>
                pulumi.Input.encodeList<
                  GetLoadBalancerServiceHealthCheck,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'https':
          pulumi.Input.mapInputValue<
            List<GetLoadBalancerServiceHttp>,
            List<Map<String, dynamic>>
          >(
            https,
            (value) =>
                pulumi.Input.encodeList<
                  GetLoadBalancerServiceHttp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'listenPort': listenPort,
      'protocol': protocol,
      'proxyprotocol': proxyprotocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPort: pulumi.decodeInput(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      healthChecks: pulumi.decodeInput(
        map['healthChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancerServiceHealthCheck.fromMap,
        ),
      ),
      https: pulumi.decodeInput(
        map['https'],
        (value) =>
            pulumi.decodeObjectList(value, GetLoadBalancerServiceHttp.fromMap),
      ),
      listenPort: pulumi.decodeInput(map['listenPort'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      proxyprotocol: pulumi.decodeInput(
        map['proxyprotocol'],
        pulumi.decodeBool,
      ),
    );
  }
}
