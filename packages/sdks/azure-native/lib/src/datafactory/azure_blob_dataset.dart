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

/// The Azure Blob storage.
class const AzureBlobDataset({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The data compression method used for the blob storage.
  final pulumi.Input<DatasetCompression?>? compression,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The name of the Azure Blob. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileName,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolder?>? folder,

  /// The path of the Azure Blob storage. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? folderPath,

  /// The format of the Azure Blob storage.
  final pulumi.Input<dynamic>? format,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReference> linkedServiceName,

  /// The end of Azure Blob's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeEnd,

  /// The start of Azure Blob's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeStart,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// The root of blob path. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? tableRootLocation,

  /// Type of dataset.
  /// Expected value is 'AzureBlob'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [format].
  pulumi.Output<AzureBlobDatasetFormatUnion?>? get formatValue =>
      switch (format) {
        null => null,
        final input => pulumi.decodeUnionInput<AzureBlobDatasetFormatUnion?>(
          input,
          (value) => value == null
              ? null
              : AzureBlobDatasetFormatUnion.fromValue(value),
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
      'tableRootLocation': ?tableRootLocation,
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
      tableRootLocation: pulumi.decodeOptionalInput(
        map['tableRootLocation'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AzureBlobDatasetFormatUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureBlobDatasetFormatUnion item => item,
    AvroFormat item => AzureBlobDatasetFormatUnionAsAvroFormat(item),
    JsonFormat item => AzureBlobDatasetFormatUnionAsJsonFormat(item),
    OrcFormat item => AzureBlobDatasetFormatUnionAsOrcFormat(item),
    ParquetFormat item => AzureBlobDatasetFormatUnionAsParquetFormat(item),
    TextFormat item => AzureBlobDatasetFormatUnionAsTextFormat(item),
    Map map => pulumi.decodeObject(map, AzureBlobDatasetFormatUnion.fromMap),
    _ => throw FormatException('Invalid AzureBlobDatasetFormatUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AvroFormat' => AzureBlobDatasetFormatUnionAsAvroFormat(
      AvroFormat.fromMap(map),
    ),
    'JsonFormat' => AzureBlobDatasetFormatUnionAsJsonFormat(
      JsonFormat.fromMap(map),
    ),
    'OrcFormat' => AzureBlobDatasetFormatUnionAsOrcFormat(
      OrcFormat.fromMap(map),
    ),
    'ParquetFormat' => AzureBlobDatasetFormatUnionAsParquetFormat(
      ParquetFormat.fromMap(map),
    ),
    'TextFormat' => AzureBlobDatasetFormatUnionAsTextFormat(
      TextFormat.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AzureBlobDatasetFormatUnion discriminator',
    ),
  };
}

final class const AzureBlobDatasetFormatUnionAsAvroFormat(
  final AvroFormat value,
) extends AzureBlobDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroFormat', ...value.toMap()};
}

final class const AzureBlobDatasetFormatUnionAsJsonFormat(
  final JsonFormat value,
) extends AzureBlobDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonFormat', ...value.toMap()};
}

final class const AzureBlobDatasetFormatUnionAsOrcFormat(final OrcFormat value)
    extends AzureBlobDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcFormat', ...value.toMap()};
}

final class const AzureBlobDatasetFormatUnionAsParquetFormat(
  final ParquetFormat value,
) extends AzureBlobDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetFormat', ...value.toMap()};
}

final class const AzureBlobDatasetFormatUnionAsTextFormat(
  final TextFormat value,
) extends AzureBlobDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TextFormat', ...value.toMap()};
}
