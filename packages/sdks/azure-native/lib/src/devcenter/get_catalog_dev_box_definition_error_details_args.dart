// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_catalog_dev_box_definition_error_details_args_doc}
/// Arguments for getCatalogDevBoxDefinitionErrorDetails.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_catalog_dev_box_definition_error_details_args_doc}
class const GetCatalogDevBoxDefinitionErrorDetailsArgs({
  /// The name of the Catalog.
  required final pulumi.Input<String> catalogName,

  /// The name of the Dev Box definition.
  required final pulumi.Input<String> devBoxDefinitionName,

  /// The name of the devcenter.
  required final pulumi.Input<String> devCenterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogName': catalogName,
      'devBoxDefinitionName': devBoxDefinitionName,
      'devCenterName': devCenterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogName: pulumi.decodeInput(map['catalogName'], pulumi.decodeString),
      devBoxDefinitionName: pulumi.decodeInput(
        map['devBoxDefinitionName'],
        pulumi.decodeString,
      ),
      devCenterName: pulumi.decodeInput(
        map['devCenterName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
