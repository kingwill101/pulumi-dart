// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDroplet.
class const GetDropletResult({
  /// Whether backups are enabled.
  final bool? backups,
  final String? createdAt,

  /// The size of the Droplets disk in GB.
  final int? disk,
  final bool? gpu,

  /// The GPU partition mode the Droplet was created with. Note that read-back of this value from the DigitalOcean API is not yet available, so it is currently empty.
  final String? gpuPartitionMode,

  /// The ID of the Droplet.
  final int? id,

  /// The Droplet image ID or slug.
  final String? image,

  /// The Droplets public IPv4 address
  final String? ipv4Address,

  /// The Droplets private IPv4 address
  final String? ipv4AddressPrivate,

  /// Whether IPv6 is enabled.
  final bool? ipv6,

  /// The Droplets public IPv6 address
  final String? ipv6Address,

  /// The Droplets private IPv6 address
  final String? ipv6AddressPrivate,

  /// Whether the Droplet is locked.
  final bool? locked,

  /// The amount of the Droplets memory in MB.
  final int? memory,

  /// Whether monitoring agent is installed.
  final bool? monitoring,
  final String? name,

  /// Droplet hourly price.
  final double? priceHourly,

  /// Droplet monthly price.
  final double? priceMonthly,

  /// Whether private networks are enabled.
  final bool? privateNetworking,

  /// The region the Droplet is running in.
  final String? region,

  /// The unique slug that identifies the type of Droplet.
  final String? size,

  /// The status of the Droplet.
  final String? status,
  final String? tag,

  /// A list of the tags associated to the Droplet.
  final List<String>? tags,

  /// The uniform resource name of the Droplet
  final String? urn,

  /// The number of the Droplets virtual CPUs.
  final int? vcpus,

  /// List of the IDs of each volumes attached to the Droplet.
  final List<String>? volumeIds,

  /// The ID of the VPC where the Droplet is located.
  final String? vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backups': ?backups,
      'createdAt': ?createdAt,
      'disk': ?disk,
      'gpu': ?gpu,
      'gpuPartitionMode': ?gpuPartitionMode,
      'id': ?id,
      'image': ?image,
      'ipv4Address': ?ipv4Address,
      'ipv4AddressPrivate': ?ipv4AddressPrivate,
      'ipv6': ?ipv6,
      'ipv6Address': ?ipv6Address,
      'ipv6AddressPrivate': ?ipv6AddressPrivate,
      'locked': ?locked,
      'memory': ?memory,
      'monitoring': ?monitoring,
      'name': ?name,
      'priceHourly': ?priceHourly,
      'priceMonthly': ?priceMonthly,
      'privateNetworking': ?privateNetworking,
      'region': ?region,
      'size': ?size,
      'status': ?status,
      'tag': ?tag,
      'tags': ?tags,
      'urn': ?urn,
      'vcpus': ?vcpus,
      'volumeIds': ?volumeIds,
      'vpcUuid': ?vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backups: pulumi.decodeOptional(map['backups'], pulumi.decodeBool),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      disk: pulumi.decodeOptional(map['disk'], pulumi.decodeInt),
      gpu: pulumi.decodeOptional(map['gpu'], pulumi.decodeBool),
      gpuPartitionMode: pulumi.decodeOptional(
        map['gpuPartitionMode'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      image: pulumi.decodeOptional(map['image'], pulumi.decodeString),
      ipv4Address: pulumi.decodeOptional(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      ipv4AddressPrivate: pulumi.decodeOptional(
        map['ipv4AddressPrivate'],
        pulumi.decodeString,
      ),
      ipv6: pulumi.decodeOptional(map['ipv6'], pulumi.decodeBool),
      ipv6Address: pulumi.decodeOptional(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
      ipv6AddressPrivate: pulumi.decodeOptional(
        map['ipv6AddressPrivate'],
        pulumi.decodeString,
      ),
      locked: pulumi.decodeOptional(map['locked'], pulumi.decodeBool),
      memory: pulumi.decodeOptional(map['memory'], pulumi.decodeInt),
      monitoring: pulumi.decodeOptional(map['monitoring'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priceHourly: pulumi.decodeOptional(
        map['priceHourly'],
        pulumi.decodeNumber,
      ),
      priceMonthly: pulumi.decodeOptional(
        map['priceMonthly'],
        pulumi.decodeNumber,
      ),
      privateNetworking: pulumi.decodeOptional(
        map['privateNetworking'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tag: pulumi.decodeOptional(map['tag'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      urn: pulumi.decodeOptional(map['urn'], pulumi.decodeString),
      vcpus: pulumi.decodeOptional(map['vcpus'], pulumi.decodeInt),
      volumeIds: pulumi.decodeOptional(
        map['volumeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcUuid: pulumi.decodeOptional(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
