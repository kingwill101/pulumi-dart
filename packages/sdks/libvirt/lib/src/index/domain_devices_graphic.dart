// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_graphic_audio.dart';
import 'domain_devices_graphic_dbus.dart';
import 'domain_devices_graphic_desktop.dart';
import 'domain_devices_graphic_egl_headless.dart';
import 'domain_devices_graphic_rdp.dart';
import 'domain_devices_graphic_sdl.dart';
import 'domain_devices_graphic_spice.dart';
import 'domain_devices_graphic_vnc.dart';

class const DomainDevicesGraphic({
  /// Configures the audio settings for the graphics device in the guest.
  final pulumi.Input<DomainDevicesGraphicAudio?>? audio,

  /// Specifies the D-Bus settings for inter-process communication for the graphics display.
  final pulumi.Input<DomainDevicesGraphicDbus?>? dbus,

  /// Configures the desktop environment settings for the graphics display.
  final pulumi.Input<DomainDevicesGraphicDesktop?>? desktop,

  /// Configures headless EGL graphics settings for the domain.
  final pulumi.Input<DomainDevicesGraphicEglHeadless?>? eglHeadless,

  /// Configures the RDP settings for remote desktop access to the graphics device.
  final pulumi.Input<DomainDevicesGraphicRdp?>? rdp,

  /// Configures the SDL display settings for graphics output.
  final pulumi.Input<DomainDevicesGraphicSdl?>? sdl,

  /// Configures the SPICE settings for graphical interaction with the guest.
  final pulumi.Input<DomainDevicesGraphicSpice?>? spice,

  /// Configures the VNC graphical interface settings for the virtual machine.
  final pulumi.Input<DomainDevicesGraphicVnc?>? vnc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audio':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicAudio,
            Map<String, dynamic>
          >(audio, (value) => value.toMap()),
      'dbus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicDbus,
            Map<String, dynamic>
          >(dbus, (value) => value.toMap()),
      'desktop':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicDesktop,
            Map<String, dynamic>
          >(desktop, (value) => value.toMap()),
      'eglHeadless':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicEglHeadless,
            Map<String, dynamic>
          >(eglHeadless, (value) => value.toMap()),
      'rdp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicRdp,
            Map<String, dynamic>
          >(rdp, (value) => value.toMap()),
      'sdl':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicSdl,
            Map<String, dynamic>
          >(sdl, (value) => value.toMap()),
      'spice':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicSpice,
            Map<String, dynamic>
          >(spice, (value) => value.toMap()),
      'vnc':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicVnc,
            Map<String, dynamic>
          >(vnc, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audio: pulumi.decodeOptionalObjectInput(
        map['audio'],
        DomainDevicesGraphicAudio.fromMap,
      ),
      dbus: pulumi.decodeOptionalObjectInput(
        map['dbus'],
        DomainDevicesGraphicDbus.fromMap,
      ),
      desktop: pulumi.decodeOptionalObjectInput(
        map['desktop'],
        DomainDevicesGraphicDesktop.fromMap,
      ),
      eglHeadless: pulumi.decodeOptionalObjectInput(
        map['eglHeadless'],
        DomainDevicesGraphicEglHeadless.fromMap,
      ),
      rdp: pulumi.decodeOptionalObjectInput(
        map['rdp'],
        DomainDevicesGraphicRdp.fromMap,
      ),
      sdl: pulumi.decodeOptionalObjectInput(
        map['sdl'],
        DomainDevicesGraphicSdl.fromMap,
      ),
      spice: pulumi.decodeOptionalObjectInput(
        map['spice'],
        DomainDevicesGraphicSpice.fromMap,
      ),
      vnc: pulumi.decodeOptionalObjectInput(
        map['vnc'],
        DomainDevicesGraphicVnc.fromMap,
      ),
    );
  }
}
