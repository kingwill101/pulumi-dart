// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_backing_store_source_reservations_source_dbus.dart';
import 'domain_devices_disk_mirror_backing_store_source_reservations_source_dev.dart';
import 'domain_devices_disk_mirror_backing_store_source_reservations_source_file.dart';
import 'domain_devices_disk_mirror_backing_store_source_reservations_source_nmdm.dart';
import 'domain_devices_disk_mirror_backing_store_source_reservations_source_pipe.dart';
import 'domain_devices_disk_mirror_backing_store_source_reservations_source_pty.dart';
import 'domain_devices_disk_mirror_backing_store_source_reservations_source_qemu_vd_agent.dart';
import 'domain_devices_disk_mirror_backing_store_source_reservations_source_spice_port.dart';
import 'domain_devices_disk_mirror_backing_store_source_reservations_source_tcp.dart';
import 'domain_devices_disk_mirror_backing_store_source_reservations_source_udp.dart';
import 'domain_devices_disk_mirror_backing_store_source_reservations_source_unix.dart';

class const DomainDevicesDiskMirrorBackingStoreSourceReservationsSource({
  /// Configures the DBus source for the EGD backend.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceDbus?
  >?
  dbus,

  /// Defines the device path for the source of the EGD backend.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceDev?
  >?
  dev,

  /// Defines a file source for the RNG EGD backend.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceFile?
  >?
  file,

  /// Configures the NMDM (null modem) device source for the EGD backend.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceNmdm?
  >?
  nmdm,

  /// Configures settings for a null device used in reservations for storage.
  final pulumi.Input<bool?>? null_,

  /// Defines a pipe source for the EGD backend.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourcePipe?
  >?
  pipe,

  /// Defines a pseudo-terminal (PTY) source for the EGD backend.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourcePty?
  >?
  pty,
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceQemuVdAgent?
  >?
  qemuVdAgent,

  /// Configures the SPICE port settings for the random number generator backend.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceSpicePort?
  >?
  spicePort,

  /// Configures settings for the SPICE VMC used in reservations related to disk mirroring.
  final pulumi.Input<bool?>? spiceVmc,

  /// Manages standard I/O settings for the reservations in disk mirroring.
  final pulumi.Input<bool?>? stdIo,

  /// Configures TCP settings for the random number generator backend.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceTcp?
  >?
  tcp,

  /// Configures UDP settings for the random number generator backend.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceUdp?
  >?
  udp,

  /// Configures UNIX domain socket settings for the random number generator backend.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceUnix?
  >?
  unix,

  /// Configures settings for the VC source in the backing store for disk mirroring reservations.
  final pulumi.Input<bool?>? vc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceDbus,
            Map<String, dynamic>
          >(dbus, (value) => value.toMap()),
      'dev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceDev,
            Map<String, dynamic>
          >(dev, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'nmdm':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceNmdm,
            Map<String, dynamic>
          >(nmdm, (value) => value.toMap()),
      'null': ?null_,
      'pipe':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourcePipe,
            Map<String, dynamic>
          >(pipe, (value) => value.toMap()),
      'pty':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourcePty,
            Map<String, dynamic>
          >(pty, (value) => value.toMap()),
      'qemuVdAgent':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceQemuVdAgent,
            Map<String, dynamic>
          >(qemuVdAgent, (value) => value.toMap()),
      'spicePort':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceSpicePort,
            Map<String, dynamic>
          >(spicePort, (value) => value.toMap()),
      'spiceVmc': ?spiceVmc,
      'stdIo': ?stdIo,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceTcp,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
      'udp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceUdp,
            Map<String, dynamic>
          >(udp, (value) => value.toMap()),
      'unix':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceUnix,
            Map<String, dynamic>
          >(unix, (value) => value.toMap()),
      'vc': ?vc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbus: pulumi.decodeOptionalObjectInput(
        map['dbus'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceDbus.fromMap,
      ),
      dev: pulumi.decodeOptionalObjectInput(
        map['dev'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceDev.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceFile.fromMap,
      ),
      nmdm: pulumi.decodeOptionalObjectInput(
        map['nmdm'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceNmdm.fromMap,
      ),
      null_: pulumi.decodeOptionalInput(map['null'], pulumi.decodeBool),
      pipe: pulumi.decodeOptionalObjectInput(
        map['pipe'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourcePipe.fromMap,
      ),
      pty: pulumi.decodeOptionalObjectInput(
        map['pty'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourcePty.fromMap,
      ),
      qemuVdAgent: pulumi.decodeOptionalObjectInput(
        map['qemuVdAgent'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceQemuVdAgent
            .fromMap,
      ),
      spicePort: pulumi.decodeOptionalObjectInput(
        map['spicePort'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceSpicePort
            .fromMap,
      ),
      spiceVmc: pulumi.decodeOptionalInput(map['spiceVmc'], pulumi.decodeBool),
      stdIo: pulumi.decodeOptionalInput(map['stdIo'], pulumi.decodeBool),
      tcp: pulumi.decodeOptionalObjectInput(
        map['tcp'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceTcp.fromMap,
      ),
      udp: pulumi.decodeOptionalObjectInput(
        map['udp'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceUdp.fromMap,
      ),
      unix: pulumi.decodeOptionalObjectInput(
        map['unix'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceUnix.fromMap,
      ),
      vc: pulumi.decodeOptionalInput(map['vc'], pulumi.decodeBool),
    );
  }
}
