// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerServiceHealthCheckHttp({
  /// Domain we try to access when performing the Health Check.
  final pulumi.Input<String?>? domain,

  /// Path we try to access when performing the Health Check.
  final pulumi.Input<String?>? path,

  /// Response we expect to be included in the Target response when a Health Check was performed.
  final pulumi.Input<String?>? response,

  /// We expect that the target answers with these status codes. If not the target is marked as `unhealthy`.
  final pulumi.Input<List<String>?>? statusCodes,

  /// Enable TLS certificate checking.
  final pulumi.Input<bool?>? tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'path': ?path,
      'response': ?response,
      'statusCodes': ?statusCodes,
      'tls': ?tls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      response: pulumi.decodeOptionalInput(
        map['response'],
        pulumi.decodeString,
      ),
      statusCodes: pulumi.decodeOptionalInput(
        map['statusCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tls: pulumi.decodeOptionalInput(map['tls'], pulumi.decodeBool),
    );
  }
}
