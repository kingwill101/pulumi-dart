// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_forward_nat_address.dart';
import 'network_forward_nat_port.dart';

class const NetworkForwardNat({
  /// Defines the addresses for NAT configuration.
  final pulumi.Input<List<NetworkForwardNatAddress>?>? addresses,

  /// Configures whether IPv6 is used for NAT in the forwarding settings.
  final pulumi.Input<String?>? ipv6,

  /// Defines the ports to be used in NAT configuration.
  final pulumi.Input<List<NetworkForwardNatPort>?>? ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkForwardNatAddress>,
            List<Map<String, dynamic>>
          >(
            addresses,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkForwardNatAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6': ?ipv6,
      'ports':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkForwardNatPort>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkForwardNatPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeOptionalInput(
        map['addresses'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkForwardNatAddress.fromMap),
      ),
      ipv6: pulumi.decodeOptionalInput(map['ipv6'], pulumi.decodeString),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkForwardNatPort.fromMap),
      ),
    );
  }
}
