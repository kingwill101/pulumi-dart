// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_nv_ram_source_reservations_source_dbus.dart';
import 'domain_os_nv_ram_source_reservations_source_dev.dart';
import 'domain_os_nv_ram_source_reservations_source_file.dart';
import 'domain_os_nv_ram_source_reservations_source_nmdm.dart';
import 'domain_os_nv_ram_source_reservations_source_pipe.dart';
import 'domain_os_nv_ram_source_reservations_source_pty.dart';
import 'domain_os_nv_ram_source_reservations_source_qemu_vd_agent.dart';
import 'domain_os_nv_ram_source_reservations_source_spice_port.dart';
import 'domain_os_nv_ram_source_reservations_source_tcp.dart';
import 'domain_os_nv_ram_source_reservations_source_udp.dart';
import 'domain_os_nv_ram_source_reservations_source_unix.dart';

class const DomainOsNvRamSourceReservationsSource({
  /// Configures the DBus source for the EGD backend.
  final pulumi.Input<DomainOsNvRamSourceReservationsSourceDbus?>? dbus,

  /// Defines the device path for the source of the EGD backend.
  final pulumi.Input<DomainOsNvRamSourceReservationsSourceDev?>? dev,

  /// Defines a file source for the RNG EGD backend.
  final pulumi.Input<DomainOsNvRamSourceReservationsSourceFile?>? file,

  /// Configures the NMDM (null modem) device source for the EGD backend.
  final pulumi.Input<DomainOsNvRamSourceReservationsSourceNmdm?>? nmdm,

  /// Configures settings for a null device used in reservations for storage.
  final pulumi.Input<bool?>? null_,

  /// Defines a pipe source for the EGD backend.
  final pulumi.Input<DomainOsNvRamSourceReservationsSourcePipe?>? pipe,

  /// Defines a pseudo-terminal (PTY) source for the EGD backend.
  final pulumi.Input<DomainOsNvRamSourceReservationsSourcePty?>? pty,
  final pulumi.Input<DomainOsNvRamSourceReservationsSourceQemuVdAgent?>?
  qemuVdAgent,

  /// Configures the SPICE port settings for the random number generator backend.
  final pulumi.Input<DomainOsNvRamSourceReservationsSourceSpicePort?>?
  spicePort,

  /// Configures settings for the SPICE VMC used in reservations related to disk mirroring.
  final pulumi.Input<bool?>? spiceVmc,

  /// Manages standard I/O settings for the reservations in disk mirroring.
  final pulumi.Input<bool?>? stdIo,

  /// Configures TCP settings for the random number generator backend.
  final pulumi.Input<DomainOsNvRamSourceReservationsSourceTcp?>? tcp,

  /// Configures UDP settings for the random number generator backend.
  final pulumi.Input<DomainOsNvRamSourceReservationsSourceUdp?>? udp,

  /// Configures UNIX domain socket settings for the random number generator backend.
  final pulumi.Input<DomainOsNvRamSourceReservationsSourceUnix?>? unix,

  /// Configures settings for the VC source in the backing store for disk mirroring reservations.
  final pulumi.Input<bool?>? vc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservationsSourceDbus,
            Map<String, dynamic>
          >(dbus, (value) => value.toMap()),
      'dev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservationsSourceDev,
            Map<String, dynamic>
          >(dev, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservationsSourceFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'nmdm':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservationsSourceNmdm,
            Map<String, dynamic>
          >(nmdm, (value) => value.toMap()),
      'null': ?null_,
      'pipe':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservationsSourcePipe,
            Map<String, dynamic>
          >(pipe, (value) => value.toMap()),
      'pty':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservationsSourcePty,
            Map<String, dynamic>
          >(pty, (value) => value.toMap()),
      'qemuVdAgent':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservationsSourceQemuVdAgent,
            Map<String, dynamic>
          >(qemuVdAgent, (value) => value.toMap()),
      'spicePort':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservationsSourceSpicePort,
            Map<String, dynamic>
          >(spicePort, (value) => value.toMap()),
      'spiceVmc': ?spiceVmc,
      'stdIo': ?stdIo,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservationsSourceTcp,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
      'udp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservationsSourceUdp,
            Map<String, dynamic>
          >(udp, (value) => value.toMap()),
      'unix':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservationsSourceUnix,
            Map<String, dynamic>
          >(unix, (value) => value.toMap()),
      'vc': ?vc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbus: pulumi.decodeOptionalObjectInput(
        map['dbus'],
        DomainOsNvRamSourceReservationsSourceDbus.fromMap,
      ),
      dev: pulumi.decodeOptionalObjectInput(
        map['dev'],
        DomainOsNvRamSourceReservationsSourceDev.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainOsNvRamSourceReservationsSourceFile.fromMap,
      ),
      nmdm: pulumi.decodeOptionalObjectInput(
        map['nmdm'],
        DomainOsNvRamSourceReservationsSourceNmdm.fromMap,
      ),
      null_: pulumi.decodeOptionalInput(map['null'], pulumi.decodeBool),
      pipe: pulumi.decodeOptionalObjectInput(
        map['pipe'],
        DomainOsNvRamSourceReservationsSourcePipe.fromMap,
      ),
      pty: pulumi.decodeOptionalObjectInput(
        map['pty'],
        DomainOsNvRamSourceReservationsSourcePty.fromMap,
      ),
      qemuVdAgent: pulumi.decodeOptionalObjectInput(
        map['qemuVdAgent'],
        DomainOsNvRamSourceReservationsSourceQemuVdAgent.fromMap,
      ),
      spicePort: pulumi.decodeOptionalObjectInput(
        map['spicePort'],
        DomainOsNvRamSourceReservationsSourceSpicePort.fromMap,
      ),
      spiceVmc: pulumi.decodeOptionalInput(map['spiceVmc'], pulumi.decodeBool),
      stdIo: pulumi.decodeOptionalInput(map['stdIo'], pulumi.decodeBool),
      tcp: pulumi.decodeOptionalObjectInput(
        map['tcp'],
        DomainOsNvRamSourceReservationsSourceTcp.fromMap,
      ),
      udp: pulumi.decodeOptionalObjectInput(
        map['udp'],
        DomainOsNvRamSourceReservationsSourceUdp.fromMap,
      ),
      unix: pulumi.decodeOptionalObjectInput(
        map['unix'],
        DomainOsNvRamSourceReservationsSourceUnix.fromMap,
      ),
      vc: pulumi.decodeOptionalInput(map['vc'], pulumi.decodeBool),
    );
  }
}
