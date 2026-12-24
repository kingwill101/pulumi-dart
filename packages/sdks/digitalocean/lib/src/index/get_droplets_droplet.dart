// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDropletsDroplet({
  /// Whether backups are enabled.
  required final pulumi.Input<bool> backups,

  /// the creation date for the Droplet
  required final pulumi.Input<String> createdAt,

  /// The size of the Droplet's disk in GB.
  required final pulumi.Input<int> disk,

  /// the GPU partition mode the Droplet was created with
  required final pulumi.Input<String> gpuPartitionMode,

  /// The ID of the Droplet.
  required final pulumi.Input<int> id,

  /// The Droplet image ID or slug.
  required final pulumi.Input<String> image,

  /// The Droplet's public IPv4 address
  required final pulumi.Input<String> ipv4Address,

  /// The Droplet's private IPv4 address
  required final pulumi.Input<String> ipv4AddressPrivate,

  /// Whether IPv6 is enabled.
  required final pulumi.Input<bool> ipv6,

  /// The Droplet's public IPv6 address
  required final pulumi.Input<String> ipv6Address,

  /// The Droplet's private IPv6 address
  required final pulumi.Input<String> ipv6AddressPrivate,

  /// Whether the Droplet is locked.
  required final pulumi.Input<bool> locked,

  /// The amount of the Droplet's memory in MB.
  required final pulumi.Input<int> memory,

  /// Whether monitoring agent is installed.
  required final pulumi.Input<bool> monitoring,

  /// name of the Droplet
  required final pulumi.Input<String> name,

  /// Droplet hourly price.
  required final pulumi.Input<double> priceHourly,

  /// Droplet monthly price.
  required final pulumi.Input<double> priceMonthly,

  /// Whether private networks are enabled.
  required final pulumi.Input<bool> privateNetworking,

  /// The region the Droplet is running in.
  required final pulumi.Input<String> region,

  /// The unique slug that identifies the type of Droplet.
  required final pulumi.Input<String> size,

  /// The status of the Droplet.
  required final pulumi.Input<String> status,

  /// A list of the tags associated to the Droplet.
  required final pulumi.Input<List<String>> tags,

  /// The uniform resource name of the Droplet
  required final pulumi.Input<String> urn,

  /// The number of the Droplet's virtual CPUs.
  required final pulumi.Input<int> vcpus,

  /// List of the IDs of each volumes attached to the Droplet.
  required final pulumi.Input<List<String>> volumeIds,

  /// The ID of the VPC where the Droplet is located.
  required final pulumi.Input<String> vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backups': backups,
      'createdAt': createdAt,
      'disk': disk,
      'gpuPartitionMode': gpuPartitionMode,
      'id': id,
      'image': image,
      'ipv4Address': ipv4Address,
      'ipv4AddressPrivate': ipv4AddressPrivate,
      'ipv6': ipv6,
      'ipv6Address': ipv6Address,
      'ipv6AddressPrivate': ipv6AddressPrivate,
      'locked': locked,
      'memory': memory,
      'monitoring': monitoring,
      'name': name,
      'priceHourly': priceHourly,
      'priceMonthly': priceMonthly,
      'privateNetworking': privateNetworking,
      'region': region,
      'size': size,
      'status': status,
      'tags': tags,
      'urn': urn,
      'vcpus': vcpus,
      'volumeIds': volumeIds,
      'vpcUuid': vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backups: pulumi.decodeInput(map['backups'], pulumi.decodeBool),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      disk: pulumi.decodeInput(map['disk'], pulumi.decodeInt),
      gpuPartitionMode: pulumi.decodeInput(
        map['gpuPartitionMode'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      ipv4Address: pulumi.decodeInput(map['ipv4Address'], pulumi.decodeString),
      ipv4AddressPrivate: pulumi.decodeInput(
        map['ipv4AddressPrivate'],
        pulumi.decodeString,
      ),
      ipv6: pulumi.decodeInput(map['ipv6'], pulumi.decodeBool),
      ipv6Address: pulumi.decodeInput(map['ipv6Address'], pulumi.decodeString),
      ipv6AddressPrivate: pulumi.decodeInput(
        map['ipv6AddressPrivate'],
        pulumi.decodeString,
      ),
      locked: pulumi.decodeInput(map['locked'], pulumi.decodeBool),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeInt),
      monitoring: pulumi.decodeInput(map['monitoring'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priceHourly: pulumi.decodeInput(map['priceHourly'], pulumi.decodeNumber),
      priceMonthly: pulumi.decodeInput(
        map['priceMonthly'],
        pulumi.decodeNumber,
      ),
      privateNetworking: pulumi.decodeInput(
        map['privateNetworking'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      urn: pulumi.decodeInput(map['urn'], pulumi.decodeString),
      vcpus: pulumi.decodeInput(map['vcpus'], pulumi.decodeInt),
      volumeIds: pulumi.decodeInput(
        map['volumeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcUuid: pulumi.decodeInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
