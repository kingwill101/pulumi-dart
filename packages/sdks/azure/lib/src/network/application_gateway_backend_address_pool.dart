// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayBackendAddressPool({
  /// A list of FQDN's which should be part of the Backend Address Pool.
  final pulumi.Input<List<String>?>? fqdns,

  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// A list of IP Addresses which should be part of the Backend Address Pool.
  final pulumi.Input<List<String>?>? ipAddresses,

  /// The name of the Backend Address Pool.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdns': ?fqdns,
      'id': ?id,
      'ipAddresses': ?ipAddresses,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdns: pulumi.decodeOptionalInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
