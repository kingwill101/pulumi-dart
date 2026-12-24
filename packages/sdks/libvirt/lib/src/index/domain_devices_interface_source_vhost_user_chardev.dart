// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_source_vhost_user_chardev_dbus.dart';
import 'domain_devices_interface_source_vhost_user_chardev_dev.dart';
import 'domain_devices_interface_source_vhost_user_chardev_file.dart';
import 'domain_devices_interface_source_vhost_user_chardev_nmdm.dart';
import 'domain_devices_interface_source_vhost_user_chardev_pipe.dart';
import 'domain_devices_interface_source_vhost_user_chardev_pty.dart';
import 'domain_devices_interface_source_vhost_user_chardev_qemu_vd_agent.dart';
import 'domain_devices_interface_source_vhost_user_chardev_spice_port.dart';
import 'domain_devices_interface_source_vhost_user_chardev_tcp.dart';
import 'domain_devices_interface_source_vhost_user_chardev_udp.dart';
import 'domain_devices_interface_source_vhost_user_chardev_unix.dart';

class const DomainDevicesInterfaceSourceVhostUserChardev({
  /// Configures the DBus source for the EGD backend.
  final pulumi.Input<DomainDevicesInterfaceSourceVhostUserChardevDbus?>? dbus,

  /// Defines the device path for the source of the EGD backend.
  final pulumi.Input<DomainDevicesInterfaceSourceVhostUserChardevDev?>? dev,

  /// Defines a file source for the RNG EGD backend.
  final pulumi.Input<DomainDevicesInterfaceSourceVhostUserChardevFile?>? file,

  /// Configures the NMDM (null modem) device source for the EGD backend.
  final pulumi.Input<DomainDevicesInterfaceSourceVhostUserChardevNmdm?>? nmdm,

  /// Configures a null source for the EGD backend.
  final pulumi.Input<bool?>? null_,

  /// Defines a pipe source for the EGD backend.
  final pulumi.Input<DomainDevicesInterfaceSourceVhostUserChardevPipe?>? pipe,

  /// Defines a pseudo-terminal (PTY) source for the EGD backend.
  final pulumi.Input<DomainDevicesInterfaceSourceVhostUserChardevPty?>? pty,
  final pulumi.Input<DomainDevicesInterfaceSourceVhostUserChardevQemuVdAgent?>?
  qemuVdAgent,

  /// Configures the SPICE port settings for the random number generator backend.
  final pulumi.Input<DomainDevicesInterfaceSourceVhostUserChardevSpicePort?>?
  spicePort,

  /// Configures the SPICE VMC settings for the random number generator backend.
  final pulumi.Input<bool?>? spiceVmc,

  /// Configures standard input/output settings for the random number generator backend.
  final pulumi.Input<bool?>? stdIo,

  /// Configures TCP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesInterfaceSourceVhostUserChardevTcp?>? tcp,

  /// Configures UDP settings for the random number generator backend.
  final pulumi.Input<DomainDevicesInterfaceSourceVhostUserChardevUdp?>? udp,

  /// Configures UNIX domain socket settings for the random number generator backend.
  final pulumi.Input<DomainDevicesInterfaceSourceVhostUserChardevUnix?>? unix,

  /// Configures settings for the virtual console connection in the random number generator backend.
  final pulumi.Input<bool?>? vc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardevDbus,
            Map<String, dynamic>
          >(dbus, (value) => value.toMap()),
      'dev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardevDev,
            Map<String, dynamic>
          >(dev, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardevFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'nmdm':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardevNmdm,
            Map<String, dynamic>
          >(nmdm, (value) => value.toMap()),
      'null': ?null_,
      'pipe':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardevPipe,
            Map<String, dynamic>
          >(pipe, (value) => value.toMap()),
      'pty':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardevPty,
            Map<String, dynamic>
          >(pty, (value) => value.toMap()),
      'qemuVdAgent':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardevQemuVdAgent,
            Map<String, dynamic>
          >(qemuVdAgent, (value) => value.toMap()),
      'spicePort':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardevSpicePort,
            Map<String, dynamic>
          >(spicePort, (value) => value.toMap()),
      'spiceVmc': ?spiceVmc,
      'stdIo': ?stdIo,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardevTcp,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
      'udp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardevUdp,
            Map<String, dynamic>
          >(udp, (value) => value.toMap()),
      'unix':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardevUnix,
            Map<String, dynamic>
          >(unix, (value) => value.toMap()),
      'vc': ?vc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbus: pulumi.decodeOptionalObjectInput(
        map['dbus'],
        DomainDevicesInterfaceSourceVhostUserChardevDbus.fromMap,
      ),
      dev: pulumi.decodeOptionalObjectInput(
        map['dev'],
        DomainDevicesInterfaceSourceVhostUserChardevDev.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainDevicesInterfaceSourceVhostUserChardevFile.fromMap,
      ),
      nmdm: pulumi.decodeOptionalObjectInput(
        map['nmdm'],
        DomainDevicesInterfaceSourceVhostUserChardevNmdm.fromMap,
      ),
      null_: pulumi.decodeOptionalInput(map['null'], pulumi.decodeBool),
      pipe: pulumi.decodeOptionalObjectInput(
        map['pipe'],
        DomainDevicesInterfaceSourceVhostUserChardevPipe.fromMap,
      ),
      pty: pulumi.decodeOptionalObjectInput(
        map['pty'],
        DomainDevicesInterfaceSourceVhostUserChardevPty.fromMap,
      ),
      qemuVdAgent: pulumi.decodeOptionalObjectInput(
        map['qemuVdAgent'],
        DomainDevicesInterfaceSourceVhostUserChardevQemuVdAgent.fromMap,
      ),
      spicePort: pulumi.decodeOptionalObjectInput(
        map['spicePort'],
        DomainDevicesInterfaceSourceVhostUserChardevSpicePort.fromMap,
      ),
      spiceVmc: pulumi.decodeOptionalInput(map['spiceVmc'], pulumi.decodeBool),
      stdIo: pulumi.decodeOptionalInput(map['stdIo'], pulumi.decodeBool),
      tcp: pulumi.decodeOptionalObjectInput(
        map['tcp'],
        DomainDevicesInterfaceSourceVhostUserChardevTcp.fromMap,
      ),
      udp: pulumi.decodeOptionalObjectInput(
        map['udp'],
        DomainDevicesInterfaceSourceVhostUserChardevUdp.fromMap,
      ),
      unix: pulumi.decodeOptionalObjectInput(
        map['unix'],
        DomainDevicesInterfaceSourceVhostUserChardevUnix.fromMap,
      ),
      vc: pulumi.decodeOptionalInput(map['vc'], pulumi.decodeBool),
    );
  }
}
