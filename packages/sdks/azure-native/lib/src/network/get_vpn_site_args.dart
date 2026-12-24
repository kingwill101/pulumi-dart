// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_vpn_site_args_doc}
/// Arguments for getVpnSite.
/// {@endtemplate}
/// {@macro pulumi_network_get_vpn_site_args_doc}
class const GetVpnSiteArgs({
  /// The resource group name of the VpnSite.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VpnSite being retrieved.
  required final pulumi.Input<String> vpnSiteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'vpnSiteName': vpnSiteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vpnSiteName: pulumi.decodeInput(map['vpnSiteName'], pulumi.decodeString),
    );
  }
}
