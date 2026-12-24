// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serverless_collection_group_capacity_limit.dart';

/// {@template pulumi_opensearch_serverless_collection_group_serverless_collection_group_args_doc}
/// The set of arguments for ServerlessCollectionGroup.
/// {@endtemplate}
/// {@macro pulumi_opensearch_serverless_collection_group_serverless_collection_group_args_doc}
class const ServerlessCollectionGroupArgs({
  /// Configuration block for the collection group's indexing and search capacity limits. See `capacityLimits` below for details.
  final pulumi.Input<List<ServerlessCollectionGroupCapacityLimit>?>?
  capacityLimits,

  /// Description of the collection group.
  final pulumi.Input<String?>? description,

  /// Generation of Amazon OpenSearch Serverless for the collection group. Valid values are `CLASSIC` and `NEXTGEN`. Default value is `CLASSIC`.
  final pulumi.Input<String?>? generation,

  /// Name of the collection group.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether standby replicas should be used for collections in this group. Valid values are `ENABLED` and `DISABLED`. If `generation` is set to `NEXTGEN`, this argument must be set to `ENABLED`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> standbyReplicas,

  /// Map of tags to assign to the collection group. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityLimits':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServerlessCollectionGroupCapacityLimit>,
            List<Map<String, dynamic>>
          >(
            capacityLimits,
            (value) =>
                pulumi.Input.encodeList<
                  ServerlessCollectionGroupCapacityLimit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'generation': ?generation,
      'name': ?name,
      'region': ?region,
      'standbyReplicas': standbyReplicas,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityLimits: pulumi.decodeOptionalInput(
        map['capacityLimits'],
        (value) => pulumi.decodeObjectList(
          value,
          ServerlessCollectionGroupCapacityLimit.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      standbyReplicas: pulumi.decodeInput(
        map['standbyReplicas'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
