import 'package:pulumi/pulumi.dart' as pulumi;

import 'avro_serialization_response.dart';
import 'azure_sql_reference_input_data_source_response.dart';
import 'blob_reference_input_data_source_response.dart';
import 'compression_response.dart';
import 'csv_serialization_response.dart';
import 'diagnostics_response.dart';
import 'file_reference_input_data_source_response.dart';
import 'json_serialization_response.dart';
import 'parquet_serialization_response.dart';

/// The properties that are associated with an input containing reference data.
class const ReferenceInputPropertiesResponse({
  /// Describes how input data is compressed
  final pulumi.Input<CompressionResponse?>? compression,

  /// Describes an input data source that contains reference data. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? datasource,

  /// Describes conditions applicable to the Input, Output, or the job overall, that warrant customer attention.
  required final pulumi.Input<DiagnosticsResponse> diagnostics,

  /// The current entity tag for the input. This is an opaque string. You can use it to detect whether the resource has changed between requests. You can also use it in the If-Match or If-None-Match headers for write operations for optimistic concurrency.
  required final pulumi.Input<String> etag,

  /// partitionKey Describes a key in the input data which is used for partitioning the input data
  final pulumi.Input<String?>? partitionKey,

  /// Describes how data from an input is serialized or how data is serialized when written to an output. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? serialization,

  /// Indicates whether the input is a source of reference data or stream data. Required on PUT (CreateOrReplace) requests.
  /// Expected value is 'Reference'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [datasource].
  pulumi.Output<ReferenceInputPropertiesResponseDatasourceUnion?>?
  get datasourceValue => switch (datasource) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ReferenceInputPropertiesResponseDatasourceUnion?>(
        input,
        (value) => value == null
            ? null
            : ReferenceInputPropertiesResponseDatasourceUnion.fromValue(value),
      ),
  };

  /// Typed view of [serialization].
  pulumi.Output<ReferenceInputPropertiesResponseSerializationUnion?>?
  get serializationValue => switch (serialization) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        ReferenceInputPropertiesResponseSerializationUnion?
      >(
        input,
        (value) => value == null
            ? null
            : ReferenceInputPropertiesResponseSerializationUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            CompressionResponse,
            Map<String, dynamic>
          >(compression, (value) => value.toMap()),
      'datasource': ?datasource,
      'diagnostics':
          pulumi.Input.mapInputValue<DiagnosticsResponse, Map<String, dynamic>>(
            diagnostics,
            (value) => value.toMap(),
          ),
      'etag': etag,
      'partitionKey': ?partitionKey,
      'serialization': ?serialization,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeOptionalObjectInput(
        map['compression'],
        CompressionResponse.fromMap,
      ),
      datasource: pulumi.decodeOptionalInput(
        map['datasource'],
        (value) => value,
      ),
      diagnostics: pulumi.decodeObjectInput(
        map['diagnostics'],
        DiagnosticsResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      partitionKey: pulumi.decodeOptionalInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      serialization: pulumi.decodeOptionalInput(
        map['serialization'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ReferenceInputPropertiesResponseDatasourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ReferenceInputPropertiesResponseDatasourceUnion item => item,
    FileReferenceInputDataSourceResponse item =>
      ReferenceInputPropertiesResponseDatasourceUnionAsFileReferenceInputDataSourceResponse(
        item,
      ),
    AzureSqlReferenceInputDataSourceResponse item =>
      ReferenceInputPropertiesResponseDatasourceUnionAsAzureSqlReferenceInputDataSourceResponse(
        item,
      ),
    BlobReferenceInputDataSourceResponse item =>
      ReferenceInputPropertiesResponseDatasourceUnionAsBlobReferenceInputDataSourceResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ReferenceInputPropertiesResponseDatasourceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ReferenceInputPropertiesResponseDatasourceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'File' =>
      ReferenceInputPropertiesResponseDatasourceUnionAsFileReferenceInputDataSourceResponse(
        FileReferenceInputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Sql/Server/Database' =>
      ReferenceInputPropertiesResponseDatasourceUnionAsAzureSqlReferenceInputDataSourceResponse(
        AzureSqlReferenceInputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Storage/Blob' =>
      ReferenceInputPropertiesResponseDatasourceUnionAsBlobReferenceInputDataSourceResponse(
        BlobReferenceInputDataSourceResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ReferenceInputPropertiesResponseDatasourceUnion discriminator',
    ),
  };
}

final class const ReferenceInputPropertiesResponseDatasourceUnionAsFileReferenceInputDataSourceResponse(
  final FileReferenceInputDataSourceResponse value,
) extends ReferenceInputPropertiesResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'File', ...value.toMap()};
}

final class const ReferenceInputPropertiesResponseDatasourceUnionAsAzureSqlReferenceInputDataSourceResponse(
  final AzureSqlReferenceInputDataSourceResponse value,
) extends ReferenceInputPropertiesResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Sql/Server/Database',
    ...value.toMap(),
  };
}

final class const ReferenceInputPropertiesResponseDatasourceUnionAsBlobReferenceInputDataSourceResponse(
  final BlobReferenceInputDataSourceResponse value,
) extends ReferenceInputPropertiesResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/Blob',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class ReferenceInputPropertiesResponseSerializationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ReferenceInputPropertiesResponseSerializationUnion item => item,
    AvroSerializationResponse item =>
      ReferenceInputPropertiesResponseSerializationUnionAsAvroSerializationResponse(
        item,
      ),
    CsvSerializationResponse item =>
      ReferenceInputPropertiesResponseSerializationUnionAsCsvSerializationResponse(
        item,
      ),
    JsonSerializationResponse item =>
      ReferenceInputPropertiesResponseSerializationUnionAsJsonSerializationResponse(
        item,
      ),
    ParquetSerializationResponse item =>
      ReferenceInputPropertiesResponseSerializationUnionAsParquetSerializationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ReferenceInputPropertiesResponseSerializationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ReferenceInputPropertiesResponseSerializationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Avro' =>
      ReferenceInputPropertiesResponseSerializationUnionAsAvroSerializationResponse(
        AvroSerializationResponse.fromMap(map),
      ),
    'Csv' =>
      ReferenceInputPropertiesResponseSerializationUnionAsCsvSerializationResponse(
        CsvSerializationResponse.fromMap(map),
      ),
    'Json' =>
      ReferenceInputPropertiesResponseSerializationUnionAsJsonSerializationResponse(
        JsonSerializationResponse.fromMap(map),
      ),
    'Parquet' =>
      ReferenceInputPropertiesResponseSerializationUnionAsParquetSerializationResponse(
        ParquetSerializationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ReferenceInputPropertiesResponseSerializationUnion discriminator',
    ),
  };
}

final class const ReferenceInputPropertiesResponseSerializationUnionAsAvroSerializationResponse(
  final AvroSerializationResponse value,
) extends ReferenceInputPropertiesResponseSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Avro', ...value.toMap()};
}

final class const ReferenceInputPropertiesResponseSerializationUnionAsCsvSerializationResponse(
  final CsvSerializationResponse value,
) extends ReferenceInputPropertiesResponseSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Csv', ...value.toMap()};
}

final class const ReferenceInputPropertiesResponseSerializationUnionAsJsonSerializationResponse(
  final JsonSerializationResponse value,
) extends ReferenceInputPropertiesResponseSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Json', ...value.toMap()};
}

final class const ReferenceInputPropertiesResponseSerializationUnionAsParquetSerializationResponse(
  final ParquetSerializationResponse value,
) extends ReferenceInputPropertiesResponseSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Parquet', ...value.toMap()};
}
