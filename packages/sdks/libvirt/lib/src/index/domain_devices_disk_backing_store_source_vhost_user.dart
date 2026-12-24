// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_backing_store_source_vhost_user_dbus.dart';
import 'domain_devices_disk_backing_store_source_vhost_user_dev.dart';
import 'domain_devices_disk_backing_store_source_vhost_user_file.dart';
import 'domain_devices_disk_backing_store_source_vhost_user_nmdm.dart';
import 'domain_devices_disk_backing_store_source_vhost_user_pipe.dart';
import 'domain_devices_disk_backing_store_source_vhost_user_pty.dart';
import 'domain_devices_disk_backing_store_source_vhost_user_qemu_vd_agent.dart';
import 'domain_devices_disk_backing_store_source_vhost_user_spice_port.dart';
import 'domain_devices_disk_backing_store_source_vhost_user_tcp.dart';
import 'domain_devices_disk_backing_store_source_vhost_user_udp.dart';
import 'domain_devices_disk_backing_store_source_vhost_user_unix.dart';

class const DomainDevicesDiskBackingStoreSourceVhostUser({
  /// Configures the DBus source for the EGD backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceVhostUserDbus?>? dbus,

  /// Defines the device path for the source of the EGD backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceVhostUserDev?>? dev,

  /// Defines a file source for the RNG EGD backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceVhostUserFile?>? file,

  /// Configures the NMDM (null modem) device source for the EGD backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceVhostUserNmdm?>? nmdm,

  /// Configures a null device type in the VHostUser source configuration for the mirrored disk.
  final pulumi.Input<bool?>? null_,

  /// Defines a pipe source for the EGD backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceVhostUserPipe?>? pipe,

  /// Defines a pseudo-terminal (PTY) source for the EGD backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceVhostUserPty?>? pty,
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceVhostUserQemuVdAgent?>?
  qemuVdAgent,

  /// Configures the SPICE port settings for the random number generator backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceVhostUserSpicePort?>?
  spicePort,

  /// Configures the Spice VMC settings in the VHostUser source configuration for the mirrored disk.
  final pulumi.Input<bool?>? spiceVmc,

  /// Configures standard I/O settings for the VHostUser interface associated with the mirrored disk.
  final pulumi.Input<bool?>? stdIo,

  /// Configures TCP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceVhostUserTcp?>? tcp,

  /// Configures UDP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceVhostUserUdp?>? udp,

  /// Configures UNIX domain socket settings for the random number generator backend.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceVhostUserUnix?>? unix,

  /// Configures the VHostUser virtual channel settings for the source backing store.
  final pulumi.Input<bool?>? vc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceVhostUserDbus,
            Map<String, dynamic>
          >(dbus, (value) => value.toMap()),
      'dev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceVhostUserDev,
            Map<String, dynamic>
          >(dev, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceVhostUserFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'nmdm':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceVhostUserNmdm,
            Map<String, dynamic>
          >(nmdm, (value) => value.toMap()),
      'null': ?null_,
      'pipe':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceVhostUserPipe,
            Map<String, dynamic>
          >(pipe, (value) => value.toMap()),
      'pty':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceVhostUserPty,
            Map<String, dynamic>
          >(pty, (value) => value.toMap()),
      'qemuVdAgent':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceVhostUserQemuVdAgent,
            Map<String, dynamic>
          >(qemuVdAgent, (value) => value.toMap()),
      'spicePort':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceVhostUserSpicePort,
            Map<String, dynamic>
          >(spicePort, (value) => value.toMap()),
      'spiceVmc': ?spiceVmc,
      'stdIo': ?stdIo,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceVhostUserTcp,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
      'udp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceVhostUserUdp,
            Map<String, dynamic>
          >(udp, (value) => value.toMap()),
      'unix':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceVhostUserUnix,
            Map<String, dynamic>
          >(unix, (value) => value.toMap()),
      'vc': ?vc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbus: pulumi.decodeOptionalObjectInput(
        map['dbus'],
        DomainDevicesDiskBackingStoreSourceVhostUserDbus.fromMap,
      ),
      dev: pulumi.decodeOptionalObjectInput(
        map['dev'],
        DomainDevicesDiskBackingStoreSourceVhostUserDev.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainDevicesDiskBackingStoreSourceVhostUserFile.fromMap,
      ),
      nmdm: pulumi.decodeOptionalObjectInput(
        map['nmdm'],
        DomainDevicesDiskBackingStoreSourceVhostUserNmdm.fromMap,
      ),
      null_: pulumi.decodeOptionalInput(map['null'], pulumi.decodeBool),
      pipe: pulumi.decodeOptionalObjectInput(
        map['pipe'],
        DomainDevicesDiskBackingStoreSourceVhostUserPipe.fromMap,
      ),
      pty: pulumi.decodeOptionalObjectInput(
        map['pty'],
        DomainDevicesDiskBackingStoreSourceVhostUserPty.fromMap,
      ),
      qemuVdAgent: pulumi.decodeOptionalObjectInput(
        map['qemuVdAgent'],
        DomainDevicesDiskBackingStoreSourceVhostUserQemuVdAgent.fromMap,
      ),
      spicePort: pulumi.decodeOptionalObjectInput(
        map['spicePort'],
        DomainDevicesDiskBackingStoreSourceVhostUserSpicePort.fromMap,
      ),
      spiceVmc: pulumi.decodeOptionalInput(map['spiceVmc'], pulumi.decodeBool),
      stdIo: pulumi.decodeOptionalInput(map['stdIo'], pulumi.decodeBool),
      tcp: pulumi.decodeOptionalObjectInput(
        map['tcp'],
        DomainDevicesDiskBackingStoreSourceVhostUserTcp.fromMap,
      ),
      udp: pulumi.decodeOptionalObjectInput(
        map['udp'],
        DomainDevicesDiskBackingStoreSourceVhostUserUdp.fromMap,
      ),
      unix: pulumi.decodeOptionalObjectInput(
        map['unix'],
        DomainDevicesDiskBackingStoreSourceVhostUserUnix.fromMap,
      ),
      vc: pulumi.decodeOptionalInput(map['vc'], pulumi.decodeBool),
    );
  }
}
