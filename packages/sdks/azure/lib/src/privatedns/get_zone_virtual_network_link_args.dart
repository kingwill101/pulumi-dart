// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_get_zone_virtual_network_link_get_zone_virtual_network_link_args_doc}
/// Arguments for getZoneVirtualNetworkLink.
/// {@endtemplate}
/// {@macro pulumi_privatedns_get_zone_virtual_network_link_get_zone_virtual_network_link_args_doc}
class const GetZoneVirtualNetworkLinkArgs({
  /// The name of the Private DNS Zone Virtual Network Link.
  required final pulumi.Input<String> name,

  /// The name of the Private DNS zone (without a terminating dot).
  required final pulumi.Input<String> privateDnsZoneName,

  /// Specifies the resource group where the Private DNS Zone exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'privateDnsZoneName': privateDnsZoneName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateDnsZoneName: pulumi.decodeInput(
        map['privateDnsZoneName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
