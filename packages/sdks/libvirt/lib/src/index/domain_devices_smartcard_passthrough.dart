// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_smartcard_passthrough_dbus.dart';
import 'domain_devices_smartcard_passthrough_dev.dart';
import 'domain_devices_smartcard_passthrough_file.dart';
import 'domain_devices_smartcard_passthrough_nmdm.dart';
import 'domain_devices_smartcard_passthrough_pipe.dart';
import 'domain_devices_smartcard_passthrough_pty.dart';
import 'domain_devices_smartcard_passthrough_qemu_vd_agent.dart';
import 'domain_devices_smartcard_passthrough_spice_port.dart';
import 'domain_devices_smartcard_passthrough_tcp.dart';
import 'domain_devices_smartcard_passthrough_udp.dart';
import 'domain_devices_smartcard_passthrough_unix.dart';

class const DomainDevicesSmartcardPassthrough({
  /// Configures the DBus source for the EGD backend.
  final pulumi.Input<DomainDevicesSmartcardPassthroughDbus?>? dbus,

  /// Defines the device path for the source of the EGD backend.
  final pulumi.Input<DomainDevicesSmartcardPassthroughDev?>? dev,

  /// Defines a file source for the RNG EGD backend.
  final pulumi.Input<DomainDevicesSmartcardPassthroughFile?>? file,

  /// Configures the NMDM (null modem) device source for the EGD backend.
  final pulumi.Input<DomainDevicesSmartcardPassthroughNmdm?>? nmdm,

  /// Configures a null source for the EGD backend.
  final pulumi.Input<bool?>? null_,

  /// Defines a pipe source for the EGD backend.
  final pulumi.Input<DomainDevicesSmartcardPassthroughPipe?>? pipe,

  /// Defines a pseudo-terminal (PTY) source for the EGD backend.
  final pulumi.Input<DomainDevicesSmartcardPassthroughPty?>? pty,
  final pulumi.Input<DomainDevicesSmartcardPassthroughQemuVdAgent?>?
  qemuVdAgent,

  /// Configures the SPICE port settings for the random number generator backend.
  final pulumi.Input<DomainDevicesSmartcardPassthroughSpicePort?>? spicePort,

  /// Configures the SPICE VMC settings for the random number generator backend.
  final pulumi.Input<bool?>? spiceVmc,

  /// Configures standard input/output settings for the random number generator backend.
  final pulumi.Input<bool?>? stdIo,

  /// Configures TCP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesSmartcardPassthroughTcp?>? tcp,

  /// Configures UDP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesSmartcardPassthroughUdp?>? udp,

  /// Configures UNIX domain socket settings for the random number generator backend.
  final pulumi.Input<DomainDevicesSmartcardPassthroughUnix?>? unix,

  /// Configures settings for the virtual console connection in the random number generator backend.
  final pulumi.Input<bool?>? vc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthroughDbus,
            Map<String, dynamic>
          >(dbus, (value) => value.toMap()),
      'dev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthroughDev,
            Map<String, dynamic>
          >(dev, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthroughFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'nmdm':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthroughNmdm,
            Map<String, dynamic>
          >(nmdm, (value) => value.toMap()),
      'null': ?null_,
      'pipe':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthroughPipe,
            Map<String, dynamic>
          >(pipe, (value) => value.toMap()),
      'pty':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthroughPty,
            Map<String, dynamic>
          >(pty, (value) => value.toMap()),
      'qemuVdAgent':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthroughQemuVdAgent,
            Map<String, dynamic>
          >(qemuVdAgent, (value) => value.toMap()),
      'spicePort':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthroughSpicePort,
            Map<String, dynamic>
          >(spicePort, (value) => value.toMap()),
      'spiceVmc': ?spiceVmc,
      'stdIo': ?stdIo,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthroughTcp,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
      'udp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthroughUdp,
            Map<String, dynamic>
          >(udp, (value) => value.toMap()),
      'unix':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthroughUnix,
            Map<String, dynamic>
          >(unix, (value) => value.toMap()),
      'vc': ?vc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbus: pulumi.decodeOptionalObjectInput(
        map['dbus'],
        DomainDevicesSmartcardPassthroughDbus.fromMap,
      ),
      dev: pulumi.decodeOptionalObjectInput(
        map['dev'],
        DomainDevicesSmartcardPassthroughDev.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainDevicesSmartcardPassthroughFile.fromMap,
      ),
      nmdm: pulumi.decodeOptionalObjectInput(
        map['nmdm'],
        DomainDevicesSmartcardPassthroughNmdm.fromMap,
      ),
      null_: pulumi.decodeOptionalInput(map['null'], pulumi.decodeBool),
      pipe: pulumi.decodeOptionalObjectInput(
        map['pipe'],
        DomainDevicesSmartcardPassthroughPipe.fromMap,
      ),
      pty: pulumi.decodeOptionalObjectInput(
        map['pty'],
        DomainDevicesSmartcardPassthroughPty.fromMap,
      ),
      qemuVdAgent: pulumi.decodeOptionalObjectInput(
        map['qemuVdAgent'],
        DomainDevicesSmartcardPassthroughQemuVdAgent.fromMap,
      ),
      spicePort: pulumi.decodeOptionalObjectInput(
        map['spicePort'],
        DomainDevicesSmartcardPassthroughSpicePort.fromMap,
      ),
      spiceVmc: pulumi.decodeOptionalInput(map['spiceVmc'], pulumi.decodeBool),
      stdIo: pulumi.decodeOptionalInput(map['stdIo'], pulumi.decodeBool),
      tcp: pulumi.decodeOptionalObjectInput(
        map['tcp'],
        DomainDevicesSmartcardPassthroughTcp.fromMap,
      ),
      udp: pulumi.decodeOptionalObjectInput(
        map['udp'],
        DomainDevicesSmartcardPassthroughUdp.fromMap,
      ),
      unix: pulumi.decodeOptionalObjectInput(
        map['unix'],
        DomainDevicesSmartcardPassthroughUnix.fromMap,
      ),
      vc: pulumi.decodeOptionalInput(map['vc'], pulumi.decodeBool),
    );
  }
}
