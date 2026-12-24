// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_channel_source_dbus.dart';
import 'domain_devices_channel_source_dev.dart';
import 'domain_devices_channel_source_file.dart';
import 'domain_devices_channel_source_nmdm.dart';
import 'domain_devices_channel_source_pipe.dart';
import 'domain_devices_channel_source_pty.dart';
import 'domain_devices_channel_source_qemu_vd_agent.dart';
import 'domain_devices_channel_source_spice_port.dart';
import 'domain_devices_channel_source_tcp.dart';
import 'domain_devices_channel_source_udp.dart';
import 'domain_devices_channel_source_unix.dart';

class const DomainDevicesChannelSource({
  /// Configures the DBus source for the EGD backend.
  final pulumi.Input<DomainDevicesChannelSourceDbus?>? dbus,

  /// Defines the device path for the source of the EGD backend.
  final pulumi.Input<DomainDevicesChannelSourceDev?>? dev,

  /// Defines a file source for the RNG EGD backend.
  final pulumi.Input<DomainDevicesChannelSourceFile?>? file,

  /// Configures the NMDM (null modem) device source for the EGD backend.
  final pulumi.Input<DomainDevicesChannelSourceNmdm?>? nmdm,

  /// Configures a null source for the EGD backend.
  final pulumi.Input<bool?>? null_,

  /// Defines a pipe source for the EGD backend.
  final pulumi.Input<DomainDevicesChannelSourcePipe?>? pipe,

  /// Defines a pseudo-terminal (PTY) source for the EGD backend.
  final pulumi.Input<DomainDevicesChannelSourcePty?>? pty,
  final pulumi.Input<DomainDevicesChannelSourceQemuVdAgent?>? qemuVdAgent,

  /// Configures the SPICE port settings for the random number generator backend.
  final pulumi.Input<DomainDevicesChannelSourceSpicePort?>? spicePort,

  /// Configures the SPICE VMC settings for the random number generator backend.
  final pulumi.Input<bool?>? spiceVmc,

  /// Configures standard input/output settings for the random number generator backend.
  final pulumi.Input<bool?>? stdIo,

  /// Configures TCP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesChannelSourceTcp?>? tcp,

  /// Configures UDP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesChannelSourceUdp?>? udp,

  /// Configures UNIX domain socket settings for the random number generator backend.
  final pulumi.Input<DomainDevicesChannelSourceUnix?>? unix,

  /// Configures settings for the virtual console connection in the random number generator backend.
  final pulumi.Input<bool?>? vc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesChannelSourceDbus,
            Map<String, dynamic>
          >(dbus, (value) => value.toMap()),
      'dev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesChannelSourceDev,
            Map<String, dynamic>
          >(dev, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesChannelSourceFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'nmdm':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesChannelSourceNmdm,
            Map<String, dynamic>
          >(nmdm, (value) => value.toMap()),
      'null': ?null_,
      'pipe':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesChannelSourcePipe,
            Map<String, dynamic>
          >(pipe, (value) => value.toMap()),
      'pty':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesChannelSourcePty,
            Map<String, dynamic>
          >(pty, (value) => value.toMap()),
      'qemuVdAgent':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesChannelSourceQemuVdAgent,
            Map<String, dynamic>
          >(qemuVdAgent, (value) => value.toMap()),
      'spicePort':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesChannelSourceSpicePort,
            Map<String, dynamic>
          >(spicePort, (value) => value.toMap()),
      'spiceVmc': ?spiceVmc,
      'stdIo': ?stdIo,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesChannelSourceTcp,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
      'udp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesChannelSourceUdp,
            Map<String, dynamic>
          >(udp, (value) => value.toMap()),
      'unix':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesChannelSourceUnix,
            Map<String, dynamic>
          >(unix, (value) => value.toMap()),
      'vc': ?vc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbus: pulumi.decodeOptionalObjectInput(
        map['dbus'],
        DomainDevicesChannelSourceDbus.fromMap,
      ),
      dev: pulumi.decodeOptionalObjectInput(
        map['dev'],
        DomainDevicesChannelSourceDev.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainDevicesChannelSourceFile.fromMap,
      ),
      nmdm: pulumi.decodeOptionalObjectInput(
        map['nmdm'],
        DomainDevicesChannelSourceNmdm.fromMap,
      ),
      null_: pulumi.decodeOptionalInput(map['null'], pulumi.decodeBool),
      pipe: pulumi.decodeOptionalObjectInput(
        map['pipe'],
        DomainDevicesChannelSourcePipe.fromMap,
      ),
      pty: pulumi.decodeOptionalObjectInput(
        map['pty'],
        DomainDevicesChannelSourcePty.fromMap,
      ),
      qemuVdAgent: pulumi.decodeOptionalObjectInput(
        map['qemuVdAgent'],
        DomainDevicesChannelSourceQemuVdAgent.fromMap,
      ),
      spicePort: pulumi.decodeOptionalObjectInput(
        map['spicePort'],
        DomainDevicesChannelSourceSpicePort.fromMap,
      ),
      spiceVmc: pulumi.decodeOptionalInput(map['spiceVmc'], pulumi.decodeBool),
      stdIo: pulumi.decodeOptionalInput(map['stdIo'], pulumi.decodeBool),
      tcp: pulumi.decodeOptionalObjectInput(
        map['tcp'],
        DomainDevicesChannelSourceTcp.fromMap,
      ),
      udp: pulumi.decodeOptionalObjectInput(
        map['udp'],
        DomainDevicesChannelSourceUdp.fromMap,
      ),
      unix: pulumi.decodeOptionalObjectInput(
        map['unix'],
        DomainDevicesChannelSourceUnix.fromMap,
      ),
      vc: pulumi.decodeOptionalInput(map['vc'], pulumi.decodeBool),
    );
  }
}
