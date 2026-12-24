// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LibraryEntityType({
  /// JSON metadata for the entity type.
  required final pulumi.Input<String> entityMetadata,

  /// Entity type, such as `VOCABULARY`.
  required final pulumi.Input<String> entityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityMetadata': entityMetadata,
      'entityType': entityType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityMetadata: pulumi.decodeInput(
        map['entityMetadata'],
        pulumi.decodeString,
      ),
      entityType: pulumi.decodeInput(map['entityType'], pulumi.decodeString),
    );
  }
}
