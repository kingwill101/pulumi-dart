// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkManagerStaticMember resources.
class const NetworkManagerStaticMemberState({
  /// Specifies the name which should be used for this Network Manager Static Member. Changing this forces a new Network Manager Static Member to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Network Manager Group. Changing this forces a new Network Manager Static Member to be created.
  final pulumi.Input<String?>? networkGroupId,

  /// The region of the Network Manager Static Member.
  final pulumi.Input<String?>? region,

  /// Specifies the Resource ID of the Virtual Network or Subnet used as the Static Member. Changing this forces a new Network Manager Static Member to be created.
  ///
  /// &gt; **Note:** Subnet is supported only if the Network Manager has added `Routing` to `scopeAccesses` and the Network Group has set `Subnet` as the `memberType` value.
  final pulumi.Input<String?>? targetVirtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'networkGroupId': ?networkGroupId,
      'region': ?region,
      'targetVirtualNetworkId': ?targetVirtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkGroupId: pulumi.decodeOptionalInput(
        map['networkGroupId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetVirtualNetworkId: pulumi.decodeOptionalInput(
        map['targetVirtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
