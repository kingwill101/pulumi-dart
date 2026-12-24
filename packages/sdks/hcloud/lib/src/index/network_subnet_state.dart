// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkSubnet resources.
class const NetworkSubnetState({
  final pulumi.Input<String?>? gateway,

  /// Range to allocate IPs from. Must be a subnet of the ipRange of the Network and must not overlap with any other subnets or with any destinations in routes.
  final pulumi.Input<String?>? ipRange,

  /// ID of the Network the subnet should be added to.
  final pulumi.Input<int?>? networkId,

  /// Name of network zone.
  final pulumi.Input<String?>? networkZone,

  /// Type of subnet. `server`, `cloud` or `vswitch`
  final pulumi.Input<String?>? type,

  /// ID of the vswitch, Required if type is `vswitch`
  final pulumi.Input<int?>? vswitchId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gateway': ?gateway,
      'ipRange': ?ipRange,
      'networkId': ?networkId,
      'networkZone': ?networkZone,
      'type': ?type,
      'vswitchId': ?vswitchId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
      ipRange: pulumi.decodeOptionalInput(map['ipRange'], pulumi.decodeString),
      networkId: pulumi.decodeOptionalInput(map['networkId'], pulumi.decodeInt),
      networkZone: pulumi.decodeOptionalInput(
        map['networkZone'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vswitchId: pulumi.decodeOptionalInput(map['vswitchId'], pulumi.decodeInt),
    );
  }
}
