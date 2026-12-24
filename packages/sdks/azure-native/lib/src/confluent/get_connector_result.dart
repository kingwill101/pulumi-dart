import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_storage_sink_connector_service_info_response.dart';
import 'azure_blob_storage_source_connector_service_info_response.dart';
import 'azure_cosmos_dbsink_connector_service_info_response.dart';
import 'azure_cosmos_dbsource_connector_service_info_response.dart';
import 'azure_synapse_analytics_sink_connector_service_info_response.dart';
import 'connector_info_base_response.dart';
import 'kafka_azure_blob_storage_sink_connector_info_response.dart';
import 'kafka_azure_blob_storage_source_connector_info_response.dart';
import 'kafka_azure_cosmos_dbsink_connector_info_response.dart';
import 'kafka_azure_cosmos_dbsource_connector_info_response.dart';
import 'kafka_azure_synapse_analytics_sink_connector_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConnector.
class const GetConnectorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Connector Info Base
  final ConnectorInfoBaseResponse? connectorBasicInfo,

  /// Connector Service type info base properties.
  final dynamic connectorServiceTypeInfo,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The connection information consumed by applications.
  final dynamic partnerConnectorInfo,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [connectorServiceTypeInfo].
  GetConnectorResultConnectorServiceTypeInfoUnion?
  get connectorServiceTypeInfoValue => pulumi.decodeOptional(
    connectorServiceTypeInfo,
    GetConnectorResultConnectorServiceTypeInfoUnion.fromValue,
  );

  /// Typed view of [partnerConnectorInfo].
  GetConnectorResultPartnerConnectorInfoUnion? get partnerConnectorInfoValue =>
      pulumi.decodeOptional(
        partnerConnectorInfo,
        GetConnectorResultPartnerConnectorInfoUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'connectorBasicInfo': ?connectorBasicInfo?.toMap(),
      'connectorServiceTypeInfo': ?connectorServiceTypeInfo,
      'id': ?id,
      'name': ?name,
      'partnerConnectorInfo': ?partnerConnectorInfo,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectorBasicInfo: pulumi.decodeNullableObject(
        map['connectorBasicInfo'],
        ConnectorInfoBaseResponse.fromMap,
      ),
      connectorServiceTypeInfo: pulumi.decodeOptional(
        map['connectorServiceTypeInfo'],
        (value) => value,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerConnectorInfo: pulumi.decodeOptional(
        map['partnerConnectorInfo'],
        (value) => value,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'connectorServiceType' wire property.
sealed class GetConnectorResultConnectorServiceTypeInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetConnectorResultConnectorServiceTypeInfoUnion item => item,
    AzureBlobStorageSinkConnectorServiceInfoResponse item =>
      GetConnectorResultConnectorServiceTypeInfoUnionAsAzureBlobStorageSinkConnectorServiceInfoResponse(
        item,
      ),
    AzureBlobStorageSourceConnectorServiceInfoResponse item =>
      GetConnectorResultConnectorServiceTypeInfoUnionAsAzureBlobStorageSourceConnectorServiceInfoResponse(
        item,
      ),
    AzureCosmosDBSinkConnectorServiceInfoResponse item =>
      GetConnectorResultConnectorServiceTypeInfoUnionAsAzureCosmosDBSinkConnectorServiceInfoResponse(
        item,
      ),
    AzureCosmosDBSourceConnectorServiceInfoResponse item =>
      GetConnectorResultConnectorServiceTypeInfoUnionAsAzureCosmosDBSourceConnectorServiceInfoResponse(
        item,
      ),
    AzureSynapseAnalyticsSinkConnectorServiceInfoResponse item =>
      GetConnectorResultConnectorServiceTypeInfoUnionAsAzureSynapseAnalyticsSinkConnectorServiceInfoResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetConnectorResultConnectorServiceTypeInfoUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetConnectorResultConnectorServiceTypeInfoUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['connectorServiceType']) {
    'AzureBlobStorageSinkConnector' =>
      GetConnectorResultConnectorServiceTypeInfoUnionAsAzureBlobStorageSinkConnectorServiceInfoResponse(
        AzureBlobStorageSinkConnectorServiceInfoResponse.fromMap(map),
      ),
    'AzureBlobStorageSourceConnector' =>
      GetConnectorResultConnectorServiceTypeInfoUnionAsAzureBlobStorageSourceConnectorServiceInfoResponse(
        AzureBlobStorageSourceConnectorServiceInfoResponse.fromMap(map),
      ),
    'AzureCosmosDBSinkConnector' =>
      GetConnectorResultConnectorServiceTypeInfoUnionAsAzureCosmosDBSinkConnectorServiceInfoResponse(
        AzureCosmosDBSinkConnectorServiceInfoResponse.fromMap(map),
      ),
    'AzureCosmosDBSourceConnector' =>
      GetConnectorResultConnectorServiceTypeInfoUnionAsAzureCosmosDBSourceConnectorServiceInfoResponse(
        AzureCosmosDBSourceConnectorServiceInfoResponse.fromMap(map),
      ),
    'AzureSynapseAnalyticsSinkConnector' =>
      GetConnectorResultConnectorServiceTypeInfoUnionAsAzureSynapseAnalyticsSinkConnectorServiceInfoResponse(
        AzureSynapseAnalyticsSinkConnectorServiceInfoResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetConnectorResultConnectorServiceTypeInfoUnion discriminator',
    ),
  };
}

final class const GetConnectorResultConnectorServiceTypeInfoUnionAsAzureBlobStorageSinkConnectorServiceInfoResponse(
  final AzureBlobStorageSinkConnectorServiceInfoResponse value,
) extends GetConnectorResultConnectorServiceTypeInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'connectorServiceType': 'AzureBlobStorageSinkConnector',
    ...value.toMap(),
  };
}

final class const GetConnectorResultConnectorServiceTypeInfoUnionAsAzureBlobStorageSourceConnectorServiceInfoResponse(
  final AzureBlobStorageSourceConnectorServiceInfoResponse value,
) extends GetConnectorResultConnectorServiceTypeInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'connectorServiceType': 'AzureBlobStorageSourceConnector',
    ...value.toMap(),
  };
}

final class const GetConnectorResultConnectorServiceTypeInfoUnionAsAzureCosmosDBSinkConnectorServiceInfoResponse(
  final AzureCosmosDBSinkConnectorServiceInfoResponse value,
) extends GetConnectorResultConnectorServiceTypeInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'connectorServiceType': 'AzureCosmosDBSinkConnector',
    ...value.toMap(),
  };
}

final class const GetConnectorResultConnectorServiceTypeInfoUnionAsAzureCosmosDBSourceConnectorServiceInfoResponse(
  final AzureCosmosDBSourceConnectorServiceInfoResponse value,
) extends GetConnectorResultConnectorServiceTypeInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'connectorServiceType': 'AzureCosmosDBSourceConnector',
    ...value.toMap(),
  };
}

final class const GetConnectorResultConnectorServiceTypeInfoUnionAsAzureSynapseAnalyticsSinkConnectorServiceInfoResponse(
  final AzureSynapseAnalyticsSinkConnectorServiceInfoResponse value,
) extends GetConnectorResultConnectorServiceTypeInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'connectorServiceType': 'AzureSynapseAnalyticsSinkConnector',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'partnerConnectorType' wire property.
sealed class GetConnectorResultPartnerConnectorInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetConnectorResultPartnerConnectorInfoUnion item => item,
    KafkaAzureBlobStorageSinkConnectorInfoResponse item =>
      GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureBlobStorageSinkConnectorInfoResponse(
        item,
      ),
    KafkaAzureBlobStorageSourceConnectorInfoResponse item =>
      GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureBlobStorageSourceConnectorInfoResponse(
        item,
      ),
    KafkaAzureCosmosDBSinkConnectorInfoResponse item =>
      GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureCosmosDBSinkConnectorInfoResponse(
        item,
      ),
    KafkaAzureCosmosDBSourceConnectorInfoResponse item =>
      GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureCosmosDBSourceConnectorInfoResponse(
        item,
      ),
    KafkaAzureSynapseAnalyticsSinkConnectorInfoResponse item =>
      GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureSynapseAnalyticsSinkConnectorInfoResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetConnectorResultPartnerConnectorInfoUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetConnectorResultPartnerConnectorInfoUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['partnerConnectorType']) {
    'KafkaAzureBlobStorageSink' =>
      GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureBlobStorageSinkConnectorInfoResponse(
        KafkaAzureBlobStorageSinkConnectorInfoResponse.fromMap(map),
      ),
    'KafkaAzureBlobStorageSource' =>
      GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureBlobStorageSourceConnectorInfoResponse(
        KafkaAzureBlobStorageSourceConnectorInfoResponse.fromMap(map),
      ),
    'KafkaAzureCosmosDBSink' =>
      GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureCosmosDBSinkConnectorInfoResponse(
        KafkaAzureCosmosDBSinkConnectorInfoResponse.fromMap(map),
      ),
    'KafkaAzureCosmosDBSource' =>
      GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureCosmosDBSourceConnectorInfoResponse(
        KafkaAzureCosmosDBSourceConnectorInfoResponse.fromMap(map),
      ),
    'KafkaAzureSynapseAnalyticsSink' =>
      GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureSynapseAnalyticsSinkConnectorInfoResponse(
        KafkaAzureSynapseAnalyticsSinkConnectorInfoResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetConnectorResultPartnerConnectorInfoUnion discriminator',
    ),
  };
}

final class const GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureBlobStorageSinkConnectorInfoResponse(
  final KafkaAzureBlobStorageSinkConnectorInfoResponse value,
) extends GetConnectorResultPartnerConnectorInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partnerConnectorType': 'KafkaAzureBlobStorageSink',
    ...value.toMap(),
  };
}

final class const GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureBlobStorageSourceConnectorInfoResponse(
  final KafkaAzureBlobStorageSourceConnectorInfoResponse value,
) extends GetConnectorResultPartnerConnectorInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partnerConnectorType': 'KafkaAzureBlobStorageSource',
    ...value.toMap(),
  };
}

final class const GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureCosmosDBSinkConnectorInfoResponse(
  final KafkaAzureCosmosDBSinkConnectorInfoResponse value,
) extends GetConnectorResultPartnerConnectorInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partnerConnectorType': 'KafkaAzureCosmosDBSink',
    ...value.toMap(),
  };
}

final class const GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureCosmosDBSourceConnectorInfoResponse(
  final KafkaAzureCosmosDBSourceConnectorInfoResponse value,
) extends GetConnectorResultPartnerConnectorInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partnerConnectorType': 'KafkaAzureCosmosDBSource',
    ...value.toMap(),
  };
}

final class const GetConnectorResultPartnerConnectorInfoUnionAsKafkaAzureSynapseAnalyticsSinkConnectorInfoResponse(
  final KafkaAzureSynapseAnalyticsSinkConnectorInfoResponse value,
) extends GetConnectorResultPartnerConnectorInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partnerConnectorType': 'KafkaAzureSynapseAnalyticsSink',
    ...value.toMap(),
  };
}
