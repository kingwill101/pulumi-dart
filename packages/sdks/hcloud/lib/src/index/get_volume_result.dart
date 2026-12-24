// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVolume.
class const GetVolumeResult({
  /// (bool) Whether delete protection is enabled.
  final bool? deleteProtection,

  /// (int) Unique ID of the volume.
  final int? id,

  /// (map) User-defined labels (key-value pairs).
  final Map<String, String>? labels,

  /// (string) Device path on the file system for the Volume.
  final String? linuxDevice,

  /// (string) The location name. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final String? location,

  /// (string) Name of the volume.
  final String? name,
  final String? selector,

  /// (Optional, int) Server ID the volume is attached to
  final int? serverId,

  /// (int) Size of the volume.
  final int? size,
  final String? withSelector,
  final List<String>? withStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteProtection': ?deleteProtection,
      'id': ?id,
      'labels': ?labels,
      'linuxDevice': ?linuxDevice,
      'location': ?location,
      'name': ?name,
      'selector': ?selector,
      'serverId': ?serverId,
      'size': ?size,
      'withSelector': ?withSelector,
      'withStatuses': ?withStatuses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteProtection: pulumi.decodeOptional(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      linuxDevice: pulumi.decodeOptional(
        map['linuxDevice'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      selector: pulumi.decodeOptional(map['selector'], pulumi.decodeString),
      serverId: pulumi.decodeOptional(map['serverId'], pulumi.decodeInt),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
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
