import 'package:pulumi/pulumi.dart' as pulumi;

import 'avro_serialization_response.dart';
import 'blob_stream_input_data_source_response.dart';
import 'compression_response.dart';
import 'csv_serialization_response.dart';
import 'diagnostics_response.dart';
import 'event_hub_stream_input_data_source_response.dart';
import 'event_hub_v2_stream_input_data_source_response.dart';
import 'gateway_message_bus_stream_input_data_source_response.dart';
import 'io_thub_stream_input_data_source_response.dart';
import 'json_serialization_response.dart';
import 'parquet_serialization_response.dart';

/// The properties that are associated with an input containing stream data.
class const StreamInputPropertiesResponse({
  /// Describes how input data is compressed
  final pulumi.Input<CompressionResponse?>? compression,

  /// Describes an input data source that contains stream data. Required on PUT (CreateOrReplace) requests.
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
  /// Expected value is 'Stream'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [datasource].
  pulumi.Output<StreamInputPropertiesResponseDatasourceUnion?>?
  get datasourceValue => switch (datasource) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<StreamInputPropertiesResponseDatasourceUnion?>(
        input,
        (value) => value == null
            ? null
            : StreamInputPropertiesResponseDatasourceUnion.fromValue(value),
      ),
  };

  /// Typed view of [serialization].
  pulumi.Output<StreamInputPropertiesResponseSerializationUnion?>?
  get serializationValue => switch (serialization) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<StreamInputPropertiesResponseSerializationUnion?>(
        input,
        (value) => value == null
            ? null
            : StreamInputPropertiesResponseSerializationUnion.fromValue(value),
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
sealed class StreamInputPropertiesResponseDatasourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StreamInputPropertiesResponseDatasourceUnion item => item,
    GatewayMessageBusStreamInputDataSourceResponse item =>
      StreamInputPropertiesResponseDatasourceUnionAsGatewayMessageBusStreamInputDataSourceResponse(
        item,
      ),
    IoTHubStreamInputDataSourceResponse item =>
      StreamInputPropertiesResponseDatasourceUnionAsIoTHubStreamInputDataSourceResponse(
        item,
      ),
    EventHubV2StreamInputDataSourceResponse item =>
      StreamInputPropertiesResponseDatasourceUnionAsEventHubV2StreamInputDataSourceResponse(
        item,
      ),
    EventHubStreamInputDataSourceResponse item =>
      StreamInputPropertiesResponseDatasourceUnionAsEventHubStreamInputDataSourceResponse(
        item,
      ),
    BlobStreamInputDataSourceResponse item =>
      StreamInputPropertiesResponseDatasourceUnionAsBlobStreamInputDataSourceResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StreamInputPropertiesResponseDatasourceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StreamInputPropertiesResponseDatasourceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'GatewayMessageBus' =>
      StreamInputPropertiesResponseDatasourceUnionAsGatewayMessageBusStreamInputDataSourceResponse(
        GatewayMessageBusStreamInputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Devices/IotHubs' =>
      StreamInputPropertiesResponseDatasourceUnionAsIoTHubStreamInputDataSourceResponse(
        IoTHubStreamInputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.EventHub/EventHub' =>
      StreamInputPropertiesResponseDatasourceUnionAsEventHubV2StreamInputDataSourceResponse(
        EventHubV2StreamInputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.ServiceBus/EventHub' =>
      StreamInputPropertiesResponseDatasourceUnionAsEventHubStreamInputDataSourceResponse(
        EventHubStreamInputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Storage/Blob' =>
      StreamInputPropertiesResponseDatasourceUnionAsBlobStreamInputDataSourceResponse(
        BlobStreamInputDataSourceResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StreamInputPropertiesResponseDatasourceUnion discriminator',
    ),
  };
}

final class const StreamInputPropertiesResponseDatasourceUnionAsGatewayMessageBusStreamInputDataSourceResponse(
  final GatewayMessageBusStreamInputDataSourceResponse value,
) extends StreamInputPropertiesResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GatewayMessageBus',
    ...value.toMap(),
  };
}

final class const StreamInputPropertiesResponseDatasourceUnionAsIoTHubStreamInputDataSourceResponse(
  final IoTHubStreamInputDataSourceResponse value,
) extends StreamInputPropertiesResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Devices/IotHubs',
    ...value.toMap(),
  };
}

final class const StreamInputPropertiesResponseDatasourceUnionAsEventHubV2StreamInputDataSourceResponse(
  final EventHubV2StreamInputDataSourceResponse value,
) extends StreamInputPropertiesResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.EventHub/EventHub',
    ...value.toMap(),
  };
}

final class const StreamInputPropertiesResponseDatasourceUnionAsEventHubStreamInputDataSourceResponse(
  final EventHubStreamInputDataSourceResponse value,
) extends StreamInputPropertiesResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/EventHub',
    ...value.toMap(),
  };
}

final class const StreamInputPropertiesResponseDatasourceUnionAsBlobStreamInputDataSourceResponse(
  final BlobStreamInputDataSourceResponse value,
) extends StreamInputPropertiesResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/Blob',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class StreamInputPropertiesResponseSerializationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StreamInputPropertiesResponseSerializationUnion item => item,
    AvroSerializationResponse item =>
      StreamInputPropertiesResponseSerializationUnionAsAvroSerializationResponse(
        item,
      ),
    CsvSerializationResponse item =>
      StreamInputPropertiesResponseSerializationUnionAsCsvSerializationResponse(
        item,
      ),
    JsonSerializationResponse item =>
      StreamInputPropertiesResponseSerializationUnionAsJsonSerializationResponse(
        item,
      ),
    ParquetSerializationResponse item =>
      StreamInputPropertiesResponseSerializationUnionAsParquetSerializationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StreamInputPropertiesResponseSerializationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StreamInputPropertiesResponseSerializationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Avro' =>
      StreamInputPropertiesResponseSerializationUnionAsAvroSerializationResponse(
        AvroSerializationResponse.fromMap(map),
      ),
    'Csv' =>
      StreamInputPropertiesResponseSerializationUnionAsCsvSerializationResponse(
        CsvSerializationResponse.fromMap(map),
      ),
    'Json' =>
      StreamInputPropertiesResponseSerializationUnionAsJsonSerializationResponse(
        JsonSerializationResponse.fromMap(map),
      ),
    'Parquet' =>
      StreamInputPropertiesResponseSerializationUnionAsParquetSerializationResponse(
        ParquetSerializationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StreamInputPropertiesResponseSerializationUnion discriminator',
    ),
  };
}

final class const StreamInputPropertiesResponseSerializationUnionAsAvroSerializationResponse(
  final AvroSerializationResponse value,
) extends StreamInputPropertiesResponseSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Avro', ...value.toMap()};
}

final class const StreamInputPropertiesResponseSerializationUnionAsCsvSerializationResponse(
  final CsvSerializationResponse value,
) extends StreamInputPropertiesResponseSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Csv', ...value.toMap()};
}

final class const StreamInputPropertiesResponseSerializationUnionAsJsonSerializationResponse(
  final JsonSerializationResponse value,
) extends StreamInputPropertiesResponseSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Json', ...value.toMap()};
}

final class const StreamInputPropertiesResponseSerializationUnionAsParquetSerializationResponse(
  final ParquetSerializationResponse value,
) extends StreamInputPropertiesResponseSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Parquet', ...value.toMap()};
}
