// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Relationship properties
class const RelationshipProperties({
  /// Resource name of the child entity
  required final pulumi.Input<String> childEntityName,

  /// Display name
  final pulumi.Input<String?>? displayName,

  /// Resource name of the parent entity
  required final pulumi.Input<String> parentEntityName,

  /// Optional set of labels (key-value pairs)
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childEntityName': childEntityName,
      'displayName': ?displayName,
      'parentEntityName': parentEntityName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      childEntityName: pulumi.decodeInput(
        map['childEntityName'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      parentEntityName: pulumi.decodeInput(
        map['parentEntityName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
