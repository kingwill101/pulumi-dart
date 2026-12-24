// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_graphic_vnc_listener_address.dart';
import 'domain_devices_graphic_vnc_listener_network.dart';
import 'domain_devices_graphic_vnc_listener_socket.dart';

class const DomainDevicesGraphicVncListener({
  /// Specifies the address settings for the Spice listener.
  final pulumi.Input<DomainDevicesGraphicVncListenerAddress?>? address,

  /// Defines network listener settings for the Spice channel, focusing on network-based connections.
  final pulumi.Input<DomainDevicesGraphicVncListenerNetwork?>? network,

  /// Configures socket listener settings for the Spice channel, enabling socket-based connections.
  final pulumi.Input<DomainDevicesGraphicVncListenerSocket?>? socket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicVncListenerAddress,
            Map<String, dynamic>
          >(address, (value) => value.toMap()),
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicVncListenerNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'socket':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicVncListenerSocket,
            Map<String, dynamic>
          >(socket, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalObjectInput(
        map['address'],
        DomainDevicesGraphicVncListenerAddress.fromMap,
      ),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        DomainDevicesGraphicVncListenerNetwork.fromMap,
      ),
      socket: pulumi.decodeOptionalObjectInput(
        map['socket'],
        DomainDevicesGraphicVncListenerSocket.fromMap,
      ),
    );
  }
}
