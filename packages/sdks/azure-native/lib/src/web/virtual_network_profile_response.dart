// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification for using a Virtual Network.
class const VirtualNetworkProfileResponse({
  /// Resource id of the Virtual Network.
  required final pulumi.Input<String> id,

  /// Name of the Virtual Network (read-only).
  required final pulumi.Input<String> name,

  /// Subnet within the Virtual Network.
  final pulumi.Input<String?>? subnet,

  /// Resource type of the Virtual Network (read-only).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'subnet': ?subnet,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subnet: pulumi.decodeOptionalInput(map['subnet'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
