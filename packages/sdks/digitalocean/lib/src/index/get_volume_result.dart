// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVolume.
class const GetVolumeResult({
  /// Text describing a block storage volume.
  final String? description,

  /// A list of associated Droplet ids.
  final List<int>? dropletIds,

  /// Filesystem label currently in-use on the block storage volume.
  final String? filesystemLabel,

  /// Filesystem type currently in-use on the block storage volume.
  final String? filesystemType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,

  /// The size of the block storage volume in GiB.
  final int? size,

  /// A list of the tags associated to the Volume.
  final List<String>? tags,

  /// The uniform resource name for the storage volume.
  final String? urn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'dropletIds': ?dropletIds,
      'filesystemLabel': ?filesystemLabel,
      'filesystemType': ?filesystemType,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'size': ?size,
      'tags': ?tags,
      'urn': ?urn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dropletIds: pulumi.decodeOptional(
        map['dropletIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      filesystemLabel: pulumi.decodeOptional(
        map['filesystemLabel'],
        pulumi.decodeString,
      ),
      filesystemType: pulumi.decodeOptional(
        map['filesystemType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      urn: pulumi.decodeOptional(map['urn'], pulumi.decodeString),
    );
  }
}
