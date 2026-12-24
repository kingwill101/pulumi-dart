// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_deviceregistry_get_asset_endpoint_profile_args_doc}
/// Arguments for getAssetEndpointProfile.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_get_asset_endpoint_profile_args_doc}
class const GetAssetEndpointProfileArgs({
  /// Asset Endpoint Profile name parameter.
  required final pulumi.Input<String> assetEndpointProfileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetEndpointProfileName': assetEndpointProfileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetEndpointProfileName: pulumi.decodeInput(
        map['assetEndpointProfileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
