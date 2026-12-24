// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_replication_destination_volume_parameters_tiering_policy.dart';

class const VolumeReplicationDestinationVolumeParameters({
  /// Description for the destination volume.
  final pulumi.Input<String?>? description,

  /// Share name for destination volume. If not specified, name of source volume's share name will be used.
  final pulumi.Input<String?>? shareName,

  /// Name of an existing storage pool for the destination volume with format: `projects/{{project}}/locations/{{location}}/storagePools/{{poolId}}`
  required final pulumi.Input<String> storagePool,

  /// Tiering policy for the volume.
  /// Structure is documented below.
  final pulumi.Input<
    VolumeReplicationDestinationVolumeParametersTieringPolicy?
  >?
  tieringPolicy,

  /// Name for the destination volume to be created. If not specified, the name of the source volume will be used.
  final pulumi.Input<String?>? volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'shareName': ?shareName,
      'storagePool': storagePool,
      'tieringPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeReplicationDestinationVolumeParametersTieringPolicy,
            Map<String, dynamic>
          >(tieringPolicy, (value) => value.toMap()),
      'volumeId': ?volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeOptionalInput(
        map['shareName'],
        pulumi.decodeString,
      ),
      storagePool: pulumi.decodeInput(map['storagePool'], pulumi.decodeString),
      tieringPolicy: pulumi.decodeOptionalObjectInput(
        map['tieringPolicy'],
        VolumeReplicationDestinationVolumeParametersTieringPolicy.fromMap,
      ),
      volumeId: pulumi.decodeOptionalInput(
        map['volumeId'],
        pulumi.decodeString,
      ),
    );
  }
}
