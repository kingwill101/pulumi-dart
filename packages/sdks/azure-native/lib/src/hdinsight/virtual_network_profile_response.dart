// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The virtual network properties.
class const VirtualNetworkProfileResponse({
  /// The ID of the virtual network.
  final pulumi.Input<String?>? id,

  /// The name of the subnet.
  final pulumi.Input<String?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'subnet': ?subnet};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      subnet: pulumi.decodeOptionalInput(map['subnet'], pulumi.decodeString),
    );
  }
}
