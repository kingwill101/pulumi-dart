// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification for using a Virtual Network.
class const VirtualNetworkProfile({
  /// Resource id of the Virtual Network.
  required final pulumi.Input<String> id,

  /// Subnet within the Virtual Network.
  final pulumi.Input<String?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'subnet': ?subnet};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      subnet: pulumi.decodeOptionalInput(map['subnet'], pulumi.decodeString),
    );
  }
}
