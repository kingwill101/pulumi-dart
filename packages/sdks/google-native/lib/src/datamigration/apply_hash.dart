// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Apply a hash function on the value.
class const ApplyHash({
  /// Optional. Generate UUID from the data's byte array
  final pulumi.Input<Map<String, dynamic>?>? uuidFromBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uuidFromBytes': ?uuidFromBytes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uuidFromBytes: pulumi.decodeOptionalInput(
        map['uuidFromBytes'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
