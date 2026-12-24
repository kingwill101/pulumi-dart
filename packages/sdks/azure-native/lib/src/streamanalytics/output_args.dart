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

/// {@template pulumi_streamanalytics_output_args_doc}
/// The set of arguments for Output.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_output_args_doc}
class const OutputArgs({
  /// Describes the data source that output will be written to. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? datasource,

  /// The name of the streaming job.
  required final pulumi.Input<String> jobName,

  /// Resource name
  final pulumi.Input<String?>? name,

  /// The name of the output.
  final pulumi.Input<String?>? outputName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Describes how data from an input is serialized or how data is serialized when written to an output. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? serialization,

  /// The size window to constrain a Stream Analytics output to.
  final pulumi.Input<int?>? sizeWindow,

  /// The time frame for filtering Stream Analytics job outputs.
  final pulumi.Input<String?>? timeWindow,
}) {
  /// Typed view of [datasource].
  pulumi.Output<OutputArgsDatasourceUnion?>? get datasourceValue =>
      switch (datasource) {
        null => null,
        final input => pulumi.decodeUnionInput<OutputArgsDatasourceUnion?>(
          input,
          (value) =>
              value == null ? null : OutputArgsDatasourceUnion.fromValue(value),
        ),
      };

  /// Typed view of [serialization].
  pulumi.Output<OutputArgsSerializationUnion?>? get serializationValue =>
      switch (serialization) {
        null => null,
        final input => pulumi.decodeUnionInput<OutputArgsSerializationUnion?>(
          input,
          (value) => value == null
              ? null
              : OutputArgsSerializationUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasource': ?datasource,
      'jobName': jobName,
      'name': ?name,
      'outputName': ?outputName,
      'resourceGroupName': resourceGroupName,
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
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputName: pulumi.decodeOptionalInput(
        map['outputName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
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
sealed class OutputArgsDatasourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    OutputArgsDatasourceUnion item => item,
    GatewayMessageBusOutputDataSource item =>
      OutputArgsDatasourceUnionAsGatewayMessageBusOutputDataSource(item),
    AzureFunctionOutputDataSource item =>
      OutputArgsDatasourceUnionAsAzureFunctionOutputDataSource(item),
    AzureDataLakeStoreOutputDataSource item =>
      OutputArgsDatasourceUnionAsAzureDataLakeStoreOutputDataSource(item),
    EventHubV2OutputDataSource item =>
      OutputArgsDatasourceUnionAsEventHubV2OutputDataSource(item),
    EventHubOutputDataSource item =>
      OutputArgsDatasourceUnionAsEventHubOutputDataSource(item),
    ServiceBusQueueOutputDataSource item =>
      OutputArgsDatasourceUnionAsServiceBusQueueOutputDataSource(item),
    ServiceBusTopicOutputDataSource item =>
      OutputArgsDatasourceUnionAsServiceBusTopicOutputDataSource(item),
    AzureSynapseOutputDataSource item =>
      OutputArgsDatasourceUnionAsAzureSynapseOutputDataSource(item),
    AzureSqlDatabaseOutputDataSource item =>
      OutputArgsDatasourceUnionAsAzureSqlDatabaseOutputDataSource(item),
    BlobOutputDataSource item =>
      OutputArgsDatasourceUnionAsBlobOutputDataSource(item),
    DocumentDbOutputDataSource item =>
      OutputArgsDatasourceUnionAsDocumentDbOutputDataSource(item),
    AzureTableOutputDataSource item =>
      OutputArgsDatasourceUnionAsAzureTableOutputDataSource(item),
    PowerBIOutputDataSource item =>
      OutputArgsDatasourceUnionAsPowerBIOutputDataSource(item),
    Map map => pulumi.decodeObject(map, OutputArgsDatasourceUnion.fromMap),
    _ => throw FormatException('Invalid OutputArgsDatasourceUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'GatewayMessageBus' =>
      OutputArgsDatasourceUnionAsGatewayMessageBusOutputDataSource(
        GatewayMessageBusOutputDataSource.fromMap(map),
      ),
    'Microsoft.AzureFunction' =>
      OutputArgsDatasourceUnionAsAzureFunctionOutputDataSource(
        AzureFunctionOutputDataSource.fromMap(map),
      ),
    'Microsoft.DataLake/Accounts' =>
      OutputArgsDatasourceUnionAsAzureDataLakeStoreOutputDataSource(
        AzureDataLakeStoreOutputDataSource.fromMap(map),
      ),
    'Microsoft.EventHub/EventHub' =>
      OutputArgsDatasourceUnionAsEventHubV2OutputDataSource(
        EventHubV2OutputDataSource.fromMap(map),
      ),
    'Microsoft.ServiceBus/EventHub' =>
      OutputArgsDatasourceUnionAsEventHubOutputDataSource(
        EventHubOutputDataSource.fromMap(map),
      ),
    'Microsoft.ServiceBus/Queue' =>
      OutputArgsDatasourceUnionAsServiceBusQueueOutputDataSource(
        ServiceBusQueueOutputDataSource.fromMap(map),
      ),
    'Microsoft.ServiceBus/Topic' =>
      OutputArgsDatasourceUnionAsServiceBusTopicOutputDataSource(
        ServiceBusTopicOutputDataSource.fromMap(map),
      ),
    'Microsoft.Sql/Server/DataWarehouse' =>
      OutputArgsDatasourceUnionAsAzureSynapseOutputDataSource(
        AzureSynapseOutputDataSource.fromMap(map),
      ),
    'Microsoft.Sql/Server/Database' =>
      OutputArgsDatasourceUnionAsAzureSqlDatabaseOutputDataSource(
        AzureSqlDatabaseOutputDataSource.fromMap(map),
      ),
    'Microsoft.Storage/Blob' => OutputArgsDatasourceUnionAsBlobOutputDataSource(
      BlobOutputDataSource.fromMap(map),
    ),
    'Microsoft.Storage/DocumentDB' =>
      OutputArgsDatasourceUnionAsDocumentDbOutputDataSource(
        DocumentDbOutputDataSource.fromMap(map),
      ),
    'Microsoft.Storage/Table' =>
      OutputArgsDatasourceUnionAsAzureTableOutputDataSource(
        AzureTableOutputDataSource.fromMap(map),
      ),
    'PowerBI' => OutputArgsDatasourceUnionAsPowerBIOutputDataSource(
      PowerBIOutputDataSource.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown OutputArgsDatasourceUnion discriminator',
    ),
  };
}

final class const OutputArgsDatasourceUnionAsGatewayMessageBusOutputDataSource(
  final GatewayMessageBusOutputDataSource value,
) extends OutputArgsDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GatewayMessageBus',
    ...value.toMap(),
  };
}

final class const OutputArgsDatasourceUnionAsAzureFunctionOutputDataSource(
  final AzureFunctionOutputDataSource value,
) extends OutputArgsDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.AzureFunction',
    ...value.toMap(),
  };
}

final class const OutputArgsDatasourceUnionAsAzureDataLakeStoreOutputDataSource(
  final AzureDataLakeStoreOutputDataSource value,
) extends OutputArgsDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.DataLake/Accounts',
    ...value.toMap(),
  };
}

final class const OutputArgsDatasourceUnionAsEventHubV2OutputDataSource(
  final EventHubV2OutputDataSource value,
) extends OutputArgsDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.EventHub/EventHub',
    ...value.toMap(),
  };
}

final class const OutputArgsDatasourceUnionAsEventHubOutputDataSource(
  final EventHubOutputDataSource value,
) extends OutputArgsDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/EventHub',
    ...value.toMap(),
  };
}

final class const OutputArgsDatasourceUnionAsServiceBusQueueOutputDataSource(
  final ServiceBusQueueOutputDataSource value,
) extends OutputArgsDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/Queue',
    ...value.toMap(),
  };
}

final class const OutputArgsDatasourceUnionAsServiceBusTopicOutputDataSource(
  final ServiceBusTopicOutputDataSource value,
) extends OutputArgsDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.ServiceBus/Topic',
    ...value.toMap(),
  };
}

final class const OutputArgsDatasourceUnionAsAzureSynapseOutputDataSource(
  final AzureSynapseOutputDataSource value,
) extends OutputArgsDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Sql/Server/DataWarehouse',
    ...value.toMap(),
  };
}

final class const OutputArgsDatasourceUnionAsAzureSqlDatabaseOutputDataSource(
  final AzureSqlDatabaseOutputDataSource value,
) extends OutputArgsDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Sql/Server/Database',
    ...value.toMap(),
  };
}

final class const OutputArgsDatasourceUnionAsBlobOutputDataSource(
  final BlobOutputDataSource value,
) extends OutputArgsDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/Blob',
    ...value.toMap(),
  };
}

final class const OutputArgsDatasourceUnionAsDocumentDbOutputDataSource(
  final DocumentDbOutputDataSource value,
) extends OutputArgsDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/DocumentDB',
    ...value.toMap(),
  };
}

final class const OutputArgsDatasourceUnionAsAzureTableOutputDataSource(
  final AzureTableOutputDataSource value,
) extends OutputArgsDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/Table',
    ...value.toMap(),
  };
}

final class const OutputArgsDatasourceUnionAsPowerBIOutputDataSource(
  final PowerBIOutputDataSource value,
) extends OutputArgsDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PowerBI', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class OutputArgsSerializationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    OutputArgsSerializationUnion item => item,
    AvroSerialization item => OutputArgsSerializationUnionAsAvroSerialization(
      item,
    ),
    CsvSerialization item => OutputArgsSerializationUnionAsCsvSerialization(
      item,
    ),
    JsonSerialization item => OutputArgsSerializationUnionAsJsonSerialization(
      item,
    ),
    ParquetSerialization item =>
      OutputArgsSerializationUnionAsParquetSerialization(item),
    Map map => pulumi.decodeObject(map, OutputArgsSerializationUnion.fromMap),
    _ => throw FormatException('Invalid OutputArgsSerializationUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Avro' => OutputArgsSerializationUnionAsAvroSerialization(
      AvroSerialization.fromMap(map),
    ),
    'Csv' => OutputArgsSerializationUnionAsCsvSerialization(
      CsvSerialization.fromMap(map),
    ),
    'Json' => OutputArgsSerializationUnionAsJsonSerialization(
      JsonSerialization.fromMap(map),
    ),
    'Parquet' => OutputArgsSerializationUnionAsParquetSerialization(
      ParquetSerialization.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown OutputArgsSerializationUnion discriminator',
    ),
  };
}

final class const OutputArgsSerializationUnionAsAvroSerialization(
  final AvroSerialization value,
) extends OutputArgsSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Avro', ...value.toMap()};
}

final class const OutputArgsSerializationUnionAsCsvSerialization(
  final CsvSerialization value,
) extends OutputArgsSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Csv', ...value.toMap()};
}

final class const OutputArgsSerializationUnionAsJsonSerialization(
  final JsonSerialization value,
) extends OutputArgsSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Json', ...value.toMap()};
}

final class const OutputArgsSerializationUnionAsParquetSerialization(
  final ParquetSerialization value,
) extends OutputArgsSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Parquet', ...value.toMap()};
}
