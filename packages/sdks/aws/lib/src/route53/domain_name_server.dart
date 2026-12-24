// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainNameServer({
  /// Glue IP addresses of a name server. The list can contain only one IPv4 and one IPv6 address.
  required final pulumi.Input<List<String>> glueIps,

  /// The fully qualified host name of the name server.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'glueIps': glueIps, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      glueIps: pulumi.decodeInput(
        map['glueIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
