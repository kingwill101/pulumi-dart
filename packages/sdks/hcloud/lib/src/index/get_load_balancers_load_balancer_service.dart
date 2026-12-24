// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancers_load_balancer_service_health_check.dart';
import 'get_load_balancers_load_balancer_service_http.dart';

class const GetLoadBalancersLoadBalancerService({
  required final pulumi.Input<int> destinationPort,
  required final pulumi.Input<
    List<GetLoadBalancersLoadBalancerServiceHealthCheck>
  >
  healthChecks,
  required final pulumi.Input<List<GetLoadBalancersLoadBalancerServiceHttp>>
  https,
  required final pulumi.Input<int> listenPort,
  required final pulumi.Input<String> protocol,
  required final pulumi.Input<bool> proxyprotocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPort': destinationPort,
      'healthChecks':
          pulumi.Input.mapInputValue<
            List<GetLoadBalancersLoadBalancerServiceHealthCheck>,
            List<Map<String, dynamic>>
          >(
            healthChecks,
            (value) =>
                pulumi.Input.encodeList<
                  GetLoadBalancersLoadBalancerServiceHealthCheck,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'https':
          pulumi.Input.mapInputValue<
            List<GetLoadBalancersLoadBalancerServiceHttp>,
            List<Map<String, dynamic>>
          >(
            https,
            (value) =>
                pulumi.Input.encodeList<
                  GetLoadBalancersLoadBalancerServiceHttp,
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
          GetLoadBalancersLoadBalancerServiceHealthCheck.fromMap,
        ),
      ),
      https: pulumi.decodeInput(
        map['https'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancersLoadBalancerServiceHttp.fromMap,
        ),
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
