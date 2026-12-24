// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceDnsConfigDnsRecord({
  /// Amount of time, in seconds, that you want DNS resolvers to cache the settings for this resource record set.
  required final pulumi.Input<int> ttl,

  /// The type of health check that you want to create, which indicates how Route 53 determines whether an endpoint is healthy. Valid Values: HTTP, HTTPS, TCP
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ttl': ttl, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
