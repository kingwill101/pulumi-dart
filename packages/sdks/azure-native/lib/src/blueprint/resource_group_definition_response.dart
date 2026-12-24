// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an Azure resource group in a blueprint definition.
class const ResourceGroupDefinitionResponse({
  /// Artifacts which need to be deployed before this resource group.
  final pulumi.Input<List<String>?>? dependsOn,

  /// Description of this parameter/resourceGroup.
  final pulumi.Input<String?>? description,

  /// DisplayName of this parameter/resourceGroup.
  final pulumi.Input<String?>? displayName,

  /// Location of this resourceGroup. Leave empty if the resource group location will be specified during the blueprint assignment.
  final pulumi.Input<String?>? location,

  /// Name of this resourceGroup. Leave empty if the resource group name will be specified during the blueprint assignment.
  final pulumi.Input<String?>? name,

  /// StrongType for UI to render rich experience during blueprint assignment. Supported strong types are resourceType, principalId and location.
  final pulumi.Input<String?>? strongType,

  /// Tags to be assigned to this resource group.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependsOn': ?dependsOn,
      'description': ?description,
      'displayName': ?displayName,
      'location': ?location,
      'name': ?name,
      'strongType': ?strongType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      strongType: pulumi.decodeOptionalInput(
        map['strongType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
