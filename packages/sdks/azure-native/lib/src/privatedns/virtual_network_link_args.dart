// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// {@template pulumi_privatedns_virtual_network_link_args_doc}
/// The set of arguments for VirtualNetworkLink.
/// {@endtemplate}
/// {@macro pulumi_privatedns_virtual_network_link_args_doc}
class const VirtualNetworkLinkArgs({
  /// The Azure Region where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the Private DNS zone (without a terminating dot).
  required final pulumi.Input<String> privateZoneName,

  /// Is auto-registration of virtual machine records in the virtual network in the Private DNS zone enabled?
  final pulumi.Input<bool?>? registrationEnabled,

  /// The resolution policy on the virtual network link. Only applicable for virtual network links to privatelink zones, and for A,AAAA,CNAME queries. When set to 'NxDomainRedirect', Azure DNS resolver falls back to public resolution if private dns query resolution results in non-existent domain response.
  final pulumi.Input<dynamic>? resolutionPolicy,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The reference of the virtual network.
  final pulumi.Input<SubResource?>? virtualNetwork,

  /// The name of the virtual network link.
  final pulumi.Input<String?>? virtualNetworkLinkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'privateZoneName': privateZoneName,
      'registrationEnabled': ?registrationEnabled,
      'resolutionPolicy': ?resolutionPolicy,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'virtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(virtualNetwork, (value) => value.toMap()),
      'virtualNetworkLinkName': ?virtualNetworkLinkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      privateZoneName: pulumi.decodeInput(
        map['privateZoneName'],
        pulumi.decodeString,
      ),
      registrationEnabled: pulumi.decodeOptionalInput(
        map['registrationEnabled'],
        pulumi.decodeBool,
      ),
      resolutionPolicy: pulumi.decodeOptionalInput(
        map['resolutionPolicy'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetwork: pulumi.decodeOptionalObjectInput(
        map['virtualNetwork'],
        SubResource.fromMap,
      ),
      virtualNetworkLinkName: pulumi.decodeOptionalInput(
        map['virtualNetworkLinkName'],
        pulumi.decodeString,
      ),
    );
  }
}
