// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_virtual_wan_virtual_wan_args_doc}
/// The set of arguments for VirtualWan.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_wan_virtual_wan_args_doc}
class const VirtualWanArgs({
  /// Boolean flag to specify whether branch to branch traffic is allowed. Defaults to `true`.
  final pulumi.Input<bool?>? allowBranchToBranchTraffic,

  /// Boolean flag to specify whether VPN encryption is disabled. Defaults to `false`.
  final pulumi.Input<bool?>? disableVpnEncryption,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Virtual WAN. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the Office365 local breakout category. Possible values include: `Optimize`, `OptimizeAndAllow`, `All`, `None`. Defaults to `None`.
  final pulumi.Input<String?>? office365LocalBreakoutCategory,

  /// The name of the resource group in which to create the Virtual WAN. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the Virtual WAN.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the Virtual WAN type. Possible Values include: `Basic` and `Standard`. Defaults to `Standard`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowBranchToBranchTraffic': ?allowBranchToBranchTraffic,
      'disableVpnEncryption': ?disableVpnEncryption,
      'location': ?location,
      'name': ?name,
      'office365LocalBreakoutCategory': ?office365LocalBreakoutCategory,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowBranchToBranchTraffic: pulumi.decodeOptionalInput(
        map['allowBranchToBranchTraffic'],
        pulumi.decodeBool,
      ),
      disableVpnEncryption: pulumi.decodeOptionalInput(
        map['disableVpnEncryption'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      office365LocalBreakoutCategory: pulumi.decodeOptionalInput(
        map['office365LocalBreakoutCategory'],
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
    );
  }
}
