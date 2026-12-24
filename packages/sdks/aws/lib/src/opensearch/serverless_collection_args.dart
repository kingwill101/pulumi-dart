// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serverless_collection_encryption_config.dart';
import 'serverless_collection_timeouts.dart';
import 'serverless_collection_vector_option.dart';

/// {@template pulumi_opensearch_serverless_collection_serverless_collection_args_doc}
/// The set of arguments for ServerlessCollection.
/// {@endtemplate}
/// {@macro pulumi_opensearch_serverless_collection_serverless_collection_args_doc}
class const ServerlessCollectionArgs({
  /// Name of the collection group to associate with this collection.
  final pulumi.Input<String?>? collectionGroupName,

  /// Description of the collection.
  final pulumi.Input<String?>? description,

  /// Configuration block for direct collection encryption settings. See `encryptionConfig` below for details.
  final pulumi.Input<List<ServerlessCollectionEncryptionConfig>?>?
  encryptionConfigs,

  /// Name of the collection.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether standby replicas should be used for a collection. One of `ENABLED` or `DISABLED`. Defaults to `ENABLED`.
  final pulumi.Input<String?>? standbyReplicas,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ServerlessCollectionTimeouts?>? timeouts,

  /// Type of collection. One of `SEARCH`, `TIMESERIES`, or `VECTORSEARCH`. Defaults to `TIMESERIES`.
  final pulumi.Input<String?>? type,

  /// Configuration block for vector search options. Only valid when `type` is `VECTORSEARCH`. See `vectorOptions` below for details.
  final pulumi.Input<List<ServerlessCollectionVectorOption>?>? vectorOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionGroupName': ?collectionGroupName,
      'description': ?description,
      'encryptionConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServerlessCollectionEncryptionConfig>,
            List<Map<String, dynamic>>
          >(
            encryptionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ServerlessCollectionEncryptionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'standbyReplicas': ?standbyReplicas,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ServerlessCollectionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
      'vectorOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServerlessCollectionVectorOption>,
            List<Map<String, dynamic>>
          >(
            vectorOptions,
            (value) =>
                pulumi.Input.encodeList<
                  ServerlessCollectionVectorOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionGroupName: pulumi.decodeOptionalInput(
        map['collectionGroupName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionConfigs: pulumi.decodeOptionalInput(
        map['encryptionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ServerlessCollectionEncryptionConfig.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      standbyReplicas: pulumi.decodeOptionalInput(
        map['standbyReplicas'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ServerlessCollectionTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vectorOptions: pulumi.decodeOptionalInput(
        map['vectorOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          ServerlessCollectionVectorOption.fromMap,
        ),
      ),
    );
  }
}
