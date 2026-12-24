// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_cloud_services_network_args_doc}
/// Arguments for getCloudServicesNetwork.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_cloud_services_network_args_doc}
class const GetCloudServicesNetworkArgs({
  /// The name of the cloud services network.
  required final pulumi.Input<String> cloudServicesNetworkName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudServicesNetworkName': cloudServicesNetworkName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudServicesNetworkName: pulumi.decodeInput(
        map['cloudServicesNetworkName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
