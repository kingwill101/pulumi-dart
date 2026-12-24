// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The number of spokes of a given type that are associated with a specific hub. The type indicates what kind of resource is associated with the spoke.
class const SpokeTypeCountResponse({
  /// The total number of spokes of this type that are associated with the hub.
  required final pulumi.Input<String> count,

  /// The type of the spokes.
  required final pulumi.Input<String> spokeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'spokeType': spokeType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeString),
      spokeType: pulumi.decodeInput(map['spokeType'], pulumi.decodeString),
    );
  }
}
