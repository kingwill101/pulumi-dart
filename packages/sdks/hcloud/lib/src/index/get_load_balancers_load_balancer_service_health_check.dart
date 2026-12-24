// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancers_load_balancer_service_health_check_http.dart';

class const GetLoadBalancersLoadBalancerServiceHealthCheck({
  required final pulumi.Input<
    List<GetLoadBalancersLoadBalancerServiceHealthCheckHttp>
  >
  https,
  required final pulumi.Input<int> interval,
  required final pulumi.Input<int> port,
  required final pulumi.Input<String> protocol,
  required final pulumi.Input<int> retries,
  required final pulumi.Input<int> timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'https':
          pulumi.Input.mapInputValue<
            List<GetLoadBalancersLoadBalancerServiceHealthCheckHttp>,
            List<Map<String, dynamic>>
          >(
            https,
            (value) =>
                pulumi.Input.encodeList<
                  GetLoadBalancersLoadBalancerServiceHealthCheckHttp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'interval': interval,
      'port': port,
      'protocol': protocol,
      'retries': retries,
      'timeout': timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      https: pulumi.decodeInput(
        map['https'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancersLoadBalancerServiceHealthCheckHttp.fromMap,
        ),
      ),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      retries: pulumi.decodeInput(map['retries'], pulumi.decodeInt),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeInt),
    );
  }
}
