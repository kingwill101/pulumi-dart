// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_nic_type.dart';

/// The definition of a network interface resource attached to a VM.
class const NetworkInterface({
  /// Optional. The name of the VPC that this VM instance is in. Format: `projects/{project_id}/global/networks/{network_id}`
  final pulumi.Input<String?>? network,

  /// Optional. The type of vNIC to be used on this interface. This may be gVNIC or VirtioNet.
  final pulumi.Input<NetworkInterfaceNicType?>? nicType,

  /// Optional. The name of the subnet that this VM instance is in. Format: `projects/{project_id}/regions/{region}/subnetworks/{subnetwork_id}`
  final pulumi.Input<String?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'network': ?network,
      'nicType':
          ?pulumi.Input.mapOptionalInputValue<NetworkInterfaceNicType, String>(
            nicType,
            (value) => value.wireValue,
          ),
      'subnet': ?subnet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      nicType: pulumi.decodeEnumOptionalInput(
        map['nicType'],
        NetworkInterfaceNicType.fromValue,
      ),
      subnet: pulumi.decodeOptionalInput(map['subnet'], pulumi.decodeString),
    );
  }
}
