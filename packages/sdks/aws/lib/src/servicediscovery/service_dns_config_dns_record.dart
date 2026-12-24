// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceDnsConfigDnsRecord({
  /// The amount of time, in seconds, that you want DNS resolvers to cache the settings for this resource record set.
  required final pulumi.Input<int> ttl,

  /// The type of the resource, which indicates the value that Amazon Route 53 returns in response to DNS queries. Valid Values: A, AAAA, SRV, CNAME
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
