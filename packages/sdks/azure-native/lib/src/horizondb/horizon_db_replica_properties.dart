// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a HorizonDB replica.
class const HorizonDbReplicaProperties({
  /// The availability zone of the replica.
  final pulumi.Input<String?>? availabilityZone,

  /// Role of the replica.
  final pulumi.Input<dynamic>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'role': ?role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], (value) => value),
    );
  }
}
