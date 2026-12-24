// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPolicySetDefinitionPolicyDefinitionGroup({
  /// The ID of a resource that contains additional metadata about this policy definition group.
  required final pulumi.Input<String> additionalMetadataResourceId,

  /// The category of this policy definition group.
  required final pulumi.Input<String> category,

  /// The description of this policy definition group.
  required final pulumi.Input<String> description,

  /// Specifies the display name of the Policy Set Definition. Conflicts with `name`.
  ///
  /// **NOTE** As `displayName` is not unique errors may occur when there are multiple policy set definitions with same display name.
  required final pulumi.Input<String> displayName,

  /// Specifies the name of the Policy Set Definition. Conflicts with `displayName`.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalMetadataResourceId': additionalMetadataResourceId,
      'category': category,
      'description': description,
      'displayName': displayName,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalMetadataResourceId: pulumi.decodeInput(
        map['additionalMetadataResourceId'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
