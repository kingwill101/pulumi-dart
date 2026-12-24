// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_dev_center_catalog_image_definition_build_details_args_doc}
/// Arguments for getDevCenterCatalogImageDefinitionBuildDetails.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_dev_center_catalog_image_definition_build_details_args_doc}
class const GetDevCenterCatalogImageDefinitionBuildDetailsArgs({
  /// The ID of the Image Definition Build.
  required final pulumi.Input<String> buildName,

  /// The name of the Catalog.
  required final pulumi.Input<String> catalogName,

  /// The name of the devcenter.
  required final pulumi.Input<String> devCenterName,

  /// The name of the Image Definition.
  required final pulumi.Input<String> imageDefinitionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildName': buildName,
      'catalogName': catalogName,
      'devCenterName': devCenterName,
      'imageDefinitionName': imageDefinitionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildName: pulumi.decodeInput(map['buildName'], pulumi.decodeString),
      catalogName: pulumi.decodeInput(map['catalogName'], pulumi.decodeString),
      devCenterName: pulumi.decodeInput(
        map['devCenterName'],
        pulumi.decodeString,
      ),
      imageDefinitionName: pulumi.decodeInput(
        map['imageDefinitionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
