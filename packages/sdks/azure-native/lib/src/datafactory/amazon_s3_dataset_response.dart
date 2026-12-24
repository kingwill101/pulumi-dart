import 'package:pulumi/pulumi.dart' as pulumi;

import 'avro_format_response.dart';
import 'dataset_compression_response.dart';
import 'dataset_folder_response.dart';
import 'json_format_response.dart';
import 'linked_service_reference_response.dart';
import 'orc_format_response.dart';
import 'parameter_specification_response.dart';
import 'parquet_format_response.dart';
import 'text_format_response.dart';

/// A single Amazon Simple Storage Service (S3) object or a set of S3 objects.
class const AmazonS3DatasetResponse({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The name of the Amazon S3 bucket. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> bucketName,

  /// The data compression method used for the Amazon S3 object.
  final pulumi.Input<DatasetCompressionResponse?>? compression,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolderResponse?>? folder,

  /// The format of files.
  final pulumi.Input<dynamic>? format,

  /// The key of the Amazon S3 object. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? key,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,

  /// The end of S3 object's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeEnd,

  /// The start of S3 object's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeStart,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// The prefix filter for the S3 object name. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? prefix,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'AmazonS3Object'.
  required final pulumi.Input<String> type,

  /// The version for the S3 object. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? version,
}) {
  /// Typed view of [format].
  pulumi.Output<AmazonS3DatasetResponseFormatUnion?>? get formatValue =>
      switch (format) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<AmazonS3DatasetResponseFormatUnion?>(
            input,
            (value) => value == null
                ? null
                : AmazonS3DatasetResponseFormatUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'bucketName': bucketName,
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetCompressionResponse,
            Map<String, dynamic>
          >(compression, (value) => value.toMap()),
      'description': ?description,
      'folder':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetFolderResponse,
            Map<String, dynamic>
          >(folder, (value) => value.toMap()),
      'format': ?format,
      'key': ?key,
      'linkedServiceName':
          pulumi.Input.mapInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'modifiedDatetimeEnd': ?modifiedDatetimeEnd,
      'modifiedDatetimeStart': ?modifiedDatetimeStart,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecificationResponse>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecificationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefix': ?prefix,
      'schema': ?schema,
      'structure': ?structure,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      bucketName: pulumi.decodeInput(map['bucketName'], (value) => value),
      compression: pulumi.decodeOptionalObjectInput(
        map['compression'],
        DatasetCompressionResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeOptionalObjectInput(
        map['folder'],
        DatasetFolderResponse.fromMap,
      ),
      format: pulumi.decodeOptionalInput(map['format'], (value) => value),
      key: pulumi.decodeOptionalInput(map['key'], (value) => value),
      linkedServiceName: pulumi.decodeObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      modifiedDatetimeEnd: pulumi.decodeOptionalInput(
        map['modifiedDatetimeEnd'],
        (value) => value,
      ),
      modifiedDatetimeStart: pulumi.decodeOptionalInput(
        map['modifiedDatetimeStart'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], (value) => value),
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      structure: pulumi.decodeOptionalInput(map['structure'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AmazonS3DatasetResponseFormatUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AmazonS3DatasetResponseFormatUnion item => item,
    AvroFormatResponse item =>
      AmazonS3DatasetResponseFormatUnionAsAvroFormatResponse(item),
    JsonFormatResponse item =>
      AmazonS3DatasetResponseFormatUnionAsJsonFormatResponse(item),
    OrcFormatResponse item =>
      AmazonS3DatasetResponseFormatUnionAsOrcFormatResponse(item),
    ParquetFormatResponse item =>
      AmazonS3DatasetResponseFormatUnionAsParquetFormatResponse(item),
    TextFormatResponse item =>
      AmazonS3DatasetResponseFormatUnionAsTextFormatResponse(item),
    Map map => pulumi.decodeObject(
      map,
      AmazonS3DatasetResponseFormatUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AmazonS3DatasetResponseFormatUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AvroFormat' => AmazonS3DatasetResponseFormatUnionAsAvroFormatResponse(
      AvroFormatResponse.fromMap(map),
    ),
    'JsonFormat' => AmazonS3DatasetResponseFormatUnionAsJsonFormatResponse(
      JsonFormatResponse.fromMap(map),
    ),
    'OrcFormat' => AmazonS3DatasetResponseFormatUnionAsOrcFormatResponse(
      OrcFormatResponse.fromMap(map),
    ),
    'ParquetFormat' =>
      AmazonS3DatasetResponseFormatUnionAsParquetFormatResponse(
        ParquetFormatResponse.fromMap(map),
      ),
    'TextFormat' => AmazonS3DatasetResponseFormatUnionAsTextFormatResponse(
      TextFormatResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AmazonS3DatasetResponseFormatUnion discriminator',
    ),
  };
}

final class const AmazonS3DatasetResponseFormatUnionAsAvroFormatResponse(
  final AvroFormatResponse value,
) extends AmazonS3DatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroFormat', ...value.toMap()};
}

final class const AmazonS3DatasetResponseFormatUnionAsJsonFormatResponse(
  final JsonFormatResponse value,
) extends AmazonS3DatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonFormat', ...value.toMap()};
}

final class const AmazonS3DatasetResponseFormatUnionAsOrcFormatResponse(
  final OrcFormatResponse value,
) extends AmazonS3DatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcFormat', ...value.toMap()};
}

final class const AmazonS3DatasetResponseFormatUnionAsParquetFormatResponse(
  final ParquetFormatResponse value,
) extends AmazonS3DatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetFormat', ...value.toMap()};
}

final class const AmazonS3DatasetResponseFormatUnionAsTextFormatResponse(
  final TextFormatResponse value,
) extends AmazonS3DatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TextFormat', ...value.toMap()};
}
