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

/// An on-premises file system dataset.
class const FileShareDatasetResponse({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The data compression method used for the file system.
  final pulumi.Input<DatasetCompressionResponse?>? compression,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// Specify a filter to be used to select a subset of files in the folderPath rather than all files. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileFilter,

  /// The name of the on-premises file system. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileName,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolderResponse?>? folder,

  /// The path of the on-premises file system. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? folderPath,

  /// The format of the files.
  final pulumi.Input<dynamic>? format,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,

  /// The end of file's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeEnd,

  /// The start of file's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeStart,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'FileShare'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [format].
  pulumi.Output<FileShareDatasetResponseFormatUnion?>? get formatValue =>
      switch (format) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<FileShareDatasetResponseFormatUnion?>(
            input,
            (value) => value == null
                ? null
                : FileShareDatasetResponseFormatUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetCompressionResponse,
            Map<String, dynamic>
          >(compression, (value) => value.toMap()),
      'description': ?description,
      'fileFilter': ?fileFilter,
      'fileName': ?fileName,
      'folder':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetFolderResponse,
            Map<String, dynamic>
          >(folder, (value) => value.toMap()),
      'folderPath': ?folderPath,
      'format': ?format,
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
        DatasetCompressionResponse.fromMap,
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
        DatasetFolderResponse.fromMap,
      ),
      folderPath: pulumi.decodeOptionalInput(
        map['folderPath'],
        (value) => value,
      ),
      format: pulumi.decodeOptionalInput(map['format'], (value) => value),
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
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      structure: pulumi.decodeOptionalInput(map['structure'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class FileShareDatasetResponseFormatUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FileShareDatasetResponseFormatUnion item => item,
    AvroFormatResponse item =>
      FileShareDatasetResponseFormatUnionAsAvroFormatResponse(item),
    JsonFormatResponse item =>
      FileShareDatasetResponseFormatUnionAsJsonFormatResponse(item),
    OrcFormatResponse item =>
      FileShareDatasetResponseFormatUnionAsOrcFormatResponse(item),
    ParquetFormatResponse item =>
      FileShareDatasetResponseFormatUnionAsParquetFormatResponse(item),
    TextFormatResponse item =>
      FileShareDatasetResponseFormatUnionAsTextFormatResponse(item),
    Map map => pulumi.decodeObject(
      map,
      FileShareDatasetResponseFormatUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FileShareDatasetResponseFormatUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AvroFormat' => FileShareDatasetResponseFormatUnionAsAvroFormatResponse(
      AvroFormatResponse.fromMap(map),
    ),
    'JsonFormat' => FileShareDatasetResponseFormatUnionAsJsonFormatResponse(
      JsonFormatResponse.fromMap(map),
    ),
    'OrcFormat' => FileShareDatasetResponseFormatUnionAsOrcFormatResponse(
      OrcFormatResponse.fromMap(map),
    ),
    'ParquetFormat' =>
      FileShareDatasetResponseFormatUnionAsParquetFormatResponse(
        ParquetFormatResponse.fromMap(map),
      ),
    'TextFormat' => FileShareDatasetResponseFormatUnionAsTextFormatResponse(
      TextFormatResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown FileShareDatasetResponseFormatUnion discriminator',
    ),
  };
}

final class const FileShareDatasetResponseFormatUnionAsAvroFormatResponse(
  final AvroFormatResponse value,
) extends FileShareDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroFormat', ...value.toMap()};
}

final class const FileShareDatasetResponseFormatUnionAsJsonFormatResponse(
  final JsonFormatResponse value,
) extends FileShareDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonFormat', ...value.toMap()};
}

final class const FileShareDatasetResponseFormatUnionAsOrcFormatResponse(
  final OrcFormatResponse value,
) extends FileShareDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcFormat', ...value.toMap()};
}

final class const FileShareDatasetResponseFormatUnionAsParquetFormatResponse(
  final ParquetFormatResponse value,
) extends FileShareDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetFormat', ...value.toMap()};
}

final class const FileShareDatasetResponseFormatUnionAsTextFormatResponse(
  final TextFormatResponse value,
) extends FileShareDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TextFormat', ...value.toMap()};
}
