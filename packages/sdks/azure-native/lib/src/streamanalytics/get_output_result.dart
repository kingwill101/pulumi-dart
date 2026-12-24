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

/// Result data returned by getOutput.
class const GetOutputResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Describes the data source that output will be written to. Required on PUT (CreateOrReplace) requests.
  final dynamic datasource,

  /// Describes conditions applicable to the Input, Output, or the job overall, that warrant customer attention.
  final DiagnosticsResponse? diagnostics,

  /// The current entity tag for the output. This is an opaque string. You can use it to detect whether the resource has changed between requests. You can also use it in the If-Match or If-None-Match headers for write operations for optimistic concurrency.
  final String? etag,

  /// Resource Id
  final String? id,

  /// Resource name
  final String? name,

  /// Describes how data from an input is serialized or how data is serialized when written to an output. Required on PUT (CreateOrReplace) requests.
  final dynamic serialization,

  /// The size window to constrain a Stream Analytics output to.
  final int? sizeWindow,

  /// The time frame for filtering Stream Analytics job outputs.
  final String? timeWindow,

  /// Resource type
  final String? type,
}) {
  /// Typed view of [datasource].
  GetOutputResultDatasourceUnion? get datasourceValue => pulumi.decodeOptional(
    datasource,
    GetOutputResultDatasourceUnion.fromValue,
  );

  /// Typed view of [serialization].
  GetOutputResultSerializationUnion? get serializationValue =>
      pulumi.decodeOptional(
        serialization,
        GetOutputResultSerializationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'datasource': ?datasource,
      'diagnostics': ?diagnostics?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'serialization': ?serialization,
      'sizeWindow': ?sizeWindow,
      'timeWindow': ?timeWindow,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      datasource: pulumi.decodeOptional(map['datasource'], (value) => value),
      diagnostics: pulumi.decodeNullableObject(
        map['diagnostics'],
        DiagnosticsResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serialization: pulumi.decodeOptional(
        map['serialization'],
        (value) => value,
      ),
      sizeWindow: pulumi.decodeOptional(map['sizeWindow'], pulumi.decodeInt),
      timeWindow: pulumi.decodeOptional(map['timeWindow'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetOutputResultDatasourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetOutputResultDatasourceUnion item => item,
    GatewayMessageBusOutputDataSourceResponse item =>
      GetOutputResultDatasourceUnionAsGatewayMessageBusOutputDataSourceResponse(
        item,
      ),
    AzureFunctionOutputDataSourceResponse item =>
      GetOutputResultDatasourceUnionAsAzureFunctionOutputDataSourceResponse(
        item,
      ),
    AzureDataLakeStoreOutputDataSourceResponse item =>
      GetOutputResultDatasourceUnionAsAzureDataLakeStoreOutputDataSourceResponse(
        item,
      ),
    EventHubV2OutputDataSourceResponse item =>
      GetOutputResultDatasourceUnionAsEventHubV2OutputDataSourceResponse(item),
    EventHubOutputDataSourceResponse item =>
      GetOutputResultDatasourceUnionAsEventHubOutputDataSourceResponse(item),
    ServiceBusQueueOutputDataSourceResponse item =>
      GetOutputResultDatasourceUnionAsServiceBusQueueOutputDataSourceResponse(
        item,
      ),
    ServiceBusTopicOutputDataSourceResponse item =>
      GetOutputResultDatasourceUnionAsServiceBusTopicOutputDataSourceResponse(
        item,
      ),
    AzureSynapseOutputDataSourceResponse item =>
      GetOutputResultDatasourceUnionAsAzureSynapseOutputDataSourceResponse(
        item,
      ),
    AzureSqlDatabaseOutputDataSourceResponse item =>
      GetOutputResultDatasourceUnionAsAzureSqlDatabaseOutputDataSourceResponse(
        item,
      ),
    BlobOutputDataSourceResponse item =>
      GetOutputResultDatasourceUnionAsBlobOutputDataSourceResponse(item),
    DocumentDbOutputDataSourceResponse item =>
      GetOutputResultDatasourceUnionAsDocumentDbOutputDataSourceResponse(item),
    AzureTableOutputDataSourceResponse item =>
      GetOutputResultDatasourceUnionAsAzureTableOutputDataSourceResponse(item),
    PowerBIOutputDataSourceResponse item =>
      GetOutputResultDatasourceUnionAsPowerBIOutputDataSourceResponse(item),
    Map map => pulumi.decodeObject(map, GetOutputResultDatasourceUnion.fromMap),
    _ => throw FormatException('Invalid GetOutputResultDatasourceUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'GatewayMessageBus' =>
      GetOutputResultDatasourceUnionAsGatewayMessageBusOutputDataSourceResponse(
        GatewayMessageBusOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.AzureFunction' =>
      GetOutputResultDatasourceUnionAsAzureFunctionOutputDataSourceResponse(
        AzureFunctionOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.DataLake/Accounts' =>
      GetOutputResultDatasourceUnionAsAzureDataLakeStoreOutputDataSourceResponse(
        AzureDataLakeStoreOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.EventHub/EventHub' =>
      GetOutputResultDatasourceUnionAsEventHubV2OutputDataSourceResponse(
        EventHubV2OutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.ServiceBus/EventHub' =>
      GetOutputResultDatasourceUnionAsEventHubOutputDataSourceResponse(
        EventHubOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.ServiceBus/Queue' =>
      GetOutputResultDatasourceUnionAsServiceBusQueueOutputDataSourceResponse(
        ServiceBusQueueOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.ServiceBus/Topic' =>
      GetOutputResultDatasourceUnionAsServiceBusTopicOutputDataSourceResponse(
        ServiceBusTopicOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Sql/Server/DataWarehouse' =>
      GetOutputResultDatasourceUnionAsAzureSynapseOutputDataSourceResponse(
        AzureSynapseOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Sql/Server/Database' =>
      GetOutputResultDatasourceUnionAsAzureSqlDatabaseOutputDataSourceResponse(
        AzureSqlDatabaseOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Storage/Blob' =>
      GetOutputResultDatasourceUnionAsBlobOutputDataSourceResponse(
        BlobOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Storage/DocumentDB' =>
      GetOutputResultDatasourceUnionAsDocumentDbOutputDataSourceResponse(
        DocumentDbOutputDataSourceResponse.fromMap(map),
      ),
    'Microsoft.Storage/Table' =>
      GetOutputResultDatasourceUnionAsAzureTableOutputDataSourceResponse(
        AzureTableOutputDataSourceResponse.fromMap(map),
      ),
    'PowerBI' =>
      GetOutputResultDatasourceUnionAsPowerBIOutputDataSourceResponse(
        PowerBIOutputDataSourceResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetOutputResultDatasourceUnion discriminator',
    ),
  };
}

final class const GetOutputResultDatasourceUnionAsGatewayMessageBusOutputDataSourceResponse(
  final GatewayMessageBusOutputDataSourceResponse value,
) extends GetOutputResultDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GatewayMessageBus',
    ...value.toMap(),
  };
}

final class const GetOutputResultDatasourceUnionAsAzureFunctionOutputDataSourceResponse(
  final AzureFunctionOutputDataSourceResponse value,
) extends GetOutputResultDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.AzureFunction',
    ...value.toMap(),
  };
}

final class const GetOutputResultDatasourceUnionAsAzureDataLakeStoreOutputDataSourceResponse(
  final AzureDataLakeStoreOutputDataSourceResponse value,
) extends GetOutputResultDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.DataLake/Accounts',
    ...value.toMap(),
  };
}

final class const GetOutputResultDatasourceUnionAsEventHubV2OutputDataSourceResponse(
  final EventHubV2OutputDataSourceResponse value,
) extends GetOutputResultDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.EventHub/EventHub',
    ...value.toMap(),
  };
}

final class const GetOutputResultDatasourceUnionAsEventHubOutputDataSourceResponse(
  final EventHubOutputDataSourceResponse value,
) extends GetOutputResultDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/EventHub',
    ...value.toMap(),
  };
}

final class const GetOutputResultDatasourceUnionAsServiceBusQueueOutputDataSourceResponse(
  final ServiceBusQueueOutputDataSourceResponse value,
) extends GetOutputResultDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/Queue',
    ...value.toMap(),
  };
}

final class const GetOutputResultDatasourceUnionAsServiceBusTopicOutputDataSourceResponse(
  final ServiceBusTopicOutputDataSourceResponse value,
) extends GetOutputResultDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/Topic',
    ...value.toMap(),
  };
}

final class const GetOutputResultDatasourceUnionAsAzureSynapseOutputDataSourceResponse(
  final AzureSynapseOutputDataSourceResponse value,
) extends GetOutputResultDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Sql/Server/DataWarehouse',
    ...value.toMap(),
  };
}

final class const GetOutputResultDatasourceUnionAsAzureSqlDatabaseOutputDataSourceResponse(
  final AzureSqlDatabaseOutputDataSourceResponse value,
) extends GetOutputResultDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Sql/Server/Database',
    ...value.toMap(),
  };
}

final class const GetOutputResultDatasourceUnionAsBlobOutputDataSourceResponse(
  final BlobOutputDataSourceResponse value,
) extends GetOutputResultDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/Blob',
    ...value.toMap(),
  };
}

final class const GetOutputResultDatasourceUnionAsDocumentDbOutputDataSourceResponse(
  final DocumentDbOutputDataSourceResponse value,
) extends GetOutputResultDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/DocumentDB',
    ...value.toMap(),
  };
}

final class const GetOutputResultDatasourceUnionAsAzureTableOutputDataSourceResponse(
  final AzureTableOutputDataSourceResponse value,
) extends GetOutputResultDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/Table',
    ...value.toMap(),
  };
}

final class const GetOutputResultDatasourceUnionAsPowerBIOutputDataSourceResponse(
  final PowerBIOutputDataSourceResponse value,
) extends GetOutputResultDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PowerBI', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GetOutputResultSerializationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetOutputResultSerializationUnion item => item,
    AvroSerializationResponse item =>
      GetOutputResultSerializationUnionAsAvroSerializationResponse(item),
    CsvSerializationResponse item =>
      GetOutputResultSerializationUnionAsCsvSerializationResponse(item),
    JsonSerializationResponse item =>
      GetOutputResultSerializationUnionAsJsonSerializationResponse(item),
    ParquetSerializationResponse item =>
      GetOutputResultSerializationUnionAsParquetSerializationResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetOutputResultSerializationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetOutputResultSerializationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Avro' => GetOutputResultSerializationUnionAsAvroSerializationResponse(
      AvroSerializationResponse.fromMap(map),
    ),
    'Csv' => GetOutputResultSerializationUnionAsCsvSerializationResponse(
      CsvSerializationResponse.fromMap(map),
    ),
    'Json' => GetOutputResultSerializationUnionAsJsonSerializationResponse(
      JsonSerializationResponse.fromMap(map),
    ),
    'Parquet' =>
      GetOutputResultSerializationUnionAsParquetSerializationResponse(
        ParquetSerializationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetOutputResultSerializationUnion discriminator',
    ),
  };
}

final class const GetOutputResultSerializationUnionAsAvroSerializationResponse(
  final AvroSerializationResponse value,
) extends GetOutputResultSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Avro', ...value.toMap()};
}

final class const GetOutputResultSerializationUnionAsCsvSerializationResponse(
  final CsvSerializationResponse value,
) extends GetOutputResultSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Csv', ...value.toMap()};
}

final class const GetOutputResultSerializationUnionAsJsonSerializationResponse(
  final JsonSerializationResponse value,
) extends GetOutputResultSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Json', ...value.toMap()};
}

final class const GetOutputResultSerializationUnionAsParquetSerializationResponse(
  final ParquetSerializationResponse value,
) extends GetOutputResultSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Parquet', ...value.toMap()};
}
