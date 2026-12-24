import 'package:pulumi/pulumi.dart' as pulumi;

import 'avro_format.dart';
import 'dataset_compression.dart';
import 'dataset_folder.dart';
import 'json_format.dart';
import 'linked_service_reference.dart';
import 'orc_format.dart';
import 'parameter_specification.dart';
import 'parquet_format.dart';
import 'text_format.dart';

/// A single Amazon Simple Storage Service (S3) object or a set of S3 objects.
class const AmazonS3Dataset({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The name of the Amazon S3 bucket. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> bucketName,

  /// The data compression method used for the Amazon S3 object.
  final pulumi.Input<DatasetCompression?>? compression,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolder?>? folder,

  /// The format of files.
  final pulumi.Input<dynamic>? format,

  /// The key of the Amazon S3 object. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? key,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReference> linkedServiceName,

  /// The end of S3 object's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeEnd,

  /// The start of S3 object's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeStart,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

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
  pulumi.Output<AmazonS3DatasetFormatUnion?>? get formatValue =>
      switch (format) {
        null => null,
        final input => pulumi.decodeUnionInput<AmazonS3DatasetFormatUnion?>(
          input,
          (value) => value == null
              ? null
              : AmazonS3DatasetFormatUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'bucketName': bucketName,
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetCompression,
            Map<String, dynamic>
          >(compression, (value) => value.toMap()),
      'description': ?description,
      'folder':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetFolder,
            Map<String, dynamic>
          >(folder, (value) => value.toMap()),
      'format': ?format,
      'key': ?key,
      'linkedServiceName':
          pulumi.Input.mapInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'modifiedDatetimeEnd': ?modifiedDatetimeEnd,
      'modifiedDatetimeStart': ?modifiedDatetimeStart,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecification>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecification,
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
        DatasetCompression.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeOptionalObjectInput(
        map['folder'],
        DatasetFolder.fromMap,
      ),
      format: pulumi.decodeOptionalInput(map['format'], (value) => value),
      key: pulumi.decodeOptionalInput(map['key'], (value) => value),
      linkedServiceName: pulumi.decodeObjectInput(
        map['linkedServiceName'],
        LinkedServiceReference.fromMap,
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
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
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
sealed class AmazonS3DatasetFormatUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AmazonS3DatasetFormatUnion item => item,
    AvroFormat item => AmazonS3DatasetFormatUnionAsAvroFormat(item),
    JsonFormat item => AmazonS3DatasetFormatUnionAsJsonFormat(item),
    OrcFormat item => AmazonS3DatasetFormatUnionAsOrcFormat(item),
    ParquetFormat item => AmazonS3DatasetFormatUnionAsParquetFormat(item),
    TextFormat item => AmazonS3DatasetFormatUnionAsTextFormat(item),
    Map map => pulumi.decodeObject(map, AmazonS3DatasetFormatUnion.fromMap),
    _ => throw FormatException('Invalid AmazonS3DatasetFormatUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AvroFormat' => AmazonS3DatasetFormatUnionAsAvroFormat(
      AvroFormat.fromMap(map),
    ),
    'JsonFormat' => AmazonS3DatasetFormatUnionAsJsonFormat(
      JsonFormat.fromMap(map),
    ),
    'OrcFormat' => AmazonS3DatasetFormatUnionAsOrcFormat(
      OrcFormat.fromMap(map),
    ),
    'ParquetFormat' => AmazonS3DatasetFormatUnionAsParquetFormat(
      ParquetFormat.fromMap(map),
    ),
    'TextFormat' => AmazonS3DatasetFormatUnionAsTextFormat(
      TextFormat.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AmazonS3DatasetFormatUnion discriminator',
    ),
  };
}

final class const AmazonS3DatasetFormatUnionAsAvroFormat(final AvroFormat value)
    extends AmazonS3DatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroFormat', ...value.toMap()};
}

final class const AmazonS3DatasetFormatUnionAsJsonFormat(final JsonFormat value)
    extends AmazonS3DatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonFormat', ...value.toMap()};
}

final class const AmazonS3DatasetFormatUnionAsOrcFormat(final OrcFormat value)
    extends AmazonS3DatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcFormat', ...value.toMap()};
}

final class const AmazonS3DatasetFormatUnionAsParquetFormat(
  final ParquetFormat value,
) extends AmazonS3DatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetFormat', ...value.toMap()};
}

final class const AmazonS3DatasetFormatUnionAsTextFormat(final TextFormat value)
    extends AmazonS3DatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TextFormat', ...value.toMap()};
}
