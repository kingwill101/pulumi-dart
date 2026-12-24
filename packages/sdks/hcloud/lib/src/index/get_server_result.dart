// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_server_network.dart';

/// Result data returned by getServer.
class const GetServerResult({
  /// (string) The backup window of the server, if enabled.
  final String? backupWindow,

  /// (bool) Whether backups are enabled.
  final bool? backups,

  /// (string, deprecated) The datacenter name. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-datacenters-are-there) for more details about datacenters.
  final String? datacenter,

  /// (bool) Whether delete protection is enabled.
  final bool? deleteProtection,

  /// (Optional, list) Firewall IDs the server is attached to.
  final List<int>? firewallIds,

  /// (int) Unique ID of the server.
  final int? id,

  /// (string) Name or ID of the image the server was created from.
  final String? image,

  /// (string) The IPv4 address.
  final String? ipv4Address,

  /// (string) The first IPv6 address of the assigned network.
  final String? ipv6Address,

  /// (string) The IPv6 network.
  final String? ipv6Network,

  /// (string) ID or Name of the mounted ISO image. Architecture of ISO must equal the server (type) architecture.
  final String? iso,

  /// (map) User-defined labels (key-value pairs)
  final Map<String, String>? labels,

  /// (string) The location name. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final String? location,

  /// (string) Name of the server.
  final String? name,

  /// (map) Private Network the server is attached to.
  final List<GetServerNetwork>? networks,

  /// (Optional, string) Placement Group ID the server is assigned to.
  final int? placementGroupId,

  /// (int) The size of the primary disk in GB.
  final int? primaryDiskSize,

  /// (bool) Whether rebuild protection is enabled.
  final bool? rebuildProtection,
  final String? rescue,
  final String? selector,

  /// (string) Name of the server type.
  final String? serverType,

  /// (string) The status of the server.
  final String? status,
  final String? withSelector,
  final List<String>? withStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupWindow': ?backupWindow,
      'backups': ?backups,
      'datacenter': ?datacenter,
      'deleteProtection': ?deleteProtection,
      'firewallIds': ?firewallIds,
      'id': ?id,
      'image': ?image,
      'ipv4Address': ?ipv4Address,
      'ipv6Address': ?ipv6Address,
      'ipv6Network': ?ipv6Network,
      'iso': ?iso,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'networks': ?switch (networks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServerNetwork, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'placementGroupId': ?placementGroupId,
      'primaryDiskSize': ?primaryDiskSize,
      'rebuildProtection': ?rebuildProtection,
      'rescue': ?rescue,
      'selector': ?selector,
      'serverType': ?serverType,
      'status': ?status,
      'withSelector': ?withSelector,
      'withStatuses': ?withStatuses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupWindow: pulumi.decodeOptional(
        map['backupWindow'],
        pulumi.decodeString,
      ),
      backups: pulumi.decodeOptional(map['backups'], pulumi.decodeBool),
      datacenter: pulumi.decodeOptional(map['datacenter'], pulumi.decodeString),
      deleteProtection: pulumi.decodeOptional(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      firewallIds: pulumi.decodeOptional(
        map['firewallIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      image: pulumi.decodeOptional(map['image'], pulumi.decodeString),
      ipv4Address: pulumi.decodeOptional(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeOptional(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
      ipv6Network: pulumi.decodeOptional(
        map['ipv6Network'],
        pulumi.decodeString,
      ),
      iso: pulumi.decodeOptional(map['iso'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptional(
        map['networks'],
        (value) => pulumi.decodeObjectList(value, GetServerNetwork.fromMap),
      ),
      placementGroupId: pulumi.decodeOptional(
        map['placementGroupId'],
        pulumi.decodeInt,
      ),
      primaryDiskSize: pulumi.decodeOptional(
        map['primaryDiskSize'],
        pulumi.decodeInt,
      ),
      rebuildProtection: pulumi.decodeOptional(
        map['rebuildProtection'],
        pulumi.decodeBool,
      ),
      rescue: pulumi.decodeOptional(map['rescue'], pulumi.decodeString),
      selector: pulumi.decodeOptional(map['selector'], pulumi.decodeString),
      serverType: pulumi.decodeOptional(map['serverType'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
      withStatuses: pulumi.decodeOptional(
        map['withStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
