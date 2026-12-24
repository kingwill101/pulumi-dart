// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_project_catalog_image_definition_build_details_args_doc}
/// Arguments for getProjectCatalogImageDefinitionBuildDetails.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_project_catalog_image_definition_build_details_args_doc}
class const GetProjectCatalogImageDefinitionBuildDetailsArgs({
  /// The ID of the Image Definition Build.
  required final pulumi.Input<String> buildName,

  /// The name of the Catalog.
  required final pulumi.Input<String> catalogName,

  /// The name of the Image Definition.
  required final pulumi.Input<String> imageDefinitionName,

  /// The name of the project.
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildName': buildName,
      'catalogName': catalogName,
      'imageDefinitionName': imageDefinitionName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildName: pulumi.decodeInput(map['buildName'], pulumi.decodeString),
      catalogName: pulumi.decodeInput(map['catalogName'], pulumi.decodeString),
      imageDefinitionName: pulumi.decodeInput(
        map['imageDefinitionName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
