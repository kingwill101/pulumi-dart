// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_customerinsights_get_image_upload_url_for_entity_type_args_doc}
/// Arguments for getImageUploadUrlForEntityType.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_get_image_upload_url_for_entity_type_args_doc}
class const GetImageUploadUrlForEntityTypeArgs({
  /// Type of entity. Can be Profile or Interaction.
  final pulumi.Input<String?>? entityType,

  /// Name of the entity type.
  final pulumi.Input<String?>? entityTypeName,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// Relative path of the image.
  final pulumi.Input<String?>? relativePath,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityType': ?entityType,
      'entityTypeName': ?entityTypeName,
      'hubName': hubName,
      'relativePath': ?relativePath,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityType: pulumi.decodeOptionalInput(
        map['entityType'],
        pulumi.decodeString,
      ),
      entityTypeName: pulumi.decodeOptionalInput(
        map['entityTypeName'],
        pulumi.decodeString,
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      relativePath: pulumi.decodeOptionalInput(
        map['relativePath'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
