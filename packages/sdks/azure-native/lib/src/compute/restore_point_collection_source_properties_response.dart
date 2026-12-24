// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the source resource that this restore point collection is created from.
class const RestorePointCollectionSourcePropertiesResponse({
  /// Resource Id of the source resource used to create this restore point collection
  final pulumi.Input<String?>? id,

  /// Location of the source resource used to create this restore point collection.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'location': location};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
