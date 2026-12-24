// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_private_dns_zone_group_args_doc}
/// Arguments for getPrivateDnsZoneGroup.
/// {@endtemplate}
/// {@macro pulumi_network_get_private_dns_zone_group_args_doc}
class const GetPrivateDnsZoneGroupArgs({
  /// The name of the private dns zone group.
  required final pulumi.Input<String> privateDnsZoneGroupName,

  /// The name of the private endpoint.
  required final pulumi.Input<String> privateEndpointName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateDnsZoneGroupName': privateDnsZoneGroupName,
      'privateEndpointName': privateEndpointName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateDnsZoneGroupName: pulumi.decodeInput(
        map['privateDnsZoneGroupName'],
        pulumi.decodeString,
      ),
      privateEndpointName: pulumi.decodeInput(
        map['privateEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
