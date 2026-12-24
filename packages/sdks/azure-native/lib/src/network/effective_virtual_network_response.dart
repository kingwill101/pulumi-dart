// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Effective Virtual Network
class const EffectiveVirtualNetworkResponse({
  /// Effective vnet Id.
  final pulumi.Input<String?>? id,

  /// Location of vnet.
  final pulumi.Input<String?>? location,

  /// Membership Type.
  final pulumi.Input<String?>? membershipType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'membershipType': ?membershipType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      membershipType: pulumi.decodeOptionalInput(
        map['membershipType'],
        pulumi.decodeString,
      ),
    );
  }
}
