// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerServiceHealthCheckHttp({
  /// string) Domain we try to access when performing the Health Check.
  required final pulumi.Input<String> domain,

  /// (string) Path we try to access when performing the Health Check.
  required final pulumi.Input<String> path,

  /// (string) Response we expect to be included in the Target response when a Health Check was performed.
  required final pulumi.Input<String> response,

  /// (list[int]) We expect that the target answers with these status codes. If not the target is marked as `unhealthy`.
  required final pulumi.Input<List<int>> statusCodes,

  /// (bool) Enable TLS certificate checking.
  required final pulumi.Input<bool> tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'path': path,
      'response': response,
      'statusCodes': statusCodes,
      'tls': tls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      response: pulumi.decodeInput(map['response'], pulumi.decodeString),
      statusCodes: pulumi.decodeInput(
        map['statusCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      tls: pulumi.decodeInput(map['tls'], pulumi.decodeBool),
    );
  }
}
