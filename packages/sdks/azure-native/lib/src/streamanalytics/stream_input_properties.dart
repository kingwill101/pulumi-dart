import 'package:pulumi/pulumi.dart' as pulumi;

import 'avro_serialization.dart';
import 'blob_stream_input_data_source.dart';
import 'compression.dart';
import 'csv_serialization.dart';
import 'event_hub_stream_input_data_source.dart';
import 'event_hub_v2_stream_input_data_source.dart';
import 'gateway_message_bus_stream_input_data_source.dart';
import 'io_thub_stream_input_data_source.dart';
import 'json_serialization.dart';
import 'parquet_serialization.dart';

/// The properties that are associated with an input containing stream data.
class const StreamInputProperties({
  /// Describes how input data is compressed
  final pulumi.Input<Compression?>? compression,

  /// Describes an input data source that contains stream data. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? datasource,

  /// partitionKey Describes a key in the input data which is used for partitioning the input data
  final pulumi.Input<String?>? partitionKey,

  /// Describes how data from an input is serialized or how data is serialized when written to an output. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? serialization,

  /// Indicates whether the input is a source of reference data or stream data. Required on PUT (CreateOrReplace) requests.
  /// Expected value is 'Stream'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [datasource].
  pulumi.Output<StreamInputPropertiesDatasourceUnion?>? get datasourceValue =>
      switch (datasource) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<StreamInputPropertiesDatasourceUnion?>(
            input,
            (value) => value == null
                ? null
                : StreamInputPropertiesDatasourceUnion.fromValue(value),
          ),
      };

  /// Typed view of [serialization].
  pulumi.Output<StreamInputPropertiesSerializationUnion?>?
  get serializationValue => switch (serialization) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<StreamInputPropertiesSerializationUnion?>(
        input,
        (value) => value == null
            ? null
            : StreamInputPropertiesSerializationUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            Compression,
            Map<String, dynamic>
          >(compression, (value) => value.toMap()),
      'datasource': ?datasource,
      'partitionKey': ?partitionKey,
      'serialization': ?serialization,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeOptionalObjectInput(
        map['compression'],
        Compression.fromMap,
      ),
      datasource: pulumi.decodeOptionalInput(
        map['datasource'],
        (value) => value,
      ),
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
sealed class StreamInputPropertiesDatasourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StreamInputPropertiesDatasourceUnion item => item,
    GatewayMessageBusStreamInputDataSource item =>
      StreamInputPropertiesDatasourceUnionAsGatewayMessageBusStreamInputDataSource(
        item,
      ),
    IoTHubStreamInputDataSource item =>
      StreamInputPropertiesDatasourceUnionAsIoTHubStreamInputDataSource(item),
    EventHubV2StreamInputDataSource item =>
      StreamInputPropertiesDatasourceUnionAsEventHubV2StreamInputDataSource(
        item,
      ),
    EventHubStreamInputDataSource item =>
      StreamInputPropertiesDatasourceUnionAsEventHubStreamInputDataSource(item),
    BlobStreamInputDataSource item =>
      StreamInputPropertiesDatasourceUnionAsBlobStreamInputDataSource(item),
    Map map => pulumi.decodeObject(
      map,
      StreamInputPropertiesDatasourceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StreamInputPropertiesDatasourceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'GatewayMessageBus' =>
      StreamInputPropertiesDatasourceUnionAsGatewayMessageBusStreamInputDataSource(
        GatewayMessageBusStreamInputDataSource.fromMap(map),
      ),
    'Microsoft.Devices/IotHubs' =>
      StreamInputPropertiesDatasourceUnionAsIoTHubStreamInputDataSource(
        IoTHubStreamInputDataSource.fromMap(map),
      ),
    'Microsoft.EventHub/EventHub' =>
      StreamInputPropertiesDatasourceUnionAsEventHubV2StreamInputDataSource(
        EventHubV2StreamInputDataSource.fromMap(map),
      ),
    'Microsoft.ServiceBus/EventHub' =>
      StreamInputPropertiesDatasourceUnionAsEventHubStreamInputDataSource(
        EventHubStreamInputDataSource.fromMap(map),
      ),
    'Microsoft.Storage/Blob' =>
      StreamInputPropertiesDatasourceUnionAsBlobStreamInputDataSource(
        BlobStreamInputDataSource.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StreamInputPropertiesDatasourceUnion discriminator',
    ),
  };
}

final class const StreamInputPropertiesDatasourceUnionAsGatewayMessageBusStreamInputDataSource(
  final GatewayMessageBusStreamInputDataSource value,
) extends StreamInputPropertiesDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GatewayMessageBus',
    ...value.toMap(),
  };
}

final class const StreamInputPropertiesDatasourceUnionAsIoTHubStreamInputDataSource(
  final IoTHubStreamInputDataSource value,
) extends StreamInputPropertiesDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Devices/IotHubs',
    ...value.toMap(),
  };
}

final class const StreamInputPropertiesDatasourceUnionAsEventHubV2StreamInputDataSource(
  final EventHubV2StreamInputDataSource value,
) extends StreamInputPropertiesDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.EventHub/EventHub',
    ...value.toMap(),
  };
}

final class const StreamInputPropertiesDatasourceUnionAsEventHubStreamInputDataSource(
  final EventHubStreamInputDataSource value,
) extends StreamInputPropertiesDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/EventHub',
    ...value.toMap(),
  };
}

final class const StreamInputPropertiesDatasourceUnionAsBlobStreamInputDataSource(
  final BlobStreamInputDataSource value,
) extends StreamInputPropertiesDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/Blob',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class StreamInputPropertiesSerializationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StreamInputPropertiesSerializationUnion item => item,
    AvroSerialization item =>
      StreamInputPropertiesSerializationUnionAsAvroSerialization(item),
    CsvSerialization item =>
      StreamInputPropertiesSerializationUnionAsCsvSerialization(item),
    JsonSerialization item =>
      StreamInputPropertiesSerializationUnionAsJsonSerialization(item),
    ParquetSerialization item =>
      StreamInputPropertiesSerializationUnionAsParquetSerialization(item),
    Map map => pulumi.decodeObject(
      map,
      StreamInputPropertiesSerializationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StreamInputPropertiesSerializationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Avro' => StreamInputPropertiesSerializationUnionAsAvroSerialization(
      AvroSerialization.fromMap(map),
    ),
    'Csv' => StreamInputPropertiesSerializationUnionAsCsvSerialization(
      CsvSerialization.fromMap(map),
    ),
    'Json' => StreamInputPropertiesSerializationUnionAsJsonSerialization(
      JsonSerialization.fromMap(map),
    ),
    'Parquet' => StreamInputPropertiesSerializationUnionAsParquetSerialization(
      ParquetSerialization.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown StreamInputPropertiesSerializationUnion discriminator',
    ),
  };
}

final class const StreamInputPropertiesSerializationUnionAsAvroSerialization(
  final AvroSerialization value,
) extends StreamInputPropertiesSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Avro', ...value.toMap()};
}

final class const StreamInputPropertiesSerializationUnionAsCsvSerialization(
  final CsvSerialization value,
) extends StreamInputPropertiesSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Csv', ...value.toMap()};
}

final class const StreamInputPropertiesSerializationUnionAsJsonSerialization(
  final JsonSerialization value,
) extends StreamInputPropertiesSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Json', ...value.toMap()};
}

final class const StreamInputPropertiesSerializationUnionAsParquetSerialization(
  final ParquetSerialization value,
) extends StreamInputPropertiesSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Parquet', ...value.toMap()};
}
