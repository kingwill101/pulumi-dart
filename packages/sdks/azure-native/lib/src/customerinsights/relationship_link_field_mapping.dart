// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_types.dart';

/// The fields mapping for Relationships.
class const RelationshipLinkFieldMapping({
  /// The field name on the Interaction Type.
  required final pulumi.Input<String> interactionFieldName,

  /// Link type.
  final pulumi.Input<LinkTypes?>? linkType,

  /// The field name on the Relationship metadata.
  required final pulumi.Input<String> relationshipFieldName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interactionFieldName': interactionFieldName,
      'linkType': ?pulumi.Input.mapOptionalInputValue<LinkTypes, String>(
        linkType,
        (value) => value.wireValue,
      ),
      'relationshipFieldName': relationshipFieldName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interactionFieldName: pulumi.decodeInput(
        map['interactionFieldName'],
        pulumi.decodeString,
      ),
      linkType: pulumi.decodeEnumOptionalInput(
        map['linkType'],
        LinkTypes.fromValue,
      ),
      relationshipFieldName: pulumi.decodeInput(
        map['relationshipFieldName'],
        pulumi.decodeString,
      ),
    );
  }
}
