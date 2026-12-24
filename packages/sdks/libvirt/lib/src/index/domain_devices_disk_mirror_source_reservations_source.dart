// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_source_reservations_source_dbus.dart';
import 'domain_devices_disk_mirror_source_reservations_source_dev.dart';
import 'domain_devices_disk_mirror_source_reservations_source_file.dart';
import 'domain_devices_disk_mirror_source_reservations_source_nmdm.dart';
import 'domain_devices_disk_mirror_source_reservations_source_pipe.dart';
import 'domain_devices_disk_mirror_source_reservations_source_pty.dart';
import 'domain_devices_disk_mirror_source_reservations_source_qemu_vd_agent.dart';
import 'domain_devices_disk_mirror_source_reservations_source_spice_port.dart';
import 'domain_devices_disk_mirror_source_reservations_source_tcp.dart';
import 'domain_devices_disk_mirror_source_reservations_source_udp.dart';
import 'domain_devices_disk_mirror_source_reservations_source_unix.dart';

class const DomainDevicesDiskMirrorSourceReservationsSource({
  /// Configures the DBus source for the EGD backend.
  final pulumi.Input<DomainDevicesDiskMirrorSourceReservationsSourceDbus?>?
  dbus,

  /// Defines the device path for the source of the EGD backend.
  final pulumi.Input<DomainDevicesDiskMirrorSourceReservationsSourceDev?>? dev,

  /// Defines a file source for the RNG EGD backend.
  final pulumi.Input<DomainDevicesDiskMirrorSourceReservationsSourceFile?>?
  file,

  /// Configures the NMDM (null modem) device source for the EGD backend.
  final pulumi.Input<DomainDevicesDiskMirrorSourceReservationsSourceNmdm?>?
  nmdm,

  /// Configures settings for a null device used in reservations for storage.
  final pulumi.Input<bool?>? null_,

  /// Defines a pipe source for the EGD backend.
  final pulumi.Input<DomainDevicesDiskMirrorSourceReservationsSourcePipe?>?
  pipe,

  /// Defines a pseudo-terminal (PTY) source for the EGD backend.
  final pulumi.Input<DomainDevicesDiskMirrorSourceReservationsSourcePty?>? pty,
  final pulumi.Input<
    DomainDevicesDiskMirrorSourceReservationsSourceQemuVdAgent?
  >?
  qemuVdAgent,

  /// Configures the SPICE port settings for the random number generator backend.
  final pulumi.Input<DomainDevicesDiskMirrorSourceReservationsSourceSpicePort?>?
  spicePort,

  /// Configures settings for the SPICE VMC used in reservations related to disk mirroring.
  final pulumi.Input<bool?>? spiceVmc,

  /// Manages standard I/O settings for the reservations in disk mirroring.
  final pulumi.Input<bool?>? stdIo,

  /// Configures TCP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesDiskMirrorSourceReservationsSourceTcp?>? tcp,

  /// Configures UDP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesDiskMirrorSourceReservationsSourceUdp?>? udp,

  /// Configures UNIX domain socket settings for the random number generator backend.
  final pulumi.Input<DomainDevicesDiskMirrorSourceReservationsSourceUnix?>?
  unix,

  /// Configures settings for the VC source in the backing store for disk mirroring reservations.
  final pulumi.Input<bool?>? vc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourceDbus,
            Map<String, dynamic>
          >(dbus, (value) => value.toMap()),
      'dev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourceDev,
            Map<String, dynamic>
          >(dev, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourceFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'nmdm':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourceNmdm,
            Map<String, dynamic>
          >(nmdm, (value) => value.toMap()),
      'null': ?null_,
      'pipe':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourcePipe,
            Map<String, dynamic>
          >(pipe, (value) => value.toMap()),
      'pty':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourcePty,
            Map<String, dynamic>
          >(pty, (value) => value.toMap()),
      'qemuVdAgent':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourceQemuVdAgent,
            Map<String, dynamic>
          >(qemuVdAgent, (value) => value.toMap()),
      'spicePort':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourceSpicePort,
            Map<String, dynamic>
          >(spicePort, (value) => value.toMap()),
      'spiceVmc': ?spiceVmc,
      'stdIo': ?stdIo,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourceTcp,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
      'udp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourceUdp,
            Map<String, dynamic>
          >(udp, (value) => value.toMap()),
      'unix':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourceUnix,
            Map<String, dynamic>
          >(unix, (value) => value.toMap()),
      'vc': ?vc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbus: pulumi.decodeOptionalObjectInput(
        map['dbus'],
        DomainDevicesDiskMirrorSourceReservationsSourceDbus.fromMap,
      ),
      dev: pulumi.decodeOptionalObjectInput(
        map['dev'],
        DomainDevicesDiskMirrorSourceReservationsSourceDev.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainDevicesDiskMirrorSourceReservationsSourceFile.fromMap,
      ),
      nmdm: pulumi.decodeOptionalObjectInput(
        map['nmdm'],
        DomainDevicesDiskMirrorSourceReservationsSourceNmdm.fromMap,
      ),
      null_: pulumi.decodeOptionalInput(map['null'], pulumi.decodeBool),
      pipe: pulumi.decodeOptionalObjectInput(
        map['pipe'],
        DomainDevicesDiskMirrorSourceReservationsSourcePipe.fromMap,
      ),
      pty: pulumi.decodeOptionalObjectInput(
        map['pty'],
        DomainDevicesDiskMirrorSourceReservationsSourcePty.fromMap,
      ),
      qemuVdAgent: pulumi.decodeOptionalObjectInput(
        map['qemuVdAgent'],
        DomainDevicesDiskMirrorSourceReservationsSourceQemuVdAgent.fromMap,
      ),
      spicePort: pulumi.decodeOptionalObjectInput(
        map['spicePort'],
        DomainDevicesDiskMirrorSourceReservationsSourceSpicePort.fromMap,
      ),
      spiceVmc: pulumi.decodeOptionalInput(map['spiceVmc'], pulumi.decodeBool),
      stdIo: pulumi.decodeOptionalInput(map['stdIo'], pulumi.decodeBool),
      tcp: pulumi.decodeOptionalObjectInput(
        map['tcp'],
        DomainDevicesDiskMirrorSourceReservationsSourceTcp.fromMap,
      ),
      udp: pulumi.decodeOptionalObjectInput(
        map['udp'],
        DomainDevicesDiskMirrorSourceReservationsSourceUdp.fromMap,
      ),
      unix: pulumi.decodeOptionalObjectInput(
        map['unix'],
        DomainDevicesDiskMirrorSourceReservationsSourceUnix.fromMap,
      ),
      vc: pulumi.decodeOptionalInput(map['vc'], pulumi.decodeBool),
    );
  }
}
