// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_get_site_network_service_args_doc}
/// Arguments for getSiteNetworkService.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_get_site_network_service_args_doc}
class const GetSiteNetworkServiceArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the site network service.
  required final pulumi.Input<String> siteNetworkServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'siteNetworkServiceName': siteNetworkServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteNetworkServiceName: pulumi.decodeInput(
        map['siteNetworkServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
