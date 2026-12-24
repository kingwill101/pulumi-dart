// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_backing_store_source_network_auth.dart';
import 'domain_devices_disk_mirror_backing_store_source_network_config.dart';
import 'domain_devices_disk_mirror_backing_store_source_network_host.dart';
import 'domain_devices_disk_mirror_backing_store_source_network_identity.dart';
import 'domain_devices_disk_mirror_backing_store_source_network_initiator.dart';
import 'domain_devices_disk_mirror_backing_store_source_network_known_hosts.dart';
import 'domain_devices_disk_mirror_backing_store_source_network_reconnect.dart';
import 'domain_devices_disk_mirror_backing_store_source_network_snapshot.dart';

class const DomainDevicesDiskMirrorBackingStoreSourceNetwork({
  /// Configures authentication settings for the iSCSI source.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceNetworkAuth?>?
  auth,

  /// Defines configuration settings for the network in the backing store source.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceNetworkConfig?>?
  config,

  /// Configures the hosts within the network settings of the backing store source.
  final pulumi.Input<
    List<DomainDevicesDiskMirrorBackingStoreSourceNetworkHost>?
  >?
  hosts,

  /// Sets the identity parameters for the network connection in the backing store source.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceNetworkIdentity?>?
  identity,

  /// Sets the initiator for the network connection in the backing store source configuration.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceNetworkInitiator?
  >?
  initiator,

  /// Configures the known hosts used for authenticated connections in network storage operations.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceNetworkKnownHosts?
  >?
  knownHosts,

  /// Sets a name for the network block device, facilitating easier identification.
  final pulumi.Input<String?>? name,

  /// Configures the protocol used for network storage access, such as iSCSI or NBD.
  final pulumi.Input<String?>? protocol,

  /// Controls query parameters that may influence the network connection establishment.
  final pulumi.Input<String?>? query,

  /// Configures reconnect behavior for network storage connections, enhancing robustness in case of interruptions.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceNetworkReconnect?
  >?
  reconnect,

  /// Enables snapshot capabilities for the network storage source, allowing for point-in-time volumes.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceNetworkSnapshot?>?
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
            DomainDevicesDiskMirrorBackingStoreSourceNetworkAuth,
            Map<String, dynamic>
          >(auth, (value) => value.toMap()),
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceNetworkConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'hosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskMirrorBackingStoreSourceNetworkHost>,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskMirrorBackingStoreSourceNetworkHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceNetworkIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'initiator':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceNetworkInitiator,
            Map<String, dynamic>
          >(initiator, (value) => value.toMap()),
      'knownHosts':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceNetworkKnownHosts,
            Map<String, dynamic>
          >(knownHosts, (value) => value.toMap()),
      'name': ?name,
      'protocol': ?protocol,
      'query': ?query,
      'reconnect':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceNetworkReconnect,
            Map<String, dynamic>
          >(reconnect, (value) => value.toMap()),
      'snapshot':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceNetworkSnapshot,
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
        DomainDevicesDiskMirrorBackingStoreSourceNetworkAuth.fromMap,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        DomainDevicesDiskMirrorBackingStoreSourceNetworkConfig.fromMap,
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskMirrorBackingStoreSourceNetworkHost.fromMap,
        ),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        DomainDevicesDiskMirrorBackingStoreSourceNetworkIdentity.fromMap,
      ),
      initiator: pulumi.decodeOptionalObjectInput(
        map['initiator'],
        DomainDevicesDiskMirrorBackingStoreSourceNetworkInitiator.fromMap,
      ),
      knownHosts: pulumi.decodeOptionalObjectInput(
        map['knownHosts'],
        DomainDevicesDiskMirrorBackingStoreSourceNetworkKnownHosts.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      reconnect: pulumi.decodeOptionalObjectInput(
        map['reconnect'],
        DomainDevicesDiskMirrorBackingStoreSourceNetworkReconnect.fromMap,
      ),
      snapshot: pulumi.decodeOptionalObjectInput(
        map['snapshot'],
        DomainDevicesDiskMirrorBackingStoreSourceNetworkSnapshot.fromMap,
      ),
      tls: pulumi.decodeOptionalInput(map['tls'], pulumi.decodeString),
      tlsHostname: pulumi.decodeOptionalInput(
        map['tlsHostname'],
        pulumi.decodeString,
      ),
    );
  }
}
