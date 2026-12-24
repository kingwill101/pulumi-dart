// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vectors_index_encryption_configuration.dart';
import 'vectors_index_metadata_configuration.dart';

/// Input properties used for looking up and filtering VectorsIndex resources.
class const VectorsIndexState({
  /// Date and time when the vector index was created.
  final pulumi.Input<String?>? creationTime,

  /// Data type of the vectors to be inserted into the vector index. Valid values: `float32`.
  final pulumi.Input<String?>? dataType,

  /// Dimensions of the vectors to be inserted into the vector index.
  final pulumi.Input<int?>? dimension,

  /// Distance metric to be used for similarity search. Valid values: `cosine`, `euclidean`.
  final pulumi.Input<String?>? distanceMetric,

  /// Block for encryption configuration for the vector index. See `encryptionConfiguration` Block below.
  final pulumi.Input<List<VectorsIndexEncryptionConfiguration>?>?
  encryptionConfigurations,

  /// ARN of the vector index.
  final pulumi.Input<String?>? indexArn,

  /// Name of the vector index.
  final pulumi.Input<String?>? indexName,

  /// Block for metadata configuration for the vector index. See `metadataConfiguration` Block below.
  final pulumi.Input<VectorsIndexMetadataConfiguration?>? metadataConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Name of the vector bucket for the vector index.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? vectorBucketName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': ?creationTime,
      'dataType': ?dataType,
      'dimension': ?dimension,
      'distanceMetric': ?distanceMetric,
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
      'indexArn': ?indexArn,
      'indexName': ?indexName,
      'metadataConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VectorsIndexMetadataConfiguration,
            Map<String, dynamic>
          >(metadataConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vectorBucketName': ?vectorBucketName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      dimension: pulumi.decodeOptionalInput(map['dimension'], pulumi.decodeInt),
      distanceMetric: pulumi.decodeOptionalInput(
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
      indexArn: pulumi.decodeOptionalInput(
        map['indexArn'],
        pulumi.decodeString,
      ),
      indexName: pulumi.decodeOptionalInput(
        map['indexName'],
        pulumi.decodeString,
      ),
      metadataConfiguration: pulumi.decodeOptionalObjectInput(
        map['metadataConfiguration'],
        VectorsIndexMetadataConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vectorBucketName: pulumi.decodeOptionalInput(
        map['vectorBucketName'],
        pulumi.decodeString,
      ),
    );
  }
}
