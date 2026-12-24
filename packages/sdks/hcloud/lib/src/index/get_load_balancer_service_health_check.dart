// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_service_health_check_http.dart';

class const GetLoadBalancerServiceHealthCheck({
  /// (list) List of http configurations when `protocol` is `http` or `https`.
  required final pulumi.Input<List<GetLoadBalancerServiceHealthCheckHttp>>
  https,

  /// (int) Interval how often the health check will be performed, in seconds.
  required final pulumi.Input<int> interval,

  /// (int) Port the health check tries to connect to. Can be everything between `1` and `65535`.
  required final pulumi.Input<int> port,

  /// (string) Protocol the health check uses. `http`, `https` or `tcp`
  required final pulumi.Input<String> protocol,

  /// (int) Number of tries a health check will be performed until a target will be listed as `unhealthy`.
  required final pulumi.Input<int> retries,

  /// (int) Timeout when a health check try will be canceled if there is no response, in seconds.
  required final pulumi.Input<int> timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'https':
          pulumi.Input.mapInputValue<
            List<GetLoadBalancerServiceHealthCheckHttp>,
            List<Map<String, dynamic>>
          >(
            https,
            (value) =>
                pulumi.Input.encodeList<
                  GetLoadBalancerServiceHealthCheckHttp,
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
          GetLoadBalancerServiceHealthCheckHttp.fromMap,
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
