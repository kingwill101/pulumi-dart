// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Volume resources.
class const VolumeState({
  /// Automount the volume upon attaching it (server_id must be provided).
  final pulumi.Input<bool?>? automount,

  /// Enable or disable delete protection. See "Delete Protection" in the Provider Docs for details.
  ///
  /// **Note:** When you want to attach multiple volumes to a server, please use the `hcloud.VolumeAttachment` resource and the `location` argument instead of the `serverId` argument.
  final pulumi.Input<bool?>? deleteProtection,

  /// Format volume after creation. `xfs` or `ext4`
  final pulumi.Input<String?>? format,

  /// User-defined labels (key-value pairs).
  final pulumi.Input<Map<String, String>?>? labels,

  /// (string) Device path on the file system for the Volume.
  final pulumi.Input<String?>? linuxDevice,

  /// The location name of the volume to create, not allowed if serverId argument is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final pulumi.Input<String?>? location,

  /// Name of the volume to create (must be unique per project).
  final pulumi.Input<String?>? name,

  /// Server to attach the Volume to, not allowed if location argument is passed.
  final pulumi.Input<int?>? serverId,

  /// Size of the volume (in GB).
  final pulumi.Input<int?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automount': ?automount,
      'deleteProtection': ?deleteProtection,
      'format': ?format,
      'labels': ?labels,
      'linuxDevice': ?linuxDevice,
      'location': ?location,
      'name': ?name,
      'serverId': ?serverId,
      'size': ?size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automount: pulumi.decodeOptionalInput(
        map['automount'],
        pulumi.decodeBool,
      ),
      deleteProtection: pulumi.decodeOptionalInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      linuxDevice: pulumi.decodeOptionalInput(
        map['linuxDevice'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serverId: pulumi.decodeOptionalInput(map['serverId'], pulumi.decodeInt),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
    );
  }
}
