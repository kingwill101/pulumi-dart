// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_graphic_spice_channel.dart';
import 'domain_devices_graphic_spice_clip_board.dart';
import 'domain_devices_graphic_spice_file_transfer.dart';
import 'domain_devices_graphic_spice_gl.dart';
import 'domain_devices_graphic_spice_image.dart';
import 'domain_devices_graphic_spice_jpeg.dart';
import 'domain_devices_graphic_spice_listener.dart';
import 'domain_devices_graphic_spice_mouse.dart';
import 'domain_devices_graphic_spice_playback.dart';
import 'domain_devices_graphic_spice_streaming.dart';
import 'domain_devices_graphic_spice_zlib.dart';

class const DomainDevicesGraphicSpice({
  /// Enables automatic port assignment for SPICE connections.
  final pulumi.Input<bool?>? autoPort,

  /// Configures the SPICE channels used for the graphics connection.
  final pulumi.Input<List<DomainDevicesGraphicSpiceChannel>?>? channels,

  /// Enables or disables clipboard sharing between the guest and host through the Spice protocol.
  final pulumi.Input<DomainDevicesGraphicSpiceClipBoard?>? clipBoard,

  /// Indicates whether the Spice graphical interface is currently connected to the client.
  final pulumi.Input<String?>? connected,

  /// Sets the default graphical mode for the Spice display, defining initial display settings.
  final pulumi.Input<String?>? defaultMode,

  /// Configures file transfer capabilities over the Spice connection.
  final pulumi.Input<DomainDevicesGraphicSpiceFileTransfer?>? fileTransfer,

  /// Configures settings for OpenGL rendering within the Spice graphical interface.
  final pulumi.Input<DomainDevicesGraphicSpiceGl?>? gl,

  /// Configures graphical image settings for the Spice connection.
  final pulumi.Input<DomainDevicesGraphicSpiceImage?>? image,

  /// Configures JPEG image settings for the Spice graphical output.
  final pulumi.Input<DomainDevicesGraphicSpiceJpeg?>? jpeg,

  /// Specifies the keymap used for the keyboard input in the Spice session.
  final pulumi.Input<String?>? keymap,

  /// Configures the listening criteria for the Spice server, determining how it accepts connections.
  final pulumi.Input<String?>? listen,

  /// Defines listeners for the Spice channel, which are used for handling incoming connections.
  final pulumi.Input<List<DomainDevicesGraphicSpiceListener>?>? listeners,

  /// Configures mouse settings for the Spice graphical interface, managing input behavior.
  final pulumi.Input<DomainDevicesGraphicSpiceMouse?>? mouse,

  /// Specifies a password required for authentication when connecting to the Spice server.
  final pulumi.Input<String?>? passwd,

  /// Defines the expiration time for the Spice password, indicating when it becomes invalid.
  final pulumi.Input<String?>? passwdValidTo,

  /// Configures playback settings for multimedia content within the Spice graphical session.
  final pulumi.Input<DomainDevicesGraphicSpicePlayback?>? playback,

  /// Specifies the port number used by the Spice server for connections.
  final pulumi.Input<double?>? port,

  /// Configures streaming options for live content delivery through the Spice connection.
  final pulumi.Input<DomainDevicesGraphicSpiceStreaming?>? streaming,

  /// Specifies the port number for TLS connections in the Spice protocol to enhance security.
  final pulumi.Input<double?>? tlsPort,

  /// Configures settings for zlib compression within the Spice graphical environment.
  final pulumi.Input<DomainDevicesGraphicSpiceZlib?>? zlib,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoPort': ?autoPort,
      'channels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesGraphicSpiceChannel>,
            List<Map<String, dynamic>>
          >(
            channels,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesGraphicSpiceChannel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicSpiceClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'connected': ?connected,
      'defaultMode': ?defaultMode,
      'fileTransfer':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicSpiceFileTransfer,
            Map<String, dynamic>
          >(fileTransfer, (value) => value.toMap()),
      'gl':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicSpiceGl,
            Map<String, dynamic>
          >(gl, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicSpiceImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'jpeg':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicSpiceJpeg,
            Map<String, dynamic>
          >(jpeg, (value) => value.toMap()),
      'keymap': ?keymap,
      'listen': ?listen,
      'listeners':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesGraphicSpiceListener>,
            List<Map<String, dynamic>>
          >(
            listeners,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesGraphicSpiceListener,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicSpiceMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
      'passwd': ?passwd,
      'passwdValidTo': ?passwdValidTo,
      'playback':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicSpicePlayback,
            Map<String, dynamic>
          >(playback, (value) => value.toMap()),
      'port': ?port,
      'streaming':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicSpiceStreaming,
            Map<String, dynamic>
          >(streaming, (value) => value.toMap()),
      'tlsPort': ?tlsPort,
      'zlib':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicSpiceZlib,
            Map<String, dynamic>
          >(zlib, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoPort: pulumi.decodeOptionalInput(map['autoPort'], pulumi.decodeBool),
      channels: pulumi.decodeOptionalInput(
        map['channels'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesGraphicSpiceChannel.fromMap,
        ),
      ),
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesGraphicSpiceClipBoard.fromMap,
      ),
      connected: pulumi.decodeOptionalInput(
        map['connected'],
        pulumi.decodeString,
      ),
      defaultMode: pulumi.decodeOptionalInput(
        map['defaultMode'],
        pulumi.decodeString,
      ),
      fileTransfer: pulumi.decodeOptionalObjectInput(
        map['fileTransfer'],
        DomainDevicesGraphicSpiceFileTransfer.fromMap,
      ),
      gl: pulumi.decodeOptionalObjectInput(
        map['gl'],
        DomainDevicesGraphicSpiceGl.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        DomainDevicesGraphicSpiceImage.fromMap,
      ),
      jpeg: pulumi.decodeOptionalObjectInput(
        map['jpeg'],
        DomainDevicesGraphicSpiceJpeg.fromMap,
      ),
      keymap: pulumi.decodeOptionalInput(map['keymap'], pulumi.decodeString),
      listen: pulumi.decodeOptionalInput(map['listen'], pulumi.decodeString),
      listeners: pulumi.decodeOptionalInput(
        map['listeners'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesGraphicSpiceListener.fromMap,
        ),
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesGraphicSpiceMouse.fromMap,
      ),
      passwd: pulumi.decodeOptionalInput(map['passwd'], pulumi.decodeString),
      passwdValidTo: pulumi.decodeOptionalInput(
        map['passwdValidTo'],
        pulumi.decodeString,
      ),
      playback: pulumi.decodeOptionalObjectInput(
        map['playback'],
        DomainDevicesGraphicSpicePlayback.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
      streaming: pulumi.decodeOptionalObjectInput(
        map['streaming'],
        DomainDevicesGraphicSpiceStreaming.fromMap,
      ),
      tlsPort: pulumi.decodeOptionalInput(map['tlsPort'], pulumi.decodeNumber),
      zlib: pulumi.decodeOptionalObjectInput(
        map['zlib'],
        DomainDevicesGraphicSpiceZlib.fromMap,
      ),
    );
  }
}
