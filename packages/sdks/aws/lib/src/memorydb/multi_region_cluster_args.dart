// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multi_region_cluster_timeouts.dart';

/// {@template pulumi_memorydb_multi_region_cluster_multi_region_cluster_args_doc}
/// The set of arguments for MultiRegionCluster.
/// {@endtemplate}
/// {@macro pulumi_memorydb_multi_region_cluster_multi_region_cluster_args_doc}
class const MultiRegionClusterArgs({
  /// Description for the multi-region cluster.
  final pulumi.Input<String?>? description,

  /// Name of the engine to be used for the multi-region cluster. Valid values are `redis` and `valkey`.
  final pulumi.Input<String?>? engine,

  /// Version of the engine to be used for the multi-region cluster. Downgrades are not supported.
  final pulumi.Input<String?>? engineVersion,

  /// Suffix to be added to the multi-region cluster name. An AWS generated prefix is automatically applied to the multi-region cluster name when it is created.
  required final pulumi.Input<String> multiRegionClusterNameSuffix,

  /// Name of the multi-region parameter group to be associated with the cluster.
  final pulumi.Input<String?>? multiRegionParameterGroupName,

  /// Node type to be used for the multi-region cluster.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> nodeType,

  /// Number of shards for the multi-region cluster.
  final pulumi.Input<int?>? numShards,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<MultiRegionClusterTimeouts?>? timeouts,

  /// Whether to enable in-transit encryption on the cluster.
  final pulumi.Input<bool?>? tlsEnabled,

  /// Strategy to use for the multi-region cluster update. Valid values are `coordinated` and `uncoordinated`.
  final pulumi.Input<String?>? updateStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'multiRegionClusterNameSuffix': multiRegionClusterNameSuffix,
      'multiRegionParameterGroupName': ?multiRegionParameterGroupName,
      'nodeType': nodeType,
      'numShards': ?numShards,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            MultiRegionClusterTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'tlsEnabled': ?tlsEnabled,
      'updateStrategy': ?updateStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      multiRegionClusterNameSuffix: pulumi.decodeInput(
        map['multiRegionClusterNameSuffix'],
        pulumi.decodeString,
      ),
      multiRegionParameterGroupName: pulumi.decodeOptionalInput(
        map['multiRegionParameterGroupName'],
        pulumi.decodeString,
      ),
      nodeType: pulumi.decodeInput(map['nodeType'], pulumi.decodeString),
      numShards: pulumi.decodeOptionalInput(map['numShards'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        MultiRegionClusterTimeouts.fromMap,
      ),
      tlsEnabled: pulumi.decodeOptionalInput(
        map['tlsEnabled'],
        pulumi.decodeBool,
      ),
      updateStrategy: pulumi.decodeOptionalInput(
        map['updateStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
