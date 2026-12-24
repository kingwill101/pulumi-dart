// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_appliance_site_args_doc}
/// Arguments for getVirtualApplianceSite.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_appliance_site_args_doc}
class const GetVirtualApplianceSiteArgs({
  /// The name of the Network Virtual Appliance.
  required final pulumi.Input<String> networkVirtualApplianceName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the site.
  required final pulumi.Input<String> siteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkVirtualApplianceName': networkVirtualApplianceName,
      'resourceGroupName': resourceGroupName,
      'siteName': siteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkVirtualApplianceName: pulumi.decodeInput(
        map['networkVirtualApplianceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
    );
  }
}
