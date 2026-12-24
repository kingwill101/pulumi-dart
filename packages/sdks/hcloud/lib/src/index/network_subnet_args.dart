// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_network_subnet_network_subnet_args_doc}
/// The set of arguments for NetworkSubnet.
/// {@endtemplate}
/// {@macro pulumi_index_network_subnet_network_subnet_args_doc}
class const NetworkSubnetArgs({
  /// Range to allocate IPs from. Must be a subnet of the ipRange of the Network and must not overlap with any other subnets or with any destinations in routes.
  required final pulumi.Input<String> ipRange,

  /// ID of the Network the subnet should be added to.
  required final pulumi.Input<int> networkId,

  /// Name of network zone.
  required final pulumi.Input<String> networkZone,

  /// Type of subnet. `server`, `cloud` or `vswitch`
  required final pulumi.Input<String> type,

  /// ID of the vswitch, Required if type is `vswitch`
  final pulumi.Input<int?>? vswitchId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipRange': ipRange,
      'networkId': networkId,
      'networkZone': networkZone,
      'type': type,
      'vswitchId': ?vswitchId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipRange: pulumi.decodeInput(map['ipRange'], pulumi.decodeString),
      networkId: pulumi.decodeInput(map['networkId'], pulumi.decodeInt),
      networkZone: pulumi.decodeInput(map['networkZone'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vswitchId: pulumi.decodeOptionalInput(map['vswitchId'], pulumi.decodeInt),
    );
  }
}
