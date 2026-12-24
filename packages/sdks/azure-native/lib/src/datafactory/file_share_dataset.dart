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

/// An on-premises file system dataset.
class const FileShareDataset({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The data compression method used for the file system.
  final pulumi.Input<DatasetCompression?>? compression,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// Specify a filter to be used to select a subset of files in the folderPath rather than all files. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileFilter,

  /// The name of the on-premises file system. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileName,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolder?>? folder,

  /// The path of the on-premises file system. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? folderPath,

  /// The format of the files.
  final pulumi.Input<dynamic>? format,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReference> linkedServiceName,

  /// The end of file's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeEnd,

  /// The start of file's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeStart,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'FileShare'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [format].
  pulumi.Output<FileShareDatasetFormatUnion?>? get formatValue =>
      switch (format) {
        null => null,
        final input => pulumi.decodeUnionInput<FileShareDatasetFormatUnion?>(
          input,
          (value) => value == null
              ? null
              : FileShareDatasetFormatUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetCompression,
            Map<String, dynamic>
          >(compression, (value) => value.toMap()),
      'description': ?description,
      'fileFilter': ?fileFilter,
      'fileName': ?fileName,
      'folder':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetFolder,
            Map<String, dynamic>
          >(folder, (value) => value.toMap()),
      'folderPath': ?folderPath,
      'format': ?format,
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
      'schema': ?schema,
      'structure': ?structure,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      compression: pulumi.decodeOptionalObjectInput(
        map['compression'],
        DatasetCompression.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fileFilter: pulumi.decodeOptionalInput(
        map['fileFilter'],
        (value) => value,
      ),
      fileName: pulumi.decodeOptionalInput(map['fileName'], (value) => value),
      folder: pulumi.decodeOptionalObjectInput(
        map['folder'],
        DatasetFolder.fromMap,
      ),
      folderPath: pulumi.decodeOptionalInput(
        map['folderPath'],
        (value) => value,
      ),
      format: pulumi.decodeOptionalInput(map['format'], (value) => value),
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
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      structure: pulumi.decodeOptionalInput(map['structure'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class FileShareDatasetFormatUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FileShareDatasetFormatUnion item => item,
    AvroFormat item => FileShareDatasetFormatUnionAsAvroFormat(item),
    JsonFormat item => FileShareDatasetFormatUnionAsJsonFormat(item),
    OrcFormat item => FileShareDatasetFormatUnionAsOrcFormat(item),
    ParquetFormat item => FileShareDatasetFormatUnionAsParquetFormat(item),
    TextFormat item => FileShareDatasetFormatUnionAsTextFormat(item),
    Map map => pulumi.decodeObject(map, FileShareDatasetFormatUnion.fromMap),
    _ => throw FormatException('Invalid FileShareDatasetFormatUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AvroFormat' => FileShareDatasetFormatUnionAsAvroFormat(
      AvroFormat.fromMap(map),
    ),
    'JsonFormat' => FileShareDatasetFormatUnionAsJsonFormat(
      JsonFormat.fromMap(map),
    ),
    'OrcFormat' => FileShareDatasetFormatUnionAsOrcFormat(
      OrcFormat.fromMap(map),
    ),
    'ParquetFormat' => FileShareDatasetFormatUnionAsParquetFormat(
      ParquetFormat.fromMap(map),
    ),
    'TextFormat' => FileShareDatasetFormatUnionAsTextFormat(
      TextFormat.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown FileShareDatasetFormatUnion discriminator',
    ),
  };
}

final class const FileShareDatasetFormatUnionAsAvroFormat(
  final AvroFormat value,
) extends FileShareDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroFormat', ...value.toMap()};
}

final class const FileShareDatasetFormatUnionAsJsonFormat(
  final JsonFormat value,
) extends FileShareDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonFormat', ...value.toMap()};
}

final class const FileShareDatasetFormatUnionAsOrcFormat(final OrcFormat value)
    extends FileShareDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcFormat', ...value.toMap()};
}

final class const FileShareDatasetFormatUnionAsParquetFormat(
  final ParquetFormat value,
) extends FileShareDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetFormat', ...value.toMap()};
}

final class const FileShareDatasetFormatUnionAsTextFormat(
  final TextFormat value,
) extends FileShareDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TextFormat', ...value.toMap()};
}
