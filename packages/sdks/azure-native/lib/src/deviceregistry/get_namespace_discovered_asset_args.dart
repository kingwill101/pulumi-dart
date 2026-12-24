// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_deviceregistry_get_namespace_discovered_asset_args_doc}
/// Arguments for getNamespaceDiscoveredAsset.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_get_namespace_discovered_asset_args_doc}
class const GetNamespaceDiscoveredAssetArgs({
  /// The name of the discovered asset.
  required final pulumi.Input<String> discoveredAssetName,

  /// The name of the namespace.
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoveredAssetName': discoveredAssetName,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoveredAssetName: pulumi.decodeInput(
        map['discoveredAssetName'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
