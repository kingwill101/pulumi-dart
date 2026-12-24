// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpectrumApplicationOriginDns({
  /// The name of the DNS record associated with the origin.
  final pulumi.Input<String?>? name,

  /// The TTL of our resolution of your DNS record in seconds.
  final pulumi.Input<int?>? ttl,

  /// The type of DNS record associated with the origin. "" is used to specify a combination of A/AAAA records.
  /// Available values: "", "A", "AAAA", "SRV".
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'ttl': ?ttl, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
