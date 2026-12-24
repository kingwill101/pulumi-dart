// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayBackendAddressPool({
  /// A list of FQDNs which are part of the Backend Address Pool.
  required final pulumi.Input<List<String>> fqdns,

  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// A list of IP Addresses which are part of the Backend Address Pool.
  required final pulumi.Input<List<String>> ipAddresses,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdns': fqdns,
      'id': id,
      'ipAddresses': ipAddresses,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdns: pulumi.decodeInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ipAddresses: pulumi.decodeInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
