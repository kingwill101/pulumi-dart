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

/// Azure Data Lake Store dataset.
class const AzureDataLakeStoreDataset({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The data compression method used for the item(s) in the Azure Data Lake Store.
  final pulumi.Input<DatasetCompression?>? compression,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The name of the file in the Azure Data Lake Store. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileName,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolder?>? folder,

  /// Path to the folder in the Azure Data Lake Store. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? folderPath,

  /// The format of the Data Lake Store.
  final pulumi.Input<dynamic>? format,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReference> linkedServiceName,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'AzureDataLakeStoreFile'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [format].
  pulumi.Output<AzureDataLakeStoreDatasetFormatUnion?>? get formatValue =>
      switch (format) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<AzureDataLakeStoreDatasetFormatUnion?>(
            input,
            (value) => value == null
                ? null
                : AzureDataLakeStoreDatasetFormatUnion.fromValue(value),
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
sealed class AzureDataLakeStoreDatasetFormatUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureDataLakeStoreDatasetFormatUnion item => item,
    AvroFormat item => AzureDataLakeStoreDatasetFormatUnionAsAvroFormat(item),
    JsonFormat item => AzureDataLakeStoreDatasetFormatUnionAsJsonFormat(item),
    OrcFormat item => AzureDataLakeStoreDatasetFormatUnionAsOrcFormat(item),
    ParquetFormat item => AzureDataLakeStoreDatasetFormatUnionAsParquetFormat(
      item,
    ),
    TextFormat item => AzureDataLakeStoreDatasetFormatUnionAsTextFormat(item),
    Map map => pulumi.decodeObject(
      map,
      AzureDataLakeStoreDatasetFormatUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureDataLakeStoreDatasetFormatUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AvroFormat' => AzureDataLakeStoreDatasetFormatUnionAsAvroFormat(
      AvroFormat.fromMap(map),
    ),
    'JsonFormat' => AzureDataLakeStoreDatasetFormatUnionAsJsonFormat(
      JsonFormat.fromMap(map),
    ),
    'OrcFormat' => AzureDataLakeStoreDatasetFormatUnionAsOrcFormat(
      OrcFormat.fromMap(map),
    ),
    'ParquetFormat' => AzureDataLakeStoreDatasetFormatUnionAsParquetFormat(
      ParquetFormat.fromMap(map),
    ),
    'TextFormat' => AzureDataLakeStoreDatasetFormatUnionAsTextFormat(
      TextFormat.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AzureDataLakeStoreDatasetFormatUnion discriminator',
    ),
  };
}

final class const AzureDataLakeStoreDatasetFormatUnionAsAvroFormat(
  final AvroFormat value,
) extends AzureDataLakeStoreDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroFormat', ...value.toMap()};
}

final class const AzureDataLakeStoreDatasetFormatUnionAsJsonFormat(
  final JsonFormat value,
) extends AzureDataLakeStoreDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonFormat', ...value.toMap()};
}

final class const AzureDataLakeStoreDatasetFormatUnionAsOrcFormat(
  final OrcFormat value,
) extends AzureDataLakeStoreDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcFormat', ...value.toMap()};
}

final class const AzureDataLakeStoreDatasetFormatUnionAsParquetFormat(
  final ParquetFormat value,
) extends AzureDataLakeStoreDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetFormat', ...value.toMap()};
}

final class const AzureDataLakeStoreDatasetFormatUnionAsTextFormat(
  final TextFormat value,
) extends AzureDataLakeStoreDatasetFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TextFormat', ...value.toMap()};
}
