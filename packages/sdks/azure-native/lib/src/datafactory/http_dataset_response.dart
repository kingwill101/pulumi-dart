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

/// A file in an HTTP web server.
class const HttpDatasetResponse({
  /// The headers for the HTTP Request. e.g. request-header-name-1:request-header-value-1
  /// ...
  /// request-header-name-n:request-header-value-n Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? additionalHeaders,

  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The data compression method used on files.
  final pulumi.Input<DatasetCompressionResponse?>? compression,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolderResponse?>? folder,

  /// The format of files.
  final pulumi.Input<dynamic>? format,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// The relative URL based on the URL in the HttpLinkedService refers to an HTTP file Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? relativeUrl,

  /// The body for the HTTP request. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? requestBody,

  /// The HTTP method for the HTTP request. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? requestMethod,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'HttpFile'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [format].
  pulumi.Output<HttpDatasetResponseFormatUnion?>? get formatValue =>
      switch (format) {
        null => null,
        final input => pulumi.decodeUnionInput<HttpDatasetResponseFormatUnion?>(
          input,
          (value) => value == null
              ? null
              : HttpDatasetResponseFormatUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalHeaders': ?additionalHeaders,
      'annotations': ?annotations,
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
      'linkedServiceName':
          pulumi.Input.mapInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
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
      'relativeUrl': ?relativeUrl,
      'requestBody': ?requestBody,
      'requestMethod': ?requestMethod,
      'schema': ?schema,
      'structure': ?structure,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalHeaders: pulumi.decodeOptionalInput(
        map['additionalHeaders'],
        (value) => value,
      ),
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
      folder: pulumi.decodeOptionalObjectInput(
        map['folder'],
        DatasetFolderResponse.fromMap,
      ),
      format: pulumi.decodeOptionalInput(map['format'], (value) => value),
      linkedServiceName: pulumi.decodeObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      relativeUrl: pulumi.decodeOptionalInput(
        map['relativeUrl'],
        (value) => value,
      ),
      requestBody: pulumi.decodeOptionalInput(
        map['requestBody'],
        (value) => value,
      ),
      requestMethod: pulumi.decodeOptionalInput(
        map['requestMethod'],
        (value) => value,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      structure: pulumi.decodeOptionalInput(map['structure'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class HttpDatasetResponseFormatUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    HttpDatasetResponseFormatUnion item => item,
    AvroFormatResponse item =>
      HttpDatasetResponseFormatUnionAsAvroFormatResponse(item),
    JsonFormatResponse item =>
      HttpDatasetResponseFormatUnionAsJsonFormatResponse(item),
    OrcFormatResponse item => HttpDatasetResponseFormatUnionAsOrcFormatResponse(
      item,
    ),
    ParquetFormatResponse item =>
      HttpDatasetResponseFormatUnionAsParquetFormatResponse(item),
    TextFormatResponse item =>
      HttpDatasetResponseFormatUnionAsTextFormatResponse(item),
    Map map => pulumi.decodeObject(map, HttpDatasetResponseFormatUnion.fromMap),
    _ => throw FormatException('Invalid HttpDatasetResponseFormatUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AvroFormat' => HttpDatasetResponseFormatUnionAsAvroFormatResponse(
      AvroFormatResponse.fromMap(map),
    ),
    'JsonFormat' => HttpDatasetResponseFormatUnionAsJsonFormatResponse(
      JsonFormatResponse.fromMap(map),
    ),
    'OrcFormat' => HttpDatasetResponseFormatUnionAsOrcFormatResponse(
      OrcFormatResponse.fromMap(map),
    ),
    'ParquetFormat' => HttpDatasetResponseFormatUnionAsParquetFormatResponse(
      ParquetFormatResponse.fromMap(map),
    ),
    'TextFormat' => HttpDatasetResponseFormatUnionAsTextFormatResponse(
      TextFormatResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown HttpDatasetResponseFormatUnion discriminator',
    ),
  };
}

final class const HttpDatasetResponseFormatUnionAsAvroFormatResponse(
  final AvroFormatResponse value,
) extends HttpDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroFormat', ...value.toMap()};
}

final class const HttpDatasetResponseFormatUnionAsJsonFormatResponse(
  final JsonFormatResponse value,
) extends HttpDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonFormat', ...value.toMap()};
}

final class const HttpDatasetResponseFormatUnionAsOrcFormatResponse(
  final OrcFormatResponse value,
) extends HttpDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcFormat', ...value.toMap()};
}

final class const HttpDatasetResponseFormatUnionAsParquetFormatResponse(
  final ParquetFormatResponse value,
) extends HttpDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetFormat', ...value.toMap()};
}

final class const HttpDatasetResponseFormatUnionAsTextFormatResponse(
  final TextFormatResponse value,
) extends HttpDatasetResponseFormatUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TextFormat', ...value.toMap()};
}
