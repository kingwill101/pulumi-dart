// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_source_bridge.dart';
import 'domain_devices_interface_source_client.dart';
import 'domain_devices_interface_source_direct.dart';
import 'domain_devices_interface_source_ethernet.dart';
import 'domain_devices_interface_source_hostdev.dart';
import 'domain_devices_interface_source_internal.dart';
import 'domain_devices_interface_source_mcast.dart';
import 'domain_devices_interface_source_network.dart';
import 'domain_devices_interface_source_server.dart';
import 'domain_devices_interface_source_udp.dart';
import 'domain_devices_interface_source_user.dart';
import 'domain_devices_interface_source_vdpa.dart';
import 'domain_devices_interface_source_vds.dart';
import 'domain_devices_interface_source_vhost_user.dart';

class const DomainDevicesInterfaceSource({
  /// Sets the bridge configuration for the network interface, allowing the interface to connect via a bridge.
  final pulumi.Input<DomainDevicesInterfaceSourceBridge?>? bridge,

  /// Configures the client source for the network interface, typically used for user-mode networking.
  final pulumi.Input<DomainDevicesInterfaceSourceClient?>? client,

  /// Configures settings for direct attachment to a physical interface for the network interface.
  final pulumi.Input<DomainDevicesInterfaceSourceDirect?>? direct,

  /// Configures Ethernet settings for the network interface, allowing for low-level network configurations.
  final pulumi.Input<DomainDevicesInterfaceSourceEthernet?>? ethernet,

  /// Configures the settings for a host device used in the network interface configuration.
  final pulumi.Input<DomainDevicesInterfaceSourceHostdev?>? hostdev,

  /// Configures the internal settings for the network interface, typically for non-connected setups.
  final pulumi.Input<DomainDevicesInterfaceSourceInternal?>? internal,

  /// Configures the multicast settings for the network interface, enabling multicast communication.
  final pulumi.Input<DomainDevicesInterfaceSourceMcast?>? mcast,

  /// Specifies network settings for the interface, configuring its connection to a given network.
  final pulumi.Input<DomainDevicesInterfaceSourceNetwork?>? network,

  /// Specifies that the network interface does not connect to any active source, effectively disabling it.
  final pulumi.Input<bool?>? null_,

  /// Configures source settings to connect the network interface to a specific server.
  final pulumi.Input<DomainDevicesInterfaceSourceServer?>? server,

  /// Configures UDP settings for the network interface, allowing for UDP-based communications.
  final pulumi.Input<DomainDevicesInterfaceSourceUdp?>? udp,

  /// Configures user-based settings for the network interface, allowing for user management of the connection.
  final pulumi.Input<DomainDevicesInterfaceSourceUser?>? user,

  /// Configures settings for using a vDPA network device with the interface, enabling specialized network performance.
  final pulumi.Input<DomainDevicesInterfaceSourceVdpa?>? vdpa,

  /// Configures settings for using a vDS network source with the interface, supporting advanced network features.
  final pulumi.Input<DomainDevicesInterfaceSourceVds?>? vds,

  /// Sets configurations for using vhost-user to connect the network interface to a user space application.
  final pulumi.Input<DomainDevicesInterfaceSourceVhostUser?>? vhostUser,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bridge':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceBridge,
            Map<String, dynamic>
          >(bridge, (value) => value.toMap()),
      'client':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceClient,
            Map<String, dynamic>
          >(client, (value) => value.toMap()),
      'direct':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceDirect,
            Map<String, dynamic>
          >(direct, (value) => value.toMap()),
      'ethernet':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceEthernet,
            Map<String, dynamic>
          >(ethernet, (value) => value.toMap()),
      'hostdev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceHostdev,
            Map<String, dynamic>
          >(hostdev, (value) => value.toMap()),
      'internal':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceInternal,
            Map<String, dynamic>
          >(internal, (value) => value.toMap()),
      'mcast':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceMcast,
            Map<String, dynamic>
          >(mcast, (value) => value.toMap()),
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'null': ?null_,
      'server':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceServer,
            Map<String, dynamic>
          >(server, (value) => value.toMap()),
      'udp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceUdp,
            Map<String, dynamic>
          >(udp, (value) => value.toMap()),
      'user':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceUser,
            Map<String, dynamic>
          >(user, (value) => value.toMap()),
      'vdpa':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVdpa,
            Map<String, dynamic>
          >(vdpa, (value) => value.toMap()),
      'vds':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVds,
            Map<String, dynamic>
          >(vds, (value) => value.toMap()),
      'vhostUser':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUser,
            Map<String, dynamic>
          >(vhostUser, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bridge: pulumi.decodeOptionalObjectInput(
        map['bridge'],
        DomainDevicesInterfaceSourceBridge.fromMap,
      ),
      client: pulumi.decodeOptionalObjectInput(
        map['client'],
        DomainDevicesInterfaceSourceClient.fromMap,
      ),
      direct: pulumi.decodeOptionalObjectInput(
        map['direct'],
        DomainDevicesInterfaceSourceDirect.fromMap,
      ),
      ethernet: pulumi.decodeOptionalObjectInput(
        map['ethernet'],
        DomainDevicesInterfaceSourceEthernet.fromMap,
      ),
      hostdev: pulumi.decodeOptionalObjectInput(
        map['hostdev'],
        DomainDevicesInterfaceSourceHostdev.fromMap,
      ),
      internal: pulumi.decodeOptionalObjectInput(
        map['internal'],
        DomainDevicesInterfaceSourceInternal.fromMap,
      ),
      mcast: pulumi.decodeOptionalObjectInput(
        map['mcast'],
        DomainDevicesInterfaceSourceMcast.fromMap,
      ),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        DomainDevicesInterfaceSourceNetwork.fromMap,
      ),
      null_: pulumi.decodeOptionalInput(map['null'], pulumi.decodeBool),
      server: pulumi.decodeOptionalObjectInput(
        map['server'],
        DomainDevicesInterfaceSourceServer.fromMap,
      ),
      udp: pulumi.decodeOptionalObjectInput(
        map['udp'],
        DomainDevicesInterfaceSourceUdp.fromMap,
      ),
      user: pulumi.decodeOptionalObjectInput(
        map['user'],
        DomainDevicesInterfaceSourceUser.fromMap,
      ),
      vdpa: pulumi.decodeOptionalObjectInput(
        map['vdpa'],
        DomainDevicesInterfaceSourceVdpa.fromMap,
      ),
      vds: pulumi.decodeOptionalObjectInput(
        map['vds'],
        DomainDevicesInterfaceSourceVds.fromMap,
      ),
      vhostUser: pulumi.decodeOptionalObjectInput(
        map['vhostUser'],
        DomainDevicesInterfaceSourceVhostUser.fromMap,
      ),
    );
  }
}
