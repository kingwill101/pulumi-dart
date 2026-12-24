// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_source_udp_local.dart';

class const DomainDevicesInterfaceSourceUdp({
  /// Defines the UDP address for the network interface, specifying where UDP packets are sent or received.
  final pulumi.Input<String?>? address,

  /// Controls local UDP settings for the network interface, managing configurations for local UDP traffic.
  final pulumi.Input<DomainDevicesInterfaceSourceUdpLocal?>? local,

  /// Defines the UDP port number for the network interface, determining the endpoint for UDP communications.
  final pulumi.Input<double?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'local':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceUdpLocal,
            Map<String, dynamic>
          >(local, (value) => value.toMap()),
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      local: pulumi.decodeOptionalObjectInput(
        map['local'],
        DomainDevicesInterfaceSourceUdpLocal.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
    );
  }
}
