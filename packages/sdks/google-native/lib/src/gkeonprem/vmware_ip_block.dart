// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_host_ip.dart';

/// Represents a collection of IP addresses to assign to nodes.
class const VmwareIpBlock({
  /// The network gateway used by the VMware user cluster.
  final pulumi.Input<String?>? gateway,

  /// The node's network configurations used by the VMware user cluster.
  final pulumi.Input<List<VmwareHostIp>?>? ips,

  /// The netmask used by the VMware user cluster.
  final pulumi.Input<String?>? netmask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gateway': ?gateway,
      'ips':
          ?pulumi.Input.mapOptionalInputValue<
            List<VmwareHostIp>,
            List<Map<String, dynamic>>
          >(
            ips,
            (value) =>
                pulumi.Input.encodeList<VmwareHostIp, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'netmask': ?netmask,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
      ips: pulumi.decodeOptionalInput(
        map['ips'],
        (value) => pulumi.decodeObjectList(value, VmwareHostIp.fromMap),
      ),
      netmask: pulumi.decodeOptionalInput(map['netmask'], pulumi.decodeString),
    );
  }
}
