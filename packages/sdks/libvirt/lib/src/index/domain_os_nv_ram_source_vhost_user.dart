// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_nv_ram_source_vhost_user_dbus.dart';
import 'domain_os_nv_ram_source_vhost_user_dev.dart';
import 'domain_os_nv_ram_source_vhost_user_file.dart';
import 'domain_os_nv_ram_source_vhost_user_nmdm.dart';
import 'domain_os_nv_ram_source_vhost_user_pipe.dart';
import 'domain_os_nv_ram_source_vhost_user_pty.dart';
import 'domain_os_nv_ram_source_vhost_user_qemu_vd_agent.dart';
import 'domain_os_nv_ram_source_vhost_user_spice_port.dart';
import 'domain_os_nv_ram_source_vhost_user_tcp.dart';
import 'domain_os_nv_ram_source_vhost_user_udp.dart';
import 'domain_os_nv_ram_source_vhost_user_unix.dart';

class const DomainOsNvRamSourceVhostUser({
  /// Configures the DBus source for the EGD backend.
  final pulumi.Input<DomainOsNvRamSourceVhostUserDbus?>? dbus,

  /// Defines the device path for the source of the EGD backend.
  final pulumi.Input<DomainOsNvRamSourceVhostUserDev?>? dev,

  /// Defines a file source for the RNG EGD backend.
  final pulumi.Input<DomainOsNvRamSourceVhostUserFile?>? file,

  /// Configures the NMDM (null modem) device source for the EGD backend.
  final pulumi.Input<DomainOsNvRamSourceVhostUserNmdm?>? nmdm,

  /// Configures a null device type in the VHostUser source configuration for the mirrored disk.
  final pulumi.Input<bool?>? null_,

  /// Defines a pipe source for the EGD backend.
  final pulumi.Input<DomainOsNvRamSourceVhostUserPipe?>? pipe,

  /// Defines a pseudo-terminal (PTY) source for the EGD backend.
  final pulumi.Input<DomainOsNvRamSourceVhostUserPty?>? pty,
  final pulumi.Input<DomainOsNvRamSourceVhostUserQemuVdAgent?>? qemuVdAgent,

  /// Configures the SPICE port settings for the random number generator backend.
  final pulumi.Input<DomainOsNvRamSourceVhostUserSpicePort?>? spicePort,

  /// Configures the Spice VMC settings in the VHostUser source configuration for the mirrored disk.
  final pulumi.Input<bool?>? spiceVmc,

  /// Configures standard I/O settings for the VHostUser interface associated with the mirrored disk.
  final pulumi.Input<bool?>? stdIo,

  /// Configures TCP settings for the random number generator backend.
  final pulumi.Input<DomainOsNvRamSourceVhostUserTcp?>? tcp,

  /// Configures UDP settings for the random number generator backend.
  final pulumi.Input<DomainOsNvRamSourceVhostUserUdp?>? udp,

  /// Configures UNIX domain socket settings for the random number generator backend.
  final pulumi.Input<DomainOsNvRamSourceVhostUserUnix?>? unix,

  /// Configures the VHostUser virtual channel settings for the source backing store.
  final pulumi.Input<bool?>? vc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUserDbus,
            Map<String, dynamic>
          >(dbus, (value) => value.toMap()),
      'dev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUserDev,
            Map<String, dynamic>
          >(dev, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUserFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'nmdm':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUserNmdm,
            Map<String, dynamic>
          >(nmdm, (value) => value.toMap()),
      'null': ?null_,
      'pipe':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUserPipe,
            Map<String, dynamic>
          >(pipe, (value) => value.toMap()),
      'pty':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUserPty,
            Map<String, dynamic>
          >(pty, (value) => value.toMap()),
      'qemuVdAgent':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUserQemuVdAgent,
            Map<String, dynamic>
          >(qemuVdAgent, (value) => value.toMap()),
      'spicePort':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUserSpicePort,
            Map<String, dynamic>
          >(spicePort, (value) => value.toMap()),
      'spiceVmc': ?spiceVmc,
      'stdIo': ?stdIo,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUserTcp,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
      'udp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUserUdp,
            Map<String, dynamic>
          >(udp, (value) => value.toMap()),
      'unix':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUserUnix,
            Map<String, dynamic>
          >(unix, (value) => value.toMap()),
      'vc': ?vc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbus: pulumi.decodeOptionalObjectInput(
        map['dbus'],
        DomainOsNvRamSourceVhostUserDbus.fromMap,
      ),
      dev: pulumi.decodeOptionalObjectInput(
        map['dev'],
        DomainOsNvRamSourceVhostUserDev.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainOsNvRamSourceVhostUserFile.fromMap,
      ),
      nmdm: pulumi.decodeOptionalObjectInput(
        map['nmdm'],
        DomainOsNvRamSourceVhostUserNmdm.fromMap,
      ),
      null_: pulumi.decodeOptionalInput(map['null'], pulumi.decodeBool),
      pipe: pulumi.decodeOptionalObjectInput(
        map['pipe'],
        DomainOsNvRamSourceVhostUserPipe.fromMap,
      ),
      pty: pulumi.decodeOptionalObjectInput(
        map['pty'],
        DomainOsNvRamSourceVhostUserPty.fromMap,
      ),
      qemuVdAgent: pulumi.decodeOptionalObjectInput(
        map['qemuVdAgent'],
        DomainOsNvRamSourceVhostUserQemuVdAgent.fromMap,
      ),
      spicePort: pulumi.decodeOptionalObjectInput(
        map['spicePort'],
        DomainOsNvRamSourceVhostUserSpicePort.fromMap,
      ),
      spiceVmc: pulumi.decodeOptionalInput(map['spiceVmc'], pulumi.decodeBool),
      stdIo: pulumi.decodeOptionalInput(map['stdIo'], pulumi.decodeBool),
      tcp: pulumi.decodeOptionalObjectInput(
        map['tcp'],
        DomainOsNvRamSourceVhostUserTcp.fromMap,
      ),
      udp: pulumi.decodeOptionalObjectInput(
        map['udp'],
        DomainOsNvRamSourceVhostUserUdp.fromMap,
      ),
      unix: pulumi.decodeOptionalObjectInput(
        map['unix'],
        DomainOsNvRamSourceVhostUserUnix.fromMap,
      ),
      vc: pulumi.decodeOptionalInput(map['vc'], pulumi.decodeBool),
    );
  }
}
