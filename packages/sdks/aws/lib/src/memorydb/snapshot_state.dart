// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_cluster_configuration.dart';

/// Input properties used for looking up and filtering Snapshot resources.
class const SnapshotState({
  /// ARN of the snapshot.
  final pulumi.Input<String?>? arn,

  /// Configuration of the cluster from which the snapshot was taken.
  final pulumi.Input<List<SnapshotClusterConfiguration>?>?
  clusterConfigurations,

  /// Name of the MemoryDB cluster to take a snapshot of.
  final pulumi.Input<String?>? clusterName,

  /// ARN of the KMS key used to encrypt the snapshot at rest.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Name of the snapshot. If omitted, the provider will assign a random, unique name. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether the snapshot is from an automatic backup (`automated`) or was created manually (`manual`).
  final pulumi.Input<String?>? source,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<SnapshotClusterConfiguration>,
            List<Map<String, dynamic>>
          >(
            clusterConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  SnapshotClusterConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clusterName': ?clusterName,
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'region': ?region,
      'source': ?source,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      clusterConfigurations: pulumi.decodeOptionalInput(
        map['clusterConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          SnapshotClusterConfiguration.fromMap,
        ),
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
