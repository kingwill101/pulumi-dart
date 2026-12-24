// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_catalog_sync_error_details_args_doc}
/// Arguments for getCatalogSyncErrorDetails.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_catalog_sync_error_details_args_doc}
class const GetCatalogSyncErrorDetailsArgs({
  /// The name of the Catalog.
  required final pulumi.Input<String> catalogName,

  /// The name of the devcenter.
  required final pulumi.Input<String> devCenterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogName': catalogName,
      'devCenterName': devCenterName,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
