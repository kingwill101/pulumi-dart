// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VmwareAdminClusterPrivateRegistryConfig({
  /// The registry address.
  final pulumi.Input<String?>? address,

  /// The CA certificate public key for private registry.
  final pulumi.Input<String?>? caCert,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': ?address, 'caCert': ?caCert};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      caCert: pulumi.decodeOptionalInput(map['caCert'], pulumi.decodeString),
    );
  }
}
