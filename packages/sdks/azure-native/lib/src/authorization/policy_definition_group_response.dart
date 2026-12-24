// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The policy definition group.
class const PolicyDefinitionGroupResponse({
  /// A resource ID of a resource that contains additional metadata about the group.
  final pulumi.Input<String?>? additionalMetadataId,

  /// The group's category.
  final pulumi.Input<String?>? category,

  /// The group's description.
  final pulumi.Input<String?>? description,

  /// The group's display name.
  final pulumi.Input<String?>? displayName,

  /// The name of the group.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalMetadataId': ?additionalMetadataId,
      'category': ?category,
      'description': ?description,
      'displayName': ?displayName,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalMetadataId: pulumi.decodeOptionalInput(
        map['additionalMetadataId'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
