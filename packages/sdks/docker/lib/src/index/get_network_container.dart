// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkContainer({
  /// The container id.
  required final pulumi.Input<String> containerId,

  /// The endpoint id.
  required final pulumi.Input<String> endpointId,

  /// The IPv4 address.
  required final pulumi.Input<String> ipv4Address,

  /// The IPv6 address.
  required final pulumi.Input<String> ipv6Address,

  /// The MAC address.
  required final pulumi.Input<String> macAddress,

  /// The container name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerId': containerId,
      'endpointId': endpointId,
      'ipv4Address': ipv4Address,
      'ipv6Address': ipv6Address,
      'macAddress': macAddress,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerId: pulumi.decodeInput(map['containerId'], pulumi.decodeString),
      endpointId: pulumi.decodeInput(map['endpointId'], pulumi.decodeString),
      ipv4Address: pulumi.decodeInput(map['ipv4Address'], pulumi.decodeString),
      ipv6Address: pulumi.decodeInput(map['ipv6Address'], pulumi.decodeString),
      macAddress: pulumi.decodeInput(map['macAddress'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
