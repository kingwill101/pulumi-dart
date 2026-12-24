// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_get_virtual_network_link_args_doc}
/// Arguments for getVirtualNetworkLink.
/// {@endtemplate}
/// {@macro pulumi_privatedns_get_virtual_network_link_args_doc}
class const GetVirtualNetworkLinkArgs({
  /// The name of the Private DNS zone (without a terminating dot).
  required final pulumi.Input<String> privateZoneName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual network link.
  required final pulumi.Input<String> virtualNetworkLinkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateZoneName': privateZoneName,
      'resourceGroupName': resourceGroupName,
      'virtualNetworkLinkName': virtualNetworkLinkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateZoneName: pulumi.decodeInput(
        map['privateZoneName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualNetworkLinkName: pulumi.decodeInput(
        map['virtualNetworkLinkName'],
        pulumi.decodeString,
      ),
    );
  }
}
