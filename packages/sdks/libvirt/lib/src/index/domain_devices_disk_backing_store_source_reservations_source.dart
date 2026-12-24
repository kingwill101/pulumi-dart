// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_backing_store_source_reservations_source_dbus.dart';
import 'domain_devices_disk_backing_store_source_reservations_source_dev.dart';
import 'domain_devices_disk_backing_store_source_reservations_source_file.dart';
import 'domain_devices_disk_backing_store_source_reservations_source_nmdm.dart';
import 'domain_devices_disk_backing_store_source_reservations_source_pipe.dart';
import 'domain_devices_disk_backing_store_source_reservations_source_pty.dart';
import 'domain_devices_disk_backing_store_source_reservations_source_qemu_vd_agent.dart';
import 'domain_devices_disk_backing_store_source_reservations_source_spice_port.dart';
import 'domain_devices_disk_backing_store_source_reservations_source_tcp.dart';
import 'domain_devices_disk_backing_store_source_reservations_source_udp.dart';
import 'domain_devices_disk_backing_store_source_reservations_source_unix.dart';

class const DomainDevicesDiskBackingStoreSourceReservationsSource({
  /// Configures the DBus source for the EGD backend.
  final pulumi.Input<
    DomainDevicesDiskBackingStoreSourceReservationsSourceDbus?
  >?
  dbus,

  /// Defines the device path for the source of the EGD backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceReservationsSourceDev?>?
  dev,

  /// Defines a file source for the RNG EGD backend.
  final pulumi.Input<
    DomainDevicesDiskBackingStoreSourceReservationsSourceFile?
  >?
  file,

  /// Configures the NMDM (null modem) device source for the EGD backend.
  final pulumi.Input<
    DomainDevicesDiskBackingStoreSourceReservationsSourceNmdm?
  >?
  nmdm,

  /// Configures settings for a null device used in reservations for storage.
  final pulumi.Input<bool?>? null_,

  /// Defines a pipe source for the EGD backend.
  final pulumi.Input<
    DomainDevicesDiskBackingStoreSourceReservationsSourcePipe?
  >?
  pipe,

  /// Defines a pseudo-terminal (PTY) source for the EGD backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceReservationsSourcePty?>?
  pty,
  final pulumi.Input<
    DomainDevicesDiskBackingStoreSourceReservationsSourceQemuVdAgent?
  >?
  qemuVdAgent,

  /// Configures the SPICE port settings for the random number generator backend.
  final pulumi.Input<
    DomainDevicesDiskBackingStoreSourceReservationsSourceSpicePort?
  >?
  spicePort,

  /// Configures settings for the SPICE VMC used in reservations related to disk mirroring.
  final pulumi.Input<bool?>? spiceVmc,

  /// Manages standard I/O settings for the reservations in disk mirroring.
  final pulumi.Input<bool?>? stdIo,

  /// Configures TCP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceReservationsSourceTcp?>?
  tcp,

  /// Configures UDP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceReservationsSourceUdp?>?
  udp,

  /// Configures UNIX domain socket settings for the random number generator backend.
  final pulumi.Input<
    DomainDevicesDiskBackingStoreSourceReservationsSourceUnix?
  >?
  unix,

  /// Configures settings for the VC source in the backing store for disk mirroring reservations.
  final pulumi.Input<bool?>? vc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceReservationsSourceDbus,
            Map<String, dynamic>
          >(dbus, (value) => value.toMap()),
      'dev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceReservationsSourceDev,
            Map<String, dynamic>
          >(dev, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceReservationsSourceFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'nmdm':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceReservationsSourceNmdm,
            Map<String, dynamic>
          >(nmdm, (value) => value.toMap()),
      'null': ?null_,
      'pipe':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceReservationsSourcePipe,
            Map<String, dynamic>
          >(pipe, (value) => value.toMap()),
      'pty':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceReservationsSourcePty,
            Map<String, dynamic>
          >(pty, (value) => value.toMap()),
      'qemuVdAgent':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceReservationsSourceQemuVdAgent,
            Map<String, dynamic>
          >(qemuVdAgent, (value) => value.toMap()),
      'spicePort':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceReservationsSourceSpicePort,
            Map<String, dynamic>
          >(spicePort, (value) => value.toMap()),
      'spiceVmc': ?spiceVmc,
      'stdIo': ?stdIo,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceReservationsSourceTcp,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
      'udp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceReservationsSourceUdp,
            Map<String, dynamic>
          >(udp, (value) => value.toMap()),
      'unix':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceReservationsSourceUnix,
            Map<String, dynamic>
          >(unix, (value) => value.toMap()),
      'vc': ?vc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbus: pulumi.decodeOptionalObjectInput(
        map['dbus'],
        DomainDevicesDiskBackingStoreSourceReservationsSourceDbus.fromMap,
      ),
      dev: pulumi.decodeOptionalObjectInput(
        map['dev'],
        DomainDevicesDiskBackingStoreSourceReservationsSourceDev.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainDevicesDiskBackingStoreSourceReservationsSourceFile.fromMap,
      ),
      nmdm: pulumi.decodeOptionalObjectInput(
        map['nmdm'],
        DomainDevicesDiskBackingStoreSourceReservationsSourceNmdm.fromMap,
      ),
      null_: pulumi.decodeOptionalInput(map['null'], pulumi.decodeBool),
      pipe: pulumi.decodeOptionalObjectInput(
        map['pipe'],
        DomainDevicesDiskBackingStoreSourceReservationsSourcePipe.fromMap,
      ),
      pty: pulumi.decodeOptionalObjectInput(
        map['pty'],
        DomainDevicesDiskBackingStoreSourceReservationsSourcePty.fromMap,
      ),
      qemuVdAgent: pulumi.decodeOptionalObjectInput(
        map['qemuVdAgent'],
        DomainDevicesDiskBackingStoreSourceReservationsSourceQemuVdAgent
            .fromMap,
      ),
      spicePort: pulumi.decodeOptionalObjectInput(
        map['spicePort'],
        DomainDevicesDiskBackingStoreSourceReservationsSourceSpicePort.fromMap,
      ),
      spiceVmc: pulumi.decodeOptionalInput(map['spiceVmc'], pulumi.decodeBool),
      stdIo: pulumi.decodeOptionalInput(map['stdIo'], pulumi.decodeBool),
      tcp: pulumi.decodeOptionalObjectInput(
        map['tcp'],
        DomainDevicesDiskBackingStoreSourceReservationsSourceTcp.fromMap,
      ),
      udp: pulumi.decodeOptionalObjectInput(
        map['udp'],
        DomainDevicesDiskBackingStoreSourceReservationsSourceUdp.fromMap,
      ),
      unix: pulumi.decodeOptionalObjectInput(
        map['unix'],
        DomainDevicesDiskBackingStoreSourceReservationsSourceUnix.fromMap,
      ),
      vc: pulumi.decodeOptionalInput(map['vc'], pulumi.decodeBool),
    );
  }
}
