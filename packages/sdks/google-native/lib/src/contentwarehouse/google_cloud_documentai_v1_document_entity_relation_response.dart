// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Relationship between Entities.
class const GoogleCloudDocumentaiV1DocumentEntityRelationResponse({
  /// Object entity id.
  required final pulumi.Input<String> objectId,

  /// Relationship description.
  required final pulumi.Input<String> relation,

  /// Subject entity id.
  required final pulumi.Input<String> subjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectId': objectId,
      'relation': relation,
      'subjectId': subjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      relation: pulumi.decodeInput(map['relation'], pulumi.decodeString),
      subjectId: pulumi.decodeInput(map['subjectId'], pulumi.decodeString),
    );
  }
}
