// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_graphic_rdp_listener_address.dart';
import 'domain_devices_graphic_rdp_listener_network.dart';
import 'domain_devices_graphic_rdp_listener_socket.dart';

class const DomainDevicesGraphicRdpListener({
  /// Specifies the address settings for the Spice listener.
  final pulumi.Input<DomainDevicesGraphicRdpListenerAddress?>? address,

  /// Defines network listener settings for the Spice channel, focusing on network-based connections.
  final pulumi.Input<DomainDevicesGraphicRdpListenerNetwork?>? network,

  /// Configures socket listener settings for the Spice channel, enabling socket-based connections.
  final pulumi.Input<DomainDevicesGraphicRdpListenerSocket?>? socket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicRdpListenerAddress,
            Map<String, dynamic>
          >(address, (value) => value.toMap()),
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicRdpListenerNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'socket':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicRdpListenerSocket,
            Map<String, dynamic>
          >(socket, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalObjectInput(
        map['address'],
        DomainDevicesGraphicRdpListenerAddress.fromMap,
      ),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        DomainDevicesGraphicRdpListenerNetwork.fromMap,
      ),
      socket: pulumi.decodeOptionalObjectInput(
        map['socket'],
        DomainDevicesGraphicRdpListenerSocket.fromMap,
      ),
    );
  }
}
