// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_virtual_wan_args_doc}
/// The set of arguments for VirtualWan.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_wan_args_doc}
class const VirtualWanArgs({
  /// True if branch to branch traffic is allowed.
  final pulumi.Input<bool?>? allowBranchToBranchTraffic,

  /// True if Vnet to Vnet traffic is allowed.
  final pulumi.Input<bool?>? allowVnetToVnetTraffic,

  /// Vpn encryption to be disabled or not.
  final pulumi.Input<bool?>? disableVpnEncryption,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The resource group name of the VirtualWan.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The type of the VirtualWAN.
  final pulumi.Input<String?>? type,

  /// The name of the VirtualWAN being created or updated.
  final pulumi.Input<String?>? virtualWANName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowBranchToBranchTraffic': ?allowBranchToBranchTraffic,
      'allowVnetToVnetTraffic': ?allowVnetToVnetTraffic,
      'disableVpnEncryption': ?disableVpnEncryption,
      'id': ?id,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'type': ?type,
      'virtualWANName': ?virtualWANName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowBranchToBranchTraffic: pulumi.decodeOptionalInput(
        map['allowBranchToBranchTraffic'],
        pulumi.decodeBool,
      ),
      allowVnetToVnetTraffic: pulumi.decodeOptionalInput(
        map['allowVnetToVnetTraffic'],
        pulumi.decodeBool,
      ),
      disableVpnEncryption: pulumi.decodeOptionalInput(
        map['disableVpnEncryption'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      virtualWANName: pulumi.decodeOptionalInput(
        map['virtualWANName'],
        pulumi.decodeString,
      ),
    );
  }
}
