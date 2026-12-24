// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Replica for this Secret.
class const ReplicaSecretmanagerV1beta1({
  /// The canonical IDs of the location to replicate data. For example: `"us-east1"`.
  final pulumi.Input<String?>? location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': ?location};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
    );
  }
}
