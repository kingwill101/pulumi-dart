// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_backing_store_source_network_auth.dart';
import 'domain_devices_disk_backing_store_source_network_config.dart';
import 'domain_devices_disk_backing_store_source_network_host.dart';
import 'domain_devices_disk_backing_store_source_network_identity.dart';
import 'domain_devices_disk_backing_store_source_network_initiator.dart';
import 'domain_devices_disk_backing_store_source_network_known_hosts.dart';
import 'domain_devices_disk_backing_store_source_network_reconnect.dart';
import 'domain_devices_disk_backing_store_source_network_snapshot.dart';

class const DomainDevicesDiskBackingStoreSourceNetwork({
  /// Configures authentication settings for the iSCSI source.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceNetworkAuth?>? auth,

  /// Defines configuration settings for the network in the backing store source.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceNetworkConfig?>? config,

  /// Configures the hosts within the network settings of the backing store source.
  final pulumi.Input<List<DomainDevicesDiskBackingStoreSourceNetworkHost>?>?
  hosts,

  /// Sets the identity parameters for the network connection in the backing store source.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceNetworkIdentity?>?
  identity,

  /// Sets the initiator for the network connection in the backing store source configuration.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceNetworkInitiator?>?
  initiator,

  /// Configures the known hosts used for authenticated connections in network storage operations.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceNetworkKnownHosts?>?
  knownHosts,

  /// Sets a name for the network block device, facilitating easier identification.
  final pulumi.Input<String?>? name,

  /// Configures the protocol used for network storage access, such as iSCSI or NBD.
  final pulumi.Input<String?>? protocol,

  /// Controls query parameters that may influence the network connection establishment.
  final pulumi.Input<String?>? query,

  /// Configures reconnect behavior for network storage connections, enhancing robustness in case of interruptions.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceNetworkReconnect?>?
  reconnect,

  /// Enables snapshot capabilities for the network storage source, allowing for point-in-time volumes.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceNetworkSnapshot?>?
  snapshot,

  /// Controls whether TLS is used for secure connections to the network storage.
  final pulumi.Input<String?>? tls,

  /// Sets the expected hostname for the TLS certificate validation during secure network access.
  final pulumi.Input<String?>? tlsHostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auth':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceNetworkAuth,
            Map<String, dynamic>
          >(auth, (value) => value.toMap()),
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceNetworkConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'hosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskBackingStoreSourceNetworkHost>,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskBackingStoreSourceNetworkHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceNetworkIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'initiator':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceNetworkInitiator,
            Map<String, dynamic>
          >(initiator, (value) => value.toMap()),
      'knownHosts':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceNetworkKnownHosts,
            Map<String, dynamic>
          >(knownHosts, (value) => value.toMap()),
      'name': ?name,
      'protocol': ?protocol,
      'query': ?query,
      'reconnect':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceNetworkReconnect,
            Map<String, dynamic>
          >(reconnect, (value) => value.toMap()),
      'snapshot':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceNetworkSnapshot,
            Map<String, dynamic>
          >(snapshot, (value) => value.toMap()),
      'tls': ?tls,
      'tlsHostname': ?tlsHostname,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeOptionalObjectInput(
        map['auth'],
        DomainDevicesDiskBackingStoreSourceNetworkAuth.fromMap,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        DomainDevicesDiskBackingStoreSourceNetworkConfig.fromMap,
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskBackingStoreSourceNetworkHost.fromMap,
        ),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        DomainDevicesDiskBackingStoreSourceNetworkIdentity.fromMap,
      ),
      initiator: pulumi.decodeOptionalObjectInput(
        map['initiator'],
        DomainDevicesDiskBackingStoreSourceNetworkInitiator.fromMap,
      ),
      knownHosts: pulumi.decodeOptionalObjectInput(
        map['knownHosts'],
        DomainDevicesDiskBackingStoreSourceNetworkKnownHosts.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      reconnect: pulumi.decodeOptionalObjectInput(
        map['reconnect'],
        DomainDevicesDiskBackingStoreSourceNetworkReconnect.fromMap,
      ),
      snapshot: pulumi.decodeOptionalObjectInput(
        map['snapshot'],
        DomainDevicesDiskBackingStoreSourceNetworkSnapshot.fromMap,
      ),
      tls: pulumi.decodeOptionalInput(map['tls'], pulumi.decodeString),
      tlsHostname: pulumi.decodeOptionalInput(
        map['tlsHostname'],
        pulumi.decodeString,
      ),
    );
  }
}
