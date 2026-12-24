// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The fields mapping for Relationships.
class const RelationshipLinkFieldMappingResponse({
  /// The field name on the Interaction Type.
  required final pulumi.Input<String> interactionFieldName,

  /// Link type.
  final pulumi.Input<String?>? linkType,

  /// The field name on the Relationship metadata.
  required final pulumi.Input<String> relationshipFieldName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interactionFieldName': interactionFieldName,
      'linkType': ?linkType,
      'relationshipFieldName': relationshipFieldName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interactionFieldName: pulumi.decodeInput(
        map['interactionFieldName'],
        pulumi.decodeString,
      ),
      linkType: pulumi.decodeOptionalInput(
        map['linkType'],
        pulumi.decodeString,
      ),
      relationshipFieldName: pulumi.decodeInput(
        map['relationshipFieldName'],
        pulumi.decodeString,
      ),
    );
  }
}
