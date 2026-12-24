// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vectors_index_encryption_configuration.dart';
import 'vectors_index_metadata_configuration.dart';

/// {@template pulumi_s3_vectors_index_vectors_index_args_doc}
/// The set of arguments for VectorsIndex.
/// {@endtemplate}
/// {@macro pulumi_s3_vectors_index_vectors_index_args_doc}
class const VectorsIndexArgs({
  /// Data type of the vectors to be inserted into the vector index. Valid values: `float32`.
  required final pulumi.Input<String> dataType,

  /// Dimensions of the vectors to be inserted into the vector index.
  required final pulumi.Input<int> dimension,

  /// Distance metric to be used for similarity search. Valid values: `cosine`, `euclidean`.
  required final pulumi.Input<String> distanceMetric,

  /// Block for encryption configuration for the vector index. See `encryptionConfiguration` Block below.
  final pulumi.Input<List<VectorsIndexEncryptionConfiguration>?>?
  encryptionConfigurations,

  /// Name of the vector index.
  required final pulumi.Input<String> indexName,

  /// Block for metadata configuration for the vector index. See `metadataConfiguration` Block below.
  final pulumi.Input<VectorsIndexMetadataConfiguration?>? metadataConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the vector bucket for the vector index.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> vectorBucketName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': dataType,
      'dimension': dimension,
      'distanceMetric': distanceMetric,
      'encryptionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VectorsIndexEncryptionConfiguration>,
            List<Map<String, dynamic>>
          >(
            encryptionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VectorsIndexEncryptionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'indexName': indexName,
      'metadataConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VectorsIndexMetadataConfiguration,
            Map<String, dynamic>
          >(metadataConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'vectorBucketName': vectorBucketName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      dimension: pulumi.decodeInput(map['dimension'], pulumi.decodeInt),
      distanceMetric: pulumi.decodeInput(
        map['distanceMetric'],
        pulumi.decodeString,
      ),
      encryptionConfigurations: pulumi.decodeOptionalInput(
        map['encryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VectorsIndexEncryptionConfiguration.fromMap,
        ),
      ),
      indexName: pulumi.decodeInput(map['indexName'], pulumi.decodeString),
      metadataConfiguration: pulumi.decodeOptionalObjectInput(
        map['metadataConfiguration'],
        VectorsIndexMetadataConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vectorBucketName: pulumi.decodeInput(
        map['vectorBucketName'],
        pulumi.decodeString,
      ),
    );
  }
}
