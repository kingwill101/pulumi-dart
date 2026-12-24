// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_dev_center_catalog_image_definition_error_details_args_doc}
/// Arguments for getDevCenterCatalogImageDefinitionErrorDetails.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_dev_center_catalog_image_definition_error_details_args_doc}
class const GetDevCenterCatalogImageDefinitionErrorDetailsArgs({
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
      'catalogName': catalogName,
      'devCenterName': devCenterName,
      'imageDefinitionName': imageDefinitionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
