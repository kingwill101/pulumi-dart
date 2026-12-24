// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_source_mcast_local.dart';

class const DomainDevicesInterfaceSourceMcast({
  /// Sets the multicast address for the network interface, defining the destination address for multicast packets.
  final pulumi.Input<String?>? address,

  /// Controls local UDP settings for the network interface, managing configurations for local UDP traffic.
  final pulumi.Input<DomainDevicesInterfaceSourceMcastLocal?>? local,

  /// Sets the multicast port number for the network interface, determining where multicast packets are sent and received.
  final pulumi.Input<double?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'local':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceMcastLocal,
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
        DomainDevicesInterfaceSourceMcastLocal.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
    );
  }
}
