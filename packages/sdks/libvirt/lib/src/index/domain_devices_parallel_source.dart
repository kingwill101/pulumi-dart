// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_parallel_source_dbus.dart';
import 'domain_devices_parallel_source_dev.dart';
import 'domain_devices_parallel_source_file.dart';
import 'domain_devices_parallel_source_nmdm.dart';
import 'domain_devices_parallel_source_pipe.dart';
import 'domain_devices_parallel_source_pty.dart';
import 'domain_devices_parallel_source_qemu_vd_agent.dart';
import 'domain_devices_parallel_source_spice_port.dart';
import 'domain_devices_parallel_source_tcp.dart';
import 'domain_devices_parallel_source_udp.dart';
import 'domain_devices_parallel_source_unix.dart';

class const DomainDevicesParallelSource({
  /// Configures the DBus source for the EGD backend.
  final pulumi.Input<DomainDevicesParallelSourceDbus?>? dbus,

  /// Defines the device path for the source of the EGD backend.
  final pulumi.Input<DomainDevicesParallelSourceDev?>? dev,

  /// Defines a file source for the RNG EGD backend.
  final pulumi.Input<DomainDevicesParallelSourceFile?>? file,

  /// Configures the NMDM (null modem) device source for the EGD backend.
  final pulumi.Input<DomainDevicesParallelSourceNmdm?>? nmdm,

  /// Configures a null source for the EGD backend.
  final pulumi.Input<bool?>? null_,

  /// Defines a pipe source for the EGD backend.
  final pulumi.Input<DomainDevicesParallelSourcePipe?>? pipe,

  /// Defines a pseudo-terminal (PTY) source for the EGD backend.
  final pulumi.Input<DomainDevicesParallelSourcePty?>? pty,
  final pulumi.Input<DomainDevicesParallelSourceQemuVdAgent?>? qemuVdAgent,

  /// Configures the SPICE port settings for the random number generator backend.
  final pulumi.Input<DomainDevicesParallelSourceSpicePort?>? spicePort,

  /// Configures the SPICE VMC settings for the random number generator backend.
  final pulumi.Input<bool?>? spiceVmc,

  /// Configures standard input/output settings for the random number generator backend.
  final pulumi.Input<bool?>? stdIo,

  /// Configures TCP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesParallelSourceTcp?>? tcp,

  /// Configures UDP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesParallelSourceUdp?>? udp,

  /// Configures UNIX domain socket settings for the random number generator backend.
  final pulumi.Input<DomainDevicesParallelSourceUnix?>? unix,

  /// Configures settings for the virtual console connection in the random number generator backend.
  final pulumi.Input<bool?>? vc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSourceDbus,
            Map<String, dynamic>
          >(dbus, (value) => value.toMap()),
      'dev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSourceDev,
            Map<String, dynamic>
          >(dev, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSourceFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'nmdm':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSourceNmdm,
            Map<String, dynamic>
          >(nmdm, (value) => value.toMap()),
      'null': ?null_,
      'pipe':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSourcePipe,
            Map<String, dynamic>
          >(pipe, (value) => value.toMap()),
      'pty':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSourcePty,
            Map<String, dynamic>
          >(pty, (value) => value.toMap()),
      'qemuVdAgent':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSourceQemuVdAgent,
            Map<String, dynamic>
          >(qemuVdAgent, (value) => value.toMap()),
      'spicePort':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSourceSpicePort,
            Map<String, dynamic>
          >(spicePort, (value) => value.toMap()),
      'spiceVmc': ?spiceVmc,
      'stdIo': ?stdIo,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSourceTcp,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
      'udp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSourceUdp,
            Map<String, dynamic>
          >(udp, (value) => value.toMap()),
      'unix':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSourceUnix,
            Map<String, dynamic>
          >(unix, (value) => value.toMap()),
      'vc': ?vc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbus: pulumi.decodeOptionalObjectInput(
        map['dbus'],
        DomainDevicesParallelSourceDbus.fromMap,
      ),
      dev: pulumi.decodeOptionalObjectInput(
        map['dev'],
        DomainDevicesParallelSourceDev.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainDevicesParallelSourceFile.fromMap,
      ),
      nmdm: pulumi.decodeOptionalObjectInput(
        map['nmdm'],
        DomainDevicesParallelSourceNmdm.fromMap,
      ),
      null_: pulumi.decodeOptionalInput(map['null'], pulumi.decodeBool),
      pipe: pulumi.decodeOptionalObjectInput(
        map['pipe'],
        DomainDevicesParallelSourcePipe.fromMap,
      ),
      pty: pulumi.decodeOptionalObjectInput(
        map['pty'],
        DomainDevicesParallelSourcePty.fromMap,
      ),
      qemuVdAgent: pulumi.decodeOptionalObjectInput(
        map['qemuVdAgent'],
        DomainDevicesParallelSourceQemuVdAgent.fromMap,
      ),
      spicePort: pulumi.decodeOptionalObjectInput(
        map['spicePort'],
        DomainDevicesParallelSourceSpicePort.fromMap,
      ),
      spiceVmc: pulumi.decodeOptionalInput(map['spiceVmc'], pulumi.decodeBool),
      stdIo: pulumi.decodeOptionalInput(map['stdIo'], pulumi.decodeBool),
      tcp: pulumi.decodeOptionalObjectInput(
        map['tcp'],
        DomainDevicesParallelSourceTcp.fromMap,
      ),
      udp: pulumi.decodeOptionalObjectInput(
        map['udp'],
        DomainDevicesParallelSourceUdp.fromMap,
      ),
      unix: pulumi.decodeOptionalObjectInput(
        map['unix'],
        DomainDevicesParallelSourceUnix.fromMap,
      ),
      vc: pulumi.decodeOptionalInput(map['vc'], pulumi.decodeBool),
    );
  }
}
