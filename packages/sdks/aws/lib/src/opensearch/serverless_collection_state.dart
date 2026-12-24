// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serverless_collection_encryption_config.dart';
import 'serverless_collection_timeouts.dart';
import 'serverless_collection_vector_option.dart';

/// Input properties used for looking up and filtering ServerlessCollection resources.
class const ServerlessCollectionState({
  /// ARN of the collection.
  final pulumi.Input<String?>? arn,

  /// Collection-specific endpoint used to submit index, search, and data upload requests to an OpenSearch Serverless collection.
  final pulumi.Input<String?>? collectionEndpoint,

  /// Name of the collection group to associate with this collection.
  final pulumi.Input<String?>? collectionGroupName,

  /// Collection-specific endpoint used to access OpenSearch Dashboards.
  final pulumi.Input<String?>? dashboardEndpoint,

  /// Description of the collection.
  final pulumi.Input<String?>? description,

  /// Configuration block for direct collection encryption settings. See `encryptionConfig` below for details.
  final pulumi.Input<List<ServerlessCollectionEncryptionConfig>?>?
  encryptionConfigs,

  /// ARN of the Amazon Web Services KMS key used to encrypt the collection.
  final pulumi.Input<String?>? kmsKeyArn,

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

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ServerlessCollectionTimeouts?>? timeouts,

  /// Type of collection. One of `SEARCH`, `TIMESERIES`, or `VECTORSEARCH`. Defaults to `TIMESERIES`.
  final pulumi.Input<String?>? type,

  /// Configuration block for vector search options. Only valid when `type` is `VECTORSEARCH`. See `vectorOptions` below for details.
  final pulumi.Input<List<ServerlessCollectionVectorOption>?>? vectorOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'collectionEndpoint': ?collectionEndpoint,
      'collectionGroupName': ?collectionGroupName,
      'dashboardEndpoint': ?dashboardEndpoint,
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
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'region': ?region,
      'standbyReplicas': ?standbyReplicas,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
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
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      collectionEndpoint: pulumi.decodeOptionalInput(
        map['collectionEndpoint'],
        pulumi.decodeString,
      ),
      collectionGroupName: pulumi.decodeOptionalInput(
        map['collectionGroupName'],
        pulumi.decodeString,
      ),
      dashboardEndpoint: pulumi.decodeOptionalInput(
        map['dashboardEndpoint'],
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
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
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
