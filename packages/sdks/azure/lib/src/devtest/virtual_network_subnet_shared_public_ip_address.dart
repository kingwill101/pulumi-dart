// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_subnet_shared_public_ip_address_allowed_port.dart';

class const VirtualNetworkSubnetSharedPublicIpAddress({
  /// A list of `allowedPorts` blocks as defined below.
  final pulumi.Input<
    List<VirtualNetworkSubnetSharedPublicIpAddressAllowedPort>?
  >?
  allowedPorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkSubnetSharedPublicIpAddressAllowedPort>,
            List<Map<String, dynamic>>
          >(
            allowedPorts,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkSubnetSharedPublicIpAddressAllowedPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedPorts: pulumi.decodeOptionalInput(
        map['allowedPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkSubnetSharedPublicIpAddressAllowedPort.fromMap,
        ),
      ),
    );
  }
}
