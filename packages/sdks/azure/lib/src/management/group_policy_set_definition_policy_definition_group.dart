// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupPolicySetDefinitionPolicyDefinitionGroup({
  /// The ID of a resource that contains additional metadata for this Policy Definition Group.
  final pulumi.Input<String?>? additionalMetadataResourceId,

  /// The category of this Policy Definition Group.
  final pulumi.Input<String?>? category,

  /// The description of this Policy Definition Group.
  final pulumi.Input<String?>? description,

  /// The display name of this Policy Definition Group.
  final pulumi.Input<String?>? displayName,

  /// The name which should be used for this Policy Definition Group.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalMetadataResourceId': ?additionalMetadataResourceId,
      'category': ?category,
      'description': ?description,
      'displayName': ?displayName,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalMetadataResourceId: pulumi.decodeOptionalInput(
        map['additionalMetadataResourceId'],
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
