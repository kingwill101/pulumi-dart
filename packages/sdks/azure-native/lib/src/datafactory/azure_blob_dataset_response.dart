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

/// The Azure Blob storage.
class const AzureBlobDatasetResponse({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The data compression method used for the blob storage.
  final pulumi.Input<DatasetCompressionResponse?>? compression,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The name of the Azure Blob. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileName,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolderResponse?>? folder,

  /// The path of the Azure Blob storage. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? folderPath,

  /// The format of the Azure Blob storage.
  final pulumi.Input<dynamic>? format,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,

  /// The end of Azure Blob's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeEnd,

  /// The start of Azure Blob's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeStart,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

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
  pulumi.Output<AzureBlobDatasetResponseFormatUnion?>? get formatValue =>
      switch (format) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<AzureBlobDatasetResponseFormatUnion?>(
            input,
            (value) => value == null
                ? null
                : AzureBlobDatasetResponseFormatUnion.fromValue(value),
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
        DatasetCompressionResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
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
      tableRootLocation: pulumi.decodeOptionalInput(
        map['tableRootLocation'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AzureBlobDatasetResponseFormatUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureBlobDatasetResponseFormatUnion item => item,
    AvroFormatResponse item =>
      AzureBlobDatasetResponseFormatUnionAsAvroFormatResponse(item),
    JsonFormatResponse item =>
      AzureBlobDatasetResponseFormatUnionAsJsonFormatResponse(item),
    OrcFormatResponse item =>
      AzureBlobDatasetResponseFormatUnionAsOrcFormatResponse(item),
    ParquetFormatResponse item =>
      AzureBlobDatasetResponseFormatUnionAsParquetFormatResponse(item),
    TextFormatResponse item =>
      AzureBlobDatasetResponseFormatUnionAsTextFormatResponse(item),
    Map map => pulumi.decodeObject(
      map,
      AzureBlobDatasetResponseFormatUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureBlobDatasetResponseFormatUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AvroFormat' => AzureBlobDatasetResponseFormatUnionAsAvroFormatResponse(
      AvroFormatResponse.fromMap(map),
    ),
    'JsonFormat' => AzureBlobDatasetResponseFormatUnionAsJsonFormatResponse(
      JsonFormatResponse.fromMap(map),
    ),
    'OrcFormat' => AzureBlobDatasetResponseFormatUnionAsOrcFormatResponse(
      OrcFormatResponse.fromMap(map),
    ),
    'ParquetFormat' =>
      AzureBlobDatasetResponseFormatUnionAsParquetFormatResponse(
        ParquetFormatResponse.fromMap(map),
      ),
    'TextFormat' => AzureBlobDatasetResponseFormatUnionAsTextFormatResponse(
      TextFormatResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AzureBlobDatasetResponseFormatUnion discriminator',
    ),
  };
}

final class const AzureBlobDatasetResponseFormatUnionAsAvroFormatResponse(
  final AvroFormatResponse value,
) extends AzureBlobDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroFormat', ...value.toMap()};
}

final class const AzureBlobDatasetResponseFormatUnionAsJsonFormatResponse(
  final JsonFormatResponse value,
) extends AzureBlobDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonFormat', ...value.toMap()};
}

final class const AzureBlobDatasetResponseFormatUnionAsOrcFormatResponse(
  final OrcFormatResponse value,
) extends AzureBlobDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcFormat', ...value.toMap()};
}

final class const AzureBlobDatasetResponseFormatUnionAsParquetFormatResponse(
  final ParquetFormatResponse value,
) extends AzureBlobDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetFormat', ...value.toMap()};
}

final class const AzureBlobDatasetResponseFormatUnionAsTextFormatResponse(
  final TextFormatResponse value,
) extends AzureBlobDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TextFormat', ...value.toMap()};
}
