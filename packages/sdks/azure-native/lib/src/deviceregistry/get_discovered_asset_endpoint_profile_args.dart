// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_deviceregistry_get_discovered_asset_endpoint_profile_args_doc}
/// Arguments for getDiscoveredAssetEndpointProfile.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_get_discovered_asset_endpoint_profile_args_doc}
class const GetDiscoveredAssetEndpointProfileArgs({
  /// Discovered Asset Endpoint Profile name parameter.
  required final pulumi.Input<String> discoveredAssetEndpointProfileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoveredAssetEndpointProfileName': discoveredAssetEndpointProfileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoveredAssetEndpointProfileName: pulumi.decodeInput(
        map['discoveredAssetEndpointProfileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
