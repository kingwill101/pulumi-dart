// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_host_ip_response.dart';

/// Represents a collection of IP addresses to assign to nodes.
class const VmwareIpBlockResponse({
  /// The network gateway used by the VMware user cluster.
  required final pulumi.Input<String> gateway,

  /// The node's network configurations used by the VMware user cluster.
  required final pulumi.Input<List<VmwareHostIpResponse>> ips,

  /// The netmask used by the VMware user cluster.
  required final pulumi.Input<String> netmask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gateway': gateway,
      'ips':
          pulumi.Input.mapInputValue<
            List<VmwareHostIpResponse>,
            List<Map<String, dynamic>>
          >(
            ips,
            (value) =>
                pulumi.Input.encodeList<
                  VmwareHostIpResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'netmask': netmask,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gateway: pulumi.decodeInput(map['gateway'], pulumi.decodeString),
      ips: pulumi.decodeInput(
        map['ips'],
        (value) => pulumi.decodeObjectList(value, VmwareHostIpResponse.fromMap),
      ),
      netmask: pulumi.decodeInput(map['netmask'], pulumi.decodeString),
    );
  }
}
