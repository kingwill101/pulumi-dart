// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SnapshotSettingsStorageLocationLocation({
  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> location,

  /// Name of the location. It should be one of the Cloud Storage buckets.
  /// Only one location can be specified. (should match location)
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
