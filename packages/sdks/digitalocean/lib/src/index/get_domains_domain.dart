// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainsDomain({
  /// (Required) The name of the domain.
  required final pulumi.Input<String> name,

  /// The TTL of the domain.
  required final pulumi.Input<int> ttl,

  /// The uniform resource name of the domain
  required final pulumi.Input<String> urn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'ttl': ttl, 'urn': urn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
      urn: pulumi.decodeInput(map['urn'], pulumi.decodeString),
    );
  }
}
