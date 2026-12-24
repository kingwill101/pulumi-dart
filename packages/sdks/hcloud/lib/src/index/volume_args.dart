// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_volume_volume_args_doc}
/// The set of arguments for Volume.
/// {@endtemplate}
/// {@macro pulumi_index_volume_volume_args_doc}
class const VolumeArgs({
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

  /// The location name of the volume to create, not allowed if serverId argument is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final pulumi.Input<String?>? location,

  /// Name of the volume to create (must be unique per project).
  final pulumi.Input<String?>? name,

  /// Server to attach the Volume to, not allowed if location argument is passed.
  final pulumi.Input<int?>? serverId,

  /// Size of the volume (in GB).
  required final pulumi.Input<int> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automount': ?automount,
      'deleteProtection': ?deleteProtection,
      'format': ?format,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'serverId': ?serverId,
      'size': size,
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serverId: pulumi.decodeOptionalInput(map['serverId'], pulumi.decodeInt),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
    );
  }
}
