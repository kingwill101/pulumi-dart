// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeCluster({
  /// Availability of the volume. Can be `active` (default), `pause`, or `drain`.
  final pulumi.Input<String?>? availability,

  /// Cluster Volume group
  final pulumi.Input<String?>? group,

  /// The ID of the cluster volume.
  final pulumi.Input<String?>? id,

  /// Minimum size of the Cluster Volume in human readable memory bytes (like 128MiB, 2GiB, etc). Must be in format of KiB, MiB, Gib, Tib or PiB.
  final pulumi.Input<String?>? limitBytes,

  /// Maximum size of the Cluster Volume in human readable memory bytes (like 128MiB, 2GiB, etc). Must be in format of KiB, MiB, Gib, Tib or PiB.
  final pulumi.Input<String?>? requiredBytes,

  /// The scope of the volume. Can be `single` (default) or `multi`.
  final pulumi.Input<String?>? scope,

  /// The sharing mode. Can be `none` (default), `readonly`, `onewriter` or `all`.
  final pulumi.Input<String?>? sharing,

  /// A topology that the Cluster Volume would be preferred in
  final pulumi.Input<String?>? topologyPreferred,

  /// A topology that the Cluster Volume must be accessible from
  final pulumi.Input<String?>? topologyRequired,

  /// Cluster Volume access type. Can be `mount` or `block` (default).
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availability': ?availability,
      'group': ?group,
      'id': ?id,
      'limitBytes': ?limitBytes,
      'requiredBytes': ?requiredBytes,
      'scope': ?scope,
      'sharing': ?sharing,
      'topologyPreferred': ?topologyPreferred,
      'topologyRequired': ?topologyRequired,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availability: pulumi.decodeOptionalInput(
        map['availability'],
        pulumi.decodeString,
      ),
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      limitBytes: pulumi.decodeOptionalInput(
        map['limitBytes'],
        pulumi.decodeString,
      ),
      requiredBytes: pulumi.decodeOptionalInput(
        map['requiredBytes'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      sharing: pulumi.decodeOptionalInput(map['sharing'], pulumi.decodeString),
      topologyPreferred: pulumi.decodeOptionalInput(
        map['topologyPreferred'],
        pulumi.decodeString,
      ),
      topologyRequired: pulumi.decodeOptionalInput(
        map['topologyRequired'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
