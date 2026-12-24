// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Relationship between Entities.
class const GoogleCloudDocumentaiV1DocumentEntityRelation({
  /// Object entity id.
  final pulumi.Input<String?>? objectId,

  /// Relationship description.
  final pulumi.Input<String?>? relation,

  /// Subject entity id.
  final pulumi.Input<String?>? subjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectId': ?objectId,
      'relation': ?relation,
      'subjectId': ?subjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      relation: pulumi.decodeOptionalInput(
        map['relation'],
        pulumi.decodeString,
      ),
      subjectId: pulumi.decodeOptionalInput(
        map['subjectId'],
        pulumi.decodeString,
      ),
    );
  }
}
