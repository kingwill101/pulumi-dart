// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLBIPRanges.
class const GetLBIPRangesResult({
  /// The IP ranges used for health checks when **HTTP(S), SSL proxy, TCP proxy, and Internal load balancing** is used
  final List<String>? httpSslTcpInternals,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The IP ranges used for health checks when **Network load balancing** is used
  final List<String>? networks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpSslTcpInternals': ?httpSslTcpInternals,
      'id': ?id,
      'networks': ?networks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpSslTcpInternals: pulumi.decodeOptional(
        map['httpSslTcpInternals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      networks: pulumi.decodeOptional(
        map['networks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
