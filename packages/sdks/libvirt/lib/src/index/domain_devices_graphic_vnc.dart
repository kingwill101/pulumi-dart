// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_graphic_vnc_listener.dart';

class const DomainDevicesGraphicVnc({
  /// Enables automatic port selection for the VNC server, allowing flexibility for connections.
  final pulumi.Input<bool?>? autoPort,

  /// Indicates whether the VNC graphical interface is currently connected to the client.
  final pulumi.Input<String?>? connected,

  /// Specifies the keymap for the keyboard input within the VNC session.
  final pulumi.Input<String?>? keymap,

  /// Configures the listening options for the VNC server to accept connections.
  final pulumi.Input<String?>? listen,

  /// Defines listener settings for the VNC protocol, managing incoming connection handling.
  final pulumi.Input<List<DomainDevicesGraphicVncListener>?>? listeners,

  /// Configures the password required to access the VNC server of the virtual machine.
  final pulumi.Input<String?>? passwd,

  /// Sets the expiration timestamp for the VNC password, after which the password will no longer be valid.
  final pulumi.Input<String?>? passwdValidTo,

  /// Indicates the port on which the VNC server listens for incoming connections.
  final pulumi.Input<double?>? port,

  /// Controls the power management behavior for the VNC session, allowing it to manage guest power states.
  final pulumi.Input<String?>? powerControl,

  /// Sets the share policy for the VNC server, determining how multiple connections are handled.
  final pulumi.Input<String?>? sharePolicy,

  /// Configures the path of the Unix socket for VNC connections, allowing for secured access.
  final pulumi.Input<String?>? socket,
  final pulumi.Input<String?>? wait,

  /// Enables websocket connections to the VNC server, allowing for browser-based access.
  final pulumi.Input<double?>? webSocket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoPort': ?autoPort,
      'connected': ?connected,
      'keymap': ?keymap,
      'listen': ?listen,
      'listeners':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesGraphicVncListener>,
            List<Map<String, dynamic>>
          >(
            listeners,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesGraphicVncListener,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'passwd': ?passwd,
      'passwdValidTo': ?passwdValidTo,
      'port': ?port,
      'powerControl': ?powerControl,
      'sharePolicy': ?sharePolicy,
      'socket': ?socket,
      'wait': ?wait,
      'webSocket': ?webSocket,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoPort: pulumi.decodeOptionalInput(map['autoPort'], pulumi.decodeBool),
      connected: pulumi.decodeOptionalInput(
        map['connected'],
        pulumi.decodeString,
      ),
      keymap: pulumi.decodeOptionalInput(map['keymap'], pulumi.decodeString),
      listen: pulumi.decodeOptionalInput(map['listen'], pulumi.decodeString),
      listeners: pulumi.decodeOptionalInput(
        map['listeners'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesGraphicVncListener.fromMap,
        ),
      ),
      passwd: pulumi.decodeOptionalInput(map['passwd'], pulumi.decodeString),
      passwdValidTo: pulumi.decodeOptionalInput(
        map['passwdValidTo'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
      powerControl: pulumi.decodeOptionalInput(
        map['powerControl'],
        pulumi.decodeString,
      ),
      sharePolicy: pulumi.decodeOptionalInput(
        map['sharePolicy'],
        pulumi.decodeString,
      ),
      socket: pulumi.decodeOptionalInput(map['socket'], pulumi.decodeString),
      wait: pulumi.decodeOptionalInput(map['wait'], pulumi.decodeString),
      webSocket: pulumi.decodeOptionalInput(
        map['webSocket'],
        pulumi.decodeNumber,
      ),
    );
  }
}
