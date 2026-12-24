// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details about the origin of the entity - the source that added it to the issue
class const OriginResponse({
  /// The ID of the origin - for example, in case of 'Manual', the object ID of the identity, and in case of 'Automatic', the name of the automatic system
  required final pulumi.Input<String> addedBy,

  /// The source of the origin - Manual or Automatic
  required final pulumi.Input<String> addedByType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addedBy': addedBy, 'addedByType': addedByType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addedBy: pulumi.decodeInput(map['addedBy'], pulumi.decodeString),
      addedByType: pulumi.decodeInput(map['addedByType'], pulumi.decodeString),
    );
  }
}
