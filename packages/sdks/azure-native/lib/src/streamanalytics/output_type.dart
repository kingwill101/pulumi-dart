import 'package:pulumi/pulumi.dart' as pulumi;

import 'avro_serialization.dart';
import 'azure_data_lake_store_output_data_source.dart';
import 'azure_function_output_data_source.dart';
import 'azure_sql_database_output_data_source.dart';
import 'azure_synapse_output_data_source.dart';
import 'azure_table_output_data_source.dart';
import 'blob_output_data_source.dart';
import 'csv_serialization.dart';
import 'document_db_output_data_source.dart';
import 'event_hub_output_data_source.dart';
import 'event_hub_v2_output_data_source.dart';
import 'gateway_message_bus_output_data_source.dart';
import 'json_serialization.dart';
import 'parquet_serialization.dart';
import 'power_bioutput_data_source.dart';
import 'service_bus_queue_output_data_source.dart';
import 'service_bus_topic_output_data_source.dart';

/// An output object, containing all information associated with the named output. All outputs are contained under a streaming job.
class const OutputType({
  /// Describes the data source that output will be written to. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? datasource,

  /// Resource name
  final pulumi.Input<String?>? name,

  /// Describes how data from an input is serialized or how data is serialized when written to an output. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? serialization,

  /// The size window to constrain a Stream Analytics output to.
  final pulumi.Input<int?>? sizeWindow,

  /// The time frame for filtering Stream Analytics job outputs.
  final pulumi.Input<String?>? timeWindow,
}) {
  /// Typed view of [datasource].
  pulumi.Output<OutputTypeDatasourceUnion?>? get datasourceValue =>
      switch (datasource) {
        null => null,
        final input => pulumi.decodeUnionInput<OutputTypeDatasourceUnion?>(
          input,
          (value) =>
              value == null ? null : OutputTypeDatasourceUnion.fromValue(value),
        ),
      };

  /// Typed view of [serialization].
  pulumi.Output<OutputTypeSerializationUnion?>? get serializationValue =>
      switch (serialization) {
        null => null,
        final input => pulumi.decodeUnionInput<OutputTypeSerializationUnion?>(
          input,
          (value) => value == null
              ? null
              : OutputTypeSerializationUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasource': ?datasource,
      'name': ?name,
      'serialization': ?serialization,
      'sizeWindow': ?sizeWindow,
      'timeWindow': ?timeWindow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasource: pulumi.decodeOptionalInput(
        map['datasource'],
        (value) => value,
      ),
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
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class OutputTypeDatasourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    OutputTypeDatasourceUnion item => item,
    GatewayMessageBusOutputDataSource item =>
      OutputTypeDatasourceUnionAsGatewayMessageBusOutputDataSource(item),
    AzureFunctionOutputDataSource item =>
      OutputTypeDatasourceUnionAsAzureFunctionOutputDataSource(item),
    AzureDataLakeStoreOutputDataSource item =>
      OutputTypeDatasourceUnionAsAzureDataLakeStoreOutputDataSource(item),
    EventHubV2OutputDataSource item =>
      OutputTypeDatasourceUnionAsEventHubV2OutputDataSource(item),
    EventHubOutputDataSource item =>
      OutputTypeDatasourceUnionAsEventHubOutputDataSource(item),
    ServiceBusQueueOutputDataSource item =>
      OutputTypeDatasourceUnionAsServiceBusQueueOutputDataSource(item),
    ServiceBusTopicOutputDataSource item =>
      OutputTypeDatasourceUnionAsServiceBusTopicOutputDataSource(item),
    AzureSynapseOutputDataSource item =>
      OutputTypeDatasourceUnionAsAzureSynapseOutputDataSource(item),
    AzureSqlDatabaseOutputDataSource item =>
      OutputTypeDatasourceUnionAsAzureSqlDatabaseOutputDataSource(item),
    BlobOutputDataSource item =>
      OutputTypeDatasourceUnionAsBlobOutputDataSource(item),
    DocumentDbOutputDataSource item =>
      OutputTypeDatasourceUnionAsDocumentDbOutputDataSource(item),
    AzureTableOutputDataSource item =>
      OutputTypeDatasourceUnionAsAzureTableOutputDataSource(item),
    PowerBIOutputDataSource item =>
      OutputTypeDatasourceUnionAsPowerBIOutputDataSource(item),
    Map map => pulumi.decodeObject(map, OutputTypeDatasourceUnion.fromMap),
    _ => throw FormatException('Invalid OutputTypeDatasourceUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'GatewayMessageBus' =>
      OutputTypeDatasourceUnionAsGatewayMessageBusOutputDataSource(
        GatewayMessageBusOutputDataSource.fromMap(map),
      ),
    'Microsoft.AzureFunction' =>
      OutputTypeDatasourceUnionAsAzureFunctionOutputDataSource(
        AzureFunctionOutputDataSource.fromMap(map),
      ),
    'Microsoft.DataLake/Accounts' =>
      OutputTypeDatasourceUnionAsAzureDataLakeStoreOutputDataSource(
        AzureDataLakeStoreOutputDataSource.fromMap(map),
      ),
    'Microsoft.EventHub/EventHub' =>
      OutputTypeDatasourceUnionAsEventHubV2OutputDataSource(
        EventHubV2OutputDataSource.fromMap(map),
      ),
    'Microsoft.ServiceBus/EventHub' =>
      OutputTypeDatasourceUnionAsEventHubOutputDataSource(
        EventHubOutputDataSource.fromMap(map),
      ),
    'Microsoft.ServiceBus/Queue' =>
      OutputTypeDatasourceUnionAsServiceBusQueueOutputDataSource(
        ServiceBusQueueOutputDataSource.fromMap(map),
      ),
    'Microsoft.ServiceBus/Topic' =>
      OutputTypeDatasourceUnionAsServiceBusTopicOutputDataSource(
        ServiceBusTopicOutputDataSource.fromMap(map),
      ),
    'Microsoft.Sql/Server/DataWarehouse' =>
      OutputTypeDatasourceUnionAsAzureSynapseOutputDataSource(
        AzureSynapseOutputDataSource.fromMap(map),
      ),
    'Microsoft.Sql/Server/Database' =>
      OutputTypeDatasourceUnionAsAzureSqlDatabaseOutputDataSource(
        AzureSqlDatabaseOutputDataSource.fromMap(map),
      ),
    'Microsoft.Storage/Blob' => OutputTypeDatasourceUnionAsBlobOutputDataSource(
      BlobOutputDataSource.fromMap(map),
    ),
    'Microsoft.Storage/DocumentDB' =>
      OutputTypeDatasourceUnionAsDocumentDbOutputDataSource(
        DocumentDbOutputDataSource.fromMap(map),
      ),
    'Microsoft.Storage/Table' =>
      OutputTypeDatasourceUnionAsAzureTableOutputDataSource(
        AzureTableOutputDataSource.fromMap(map),
      ),
    'PowerBI' => OutputTypeDatasourceUnionAsPowerBIOutputDataSource(
      PowerBIOutputDataSource.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown OutputTypeDatasourceUnion discriminator',
    ),
  };
}

final class const OutputTypeDatasourceUnionAsGatewayMessageBusOutputDataSource(
  final GatewayMessageBusOutputDataSource value,
) extends OutputTypeDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GatewayMessageBus',
    ...value.toMap(),
  };
}

final class const OutputTypeDatasourceUnionAsAzureFunctionOutputDataSource(
  final AzureFunctionOutputDataSource value,
) extends OutputTypeDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.AzureFunction',
    ...value.toMap(),
  };
}

final class const OutputTypeDatasourceUnionAsAzureDataLakeStoreOutputDataSource(
  final AzureDataLakeStoreOutputDataSource value,
) extends OutputTypeDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.DataLake/Accounts',
    ...value.toMap(),
  };
}

final class const OutputTypeDatasourceUnionAsEventHubV2OutputDataSource(
  final EventHubV2OutputDataSource value,
) extends OutputTypeDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.EventHub/EventHub',
    ...value.toMap(),
  };
}

final class const OutputTypeDatasourceUnionAsEventHubOutputDataSource(
  final EventHubOutputDataSource value,
) extends OutputTypeDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/EventHub',
    ...value.toMap(),
  };
}

final class const OutputTypeDatasourceUnionAsServiceBusQueueOutputDataSource(
  final ServiceBusQueueOutputDataSource value,
) extends OutputTypeDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/Queue',
    ...value.toMap(),
  };
}

final class const OutputTypeDatasourceUnionAsServiceBusTopicOutputDataSource(
  final ServiceBusTopicOutputDataSource value,
) extends OutputTypeDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/Topic',
    ...value.toMap(),
  };
}

final class const OutputTypeDatasourceUnionAsAzureSynapseOutputDataSource(
  final AzureSynapseOutputDataSource value,
) extends OutputTypeDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Sql/Server/DataWarehouse',
    ...value.toMap(),
  };
}

final class const OutputTypeDatasourceUnionAsAzureSqlDatabaseOutputDataSource(
  final AzureSqlDatabaseOutputDataSource value,
) extends OutputTypeDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Sql/Server/Database',
    ...value.toMap(),
  };
}

final class const OutputTypeDatasourceUnionAsBlobOutputDataSource(
  final BlobOutputDataSource value,
) extends OutputTypeDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/Blob',
    ...value.toMap(),
  };
}

final class const OutputTypeDatasourceUnionAsDocumentDbOutputDataSource(
  final DocumentDbOutputDataSource value,
) extends OutputTypeDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/DocumentDB',
    ...value.toMap(),
  };
}

final class const OutputTypeDatasourceUnionAsAzureTableOutputDataSource(
  final AzureTableOutputDataSource value,
) extends OutputTypeDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/Table',
    ...value.toMap(),
  };
}

final class const OutputTypeDatasourceUnionAsPowerBIOutputDataSource(
  final PowerBIOutputDataSource value,
) extends OutputTypeDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PowerBI', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class OutputTypeSerializationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    OutputTypeSerializationUnion item => item,
    AvroSerialization item => OutputTypeSerializationUnionAsAvroSerialization(
      item,
    ),
    CsvSerialization item => OutputTypeSerializationUnionAsCsvSerialization(
      item,
    ),
    JsonSerialization item => OutputTypeSerializationUnionAsJsonSerialization(
      item,
    ),
    ParquetSerialization item =>
      OutputTypeSerializationUnionAsParquetSerialization(item),
    Map map => pulumi.decodeObject(map, OutputTypeSerializationUnion.fromMap),
    _ => throw FormatException('Invalid OutputTypeSerializationUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Avro' => OutputTypeSerializationUnionAsAvroSerialization(
      AvroSerialization.fromMap(map),
    ),
    'Csv' => OutputTypeSerializationUnionAsCsvSerialization(
      CsvSerialization.fromMap(map),
    ),
    'Json' => OutputTypeSerializationUnionAsJsonSerialization(
      JsonSerialization.fromMap(map),
    ),
    'Parquet' => OutputTypeSerializationUnionAsParquetSerialization(
      ParquetSerialization.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown OutputTypeSerializationUnion discriminator',
    ),
  };
}

final class const OutputTypeSerializationUnionAsAvroSerialization(
  final AvroSerialization value,
) extends OutputTypeSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Avro', ...value.toMap()};
}

final class const OutputTypeSerializationUnionAsCsvSerialization(
  final CsvSerialization value,
) extends OutputTypeSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Csv', ...value.toMap()};
}

final class const OutputTypeSerializationUnionAsJsonSerialization(
  final JsonSerialization value,
) extends OutputTypeSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Json', ...value.toMap()};
}

final class const OutputTypeSerializationUnionAsParquetSerialization(
  final ParquetSerialization value,
) extends OutputTypeSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Parquet', ...value.toMap()};
}
