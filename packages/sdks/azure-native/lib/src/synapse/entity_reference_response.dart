// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The entity reference.
class const EntityReferenceResponse({
  /// The name of this referenced entity.
  final pulumi.Input<String?>? referenceName,

  /// The type of this referenced entity.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'referenceName': ?referenceName, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceName: pulumi.decodeOptionalInput(
        map['referenceName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
