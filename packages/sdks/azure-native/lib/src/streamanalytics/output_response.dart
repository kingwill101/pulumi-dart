import 'package:pulumi/pulumi.dart' as pulumi;

import 'avro_serialization_response.dart';
import 'azure_data_lake_store_output_data_source_response.dart';
import 'azure_function_output_data_source_response.dart';
import 'azure_sql_database_output_data_source_response.dart';
import 'azure_synapse_output_data_source_response.dart';
import 'azure_table_output_data_source_response.dart';
import 'blob_output_data_source_response.dart';
import 'csv_serialization_response.dart';
import 'diagnostics_response.dart';
import 'document_db_output_data_source_response.dart';
import 'event_hub_output_data_source_response.dart';
import 'event_hub_v2_output_data_source_response.dart';
import 'gateway_message_bus_output_data_source_response.dart';
import 'json_serialization_response.dart';
import 'parquet_serialization_response.dart';
import 'power_bioutput_data_source_response.dart';
import 'service_bus_queue_output_data_source_response.dart';
import 'service_bus_topic_output_data_source_response.dart';

/// An output object, containing all information associated with the named output. All outputs are contained under a streaming job.
class const OutputResponse({
  /// Describes the data source that output will be written to. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? datasource,

  /// Describes conditions applicable to the Input, Output, or the job overall, that warrant customer attention.
  required final pulumi.Input<DiagnosticsResponse> diagnostics,

  /// The current entity tag for the output. This is an opaque string. You can use it to detect whether the resource has changed between requests. You can also use it in the If-Match or If-None-Match headers for write operations for optimistic concurrency.
  required final pulumi.Input<String> etag,

  /// Resource Id
  required final pulumi.Input<String> id,

  /// Resource name
  final pulumi.Input<String?>? name,

  /// Describes how data from an input is serialized or how data is serialized when written to an output. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? serialization,

  /// The size window to constrain a Stream Analytics output to.
  final pulumi.Input<int?>? sizeWindow,

  /// The time frame for filtering Stream Analytics job outputs.
  final pulumi.Input<String?>? timeWindow,

  /// Resource type
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [datasource].
  pulumi.Output<OutputResponseDatasourceUnion?>? get datasourceValue =>
      switch (datasource) {
        null => null,
        final input => pulumi.decodeUnionInput<OutputResponseDatasourceUnion?>(
          input,
          (value) => value == null
              ? null
              : OutputResponseDatasourceUnion.fromValue(value),
        ),
      };

  /// Typed view of [serialization].
  pulumi.Output<OutputResponseSerializationUnion?>? get serializationValue =>
      switch (serialization) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<OutputResponseSerializationUnion?>(
            input,
            (value) => value == null
                ? null
                : OutputResponseSerializationUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasource': ?datasource,
      'diagnostics':
          pulumi.Input.mapInputValue<DiagnosticsResponse, Map<String, dynamic>>(
            diagnostics,
            (value) => value.toMap(),
          ),
      'etag': etag,
      'id': id,
      'name': ?name,
      'serialization': ?serialization,
      'sizeWindow': ?sizeWindow,
      'timeWindow': ?timeWindow,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasource: pulumi.decodeOptionalInput(
        map['datasource'],
        (value) => value,
      ),
      diagnostics: pulumi.decodeObjectInput(
        map['diagnostics'],
        DiagnosticsResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serialization: pulumi.decodeOptionalInput(
        map['serialization'],
        (value) => value,
      ),
      sizeWindow: pulumi.decodeOptionalInput(
        map['sizeWindow'],
        pulumi.decodeInt,
      ),
      timeWindow: pulumi.decodeOptionalInput(
        map['timeWindow'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class OutputResponseDatasourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    OutputResponseDatasourceUnion item => item,
    GatewayMessageBusOutputDataSourceResponse item =>
      OutputResponseDatasourceUnionAsGatewayMessageBusOutputDataSourceResponse(
        item,
      ),
    AzureFunctionOutputDataSourceResponse item =>
      OutputResponseDatasourceUnionAsAzureFunctionOutputDataSourceResponse(
        item,
      ),
    AzureDataLakeStoreOutputDataSourceResponse item =>
      OutputResponseDatasourceUnionAsAzureDataLakeStoreOutputDataSourceResponse(
        item,
      ),
    EventHubV2OutputDataSourceResponse item =>
      OutputResponseDatasourceUnionAsEventHubV2OutputDataSourceResponse(item),
    EventHubOutputDataSourceResponse item =>
      OutputResponseDatasourceUnionAsEventHubOutputDataSourceResponse(item),
    ServiceBusQueueOutputDataSourceResponse item =>
      OutputResponseDatasourceUnionAsServiceBusQueueOutputDataSourceResponse(
        item,
      ),
    ServiceBusTopicOutputDataSourceResponse item =>
      OutputResponseDatasourceUnionAsServiceBusTopicOutputDataSourceResponse(
        item,
      ),
    AzureSynapseOutputDataSourceResponse item =>
      OutputResponseDatasourceUnionAsAzureSynapseOutputDataSourceResponse(item),
    AzureSqlDatabaseOutputDataSourceResponse item =>
      OutputResponseDatasourceUnionAsAzureSqlDatabaseOutputDataSourceResponse(
        item,
      ),
    BlobOutputDataSourceResponse item =>
      OutputResponseDatasourceUnionAsBlobOutputDataSourceResponse(item),
    DocumentDbOutputDataSourceResponse item =>
      OutputResponseDatasourceUnionAsDocumentDbOutputDataSourceResponse(item),
    AzureTableOutputDataSourceResponse item =>
      OutputResponseDatasourceUnionAsAzureTableOutputDataSourceResponse(item),
    PowerBIOutputDataSourceResponse item =>
      OutputResponseDatasourceUnionAsPowerBIOutputDataSourceResponse(item),
    Map map => pulumi.decodeObject(map, OutputResponseDatasourceUnion.fromMap),
    _ => throw FormatException('Invalid OutputResponseDatasourceUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'GatewayMessageBus' =>
      OutputResponseDatasourceUnionAsGatewayMessageBusOutputDataSourceResponse(
        GatewayMessageBusOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.AzureFunction' =>
      OutputResponseDatasourceUnionAsAzureFunctionOutputDataSourceResponse(
        AzureFunctionOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.DataLake/Accounts' =>
      OutputResponseDatasourceUnionAsAzureDataLakeStoreOutputDataSourceResponse(
        AzureDataLakeStoreOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.EventHub/EventHub' =>
      OutputResponseDatasourceUnionAsEventHubV2OutputDataSourceResponse(
        EventHubV2OutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.ServiceBus/EventHub' =>
      OutputResponseDatasourceUnionAsEventHubOutputDataSourceResponse(
        EventHubOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.ServiceBus/Queue' =>
      OutputResponseDatasourceUnionAsServiceBusQueueOutputDataSourceResponse(
        ServiceBusQueueOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.ServiceBus/Topic' =>
      OutputResponseDatasourceUnionAsServiceBusTopicOutputDataSourceResponse(
        ServiceBusTopicOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Sql/Server/DataWarehouse' =>
      OutputResponseDatasourceUnionAsAzureSynapseOutputDataSourceResponse(
        AzureSynapseOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Sql/Server/Database' =>
      OutputResponseDatasourceUnionAsAzureSqlDatabaseOutputDataSourceResponse(
        AzureSqlDatabaseOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Storage/Blob' =>
      OutputResponseDatasourceUnionAsBlobOutputDataSourceResponse(
        BlobOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Storage/DocumentDB' =>
      OutputResponseDatasourceUnionAsDocumentDbOutputDataSourceResponse(
        DocumentDbOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Storage/Table' =>
      OutputResponseDatasourceUnionAsAzureTableOutputDataSourceResponse(
        AzureTableOutputDataSourceResponse.fromMap(map),
      ),
    'PowerBI' => OutputResponseDatasourceUnionAsPowerBIOutputDataSourceResponse(
      PowerBIOutputDataSourceResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown OutputResponseDatasourceUnion discriminator',
    ),
  };
}

final class const OutputResponseDatasourceUnionAsGatewayMessageBusOutputDataSourceResponse(
  final GatewayMessageBusOutputDataSourceResponse value,
) extends OutputResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GatewayMessageBus',
    ...value.toMap(),
  };
}

final class const OutputResponseDatasourceUnionAsAzureFunctionOutputDataSourceResponse(
  final AzureFunctionOutputDataSourceResponse value,
) extends OutputResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.AzureFunction',
    ...value.toMap(),
  };
}

final class const OutputResponseDatasourceUnionAsAzureDataLakeStoreOutputDataSourceResponse(
  final AzureDataLakeStoreOutputDataSourceResponse value,
) extends OutputResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.DataLake/Accounts',
    ...value.toMap(),
  };
}

final class const OutputResponseDatasourceUnionAsEventHubV2OutputDataSourceResponse(
  final EventHubV2OutputDataSourceResponse value,
) extends OutputResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.EventHub/EventHub',
    ...value.toMap(),
  };
}

final class const OutputResponseDatasourceUnionAsEventHubOutputDataSourceResponse(
  final EventHubOutputDataSourceResponse value,
) extends OutputResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/EventHub',
    ...value.toMap(),
  };
}

final class const OutputResponseDatasourceUnionAsServiceBusQueueOutputDataSourceResponse(
  final ServiceBusQueueOutputDataSourceResponse value,
) extends OutputResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/Queue',
    ...value.toMap(),
  };
}

final class const OutputResponseDatasourceUnionAsServiceBusTopicOutputDataSourceResponse(
  final ServiceBusTopicOutputDataSourceResponse value,
) extends OutputResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/Topic',
    ...value.toMap(),
  };
}

final class const OutputResponseDatasourceUnionAsAzureSynapseOutputDataSourceResponse(
  final AzureSynapseOutputDataSourceResponse value,
) extends OutputResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Sql/Server/DataWarehouse',
    ...value.toMap(),
  };
}

final class const OutputResponseDatasourceUnionAsAzureSqlDatabaseOutputDataSourceResponse(
  final AzureSqlDatabaseOutputDataSourceResponse value,
) extends OutputResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Sql/Server/Database',
    ...value.toMap(),
  };
}

final class const OutputResponseDatasourceUnionAsBlobOutputDataSourceResponse(
  final BlobOutputDataSourceResponse value,
) extends OutputResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/Blob',
    ...value.toMap(),
  };
}

final class const OutputResponseDatasourceUnionAsDocumentDbOutputDataSourceResponse(
  final DocumentDbOutputDataSourceResponse value,
) extends OutputResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/DocumentDB',
    ...value.toMap(),
  };
}

final class const OutputResponseDatasourceUnionAsAzureTableOutputDataSourceResponse(
  final AzureTableOutputDataSourceResponse value,
) extends OutputResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/Table',
    ...value.toMap(),
  };
}

final class const OutputResponseDatasourceUnionAsPowerBIOutputDataSourceResponse(
  final PowerBIOutputDataSourceResponse value,
) extends OutputResponseDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PowerBI', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class OutputResponseSerializationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    OutputResponseSerializationUnion item => item,
    AvroSerializationResponse item =>
      OutputResponseSerializationUnionAsAvroSerializationResponse(item),
    CsvSerializationResponse item =>
      OutputResponseSerializationUnionAsCsvSerializationResponse(item),
    JsonSerializationResponse item =>
      OutputResponseSerializationUnionAsJsonSerializationResponse(item),
    ParquetSerializationResponse item =>
      OutputResponseSerializationUnionAsParquetSerializationResponse(item),
    Map map => pulumi.decodeObject(
      map,
      OutputResponseSerializationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid OutputResponseSerializationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Avro' => OutputResponseSerializationUnionAsAvroSerializationResponse(
      AvroSerializationResponse.fromMap(map),
    ),
    'Csv' => OutputResponseSerializationUnionAsCsvSerializationResponse(
      CsvSerializationResponse.fromMap(map),
    ),
    'Json' => OutputResponseSerializationUnionAsJsonSerializationResponse(
      JsonSerializationResponse.fromMap(map),
    ),
    'Parquet' => OutputResponseSerializationUnionAsParquetSerializationResponse(
      ParquetSerializationResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown OutputResponseSerializationUnion discriminator',
    ),
  };
}

final class const OutputResponseSerializationUnionAsAvroSerializationResponse(
  final AvroSerializationResponse value,
) extends OutputResponseSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Avro', ...value.toMap()};
}

final class const OutputResponseSerializationUnionAsCsvSerializationResponse(
  final CsvSerializationResponse value,
) extends OutputResponseSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Csv', ...value.toMap()};
}

final class const OutputResponseSerializationUnionAsJsonSerializationResponse(
  final JsonSerializationResponse value,
) extends OutputResponseSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Json', ...value.toMap()};
}

final class const OutputResponseSerializationUnionAsParquetSerializationResponse(
  final ParquetSerializationResponse value,
) extends OutputResponseSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Parquet', ...value.toMap()};
}
