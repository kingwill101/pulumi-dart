import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_storage_sink_connector_service_info.dart';
import 'azure_blob_storage_source_connector_service_info.dart';
import 'azure_cosmos_dbsink_connector_service_info.dart';
import 'azure_cosmos_dbsource_connector_service_info.dart';
import 'azure_synapse_analytics_sink_connector_service_info.dart';
import 'connector_info_base.dart';
import 'kafka_azure_blob_storage_sink_connector_info.dart';
import 'kafka_azure_blob_storage_source_connector_info.dart';
import 'kafka_azure_cosmos_dbsink_connector_info.dart';
import 'kafka_azure_cosmos_dbsource_connector_info.dart';
import 'kafka_azure_synapse_analytics_sink_connector_info.dart';

/// {@template pulumi_confluent_connector_args_doc}
/// The set of arguments for Connector.
/// {@endtemplate}
/// {@macro pulumi_confluent_connector_args_doc}
class const ConnectorArgs({
  /// Confluent kafka or schema registry cluster id
  required final pulumi.Input<String> clusterId,

  /// Connector Info Base
  final pulumi.Input<ConnectorInfoBase?>? connectorBasicInfo,

  /// Confluent connector name
  final pulumi.Input<String?>? connectorName,

  /// Connector Service type info base properties.
  final pulumi.Input<dynamic>? connectorServiceTypeInfo,

  /// Confluent environment id
  required final pulumi.Input<String> environmentId,

  /// Organization resource name
  required final pulumi.Input<String> organizationName,

  /// The connection information consumed by applications.
  final pulumi.Input<dynamic>? partnerConnectorInfo,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [connectorServiceTypeInfo].
  pulumi.Output<ConnectorArgsConnectorServiceTypeInfoUnion?>?
  get connectorServiceTypeInfoValue => switch (connectorServiceTypeInfo) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ConnectorArgsConnectorServiceTypeInfoUnion?>(
        input,
        (value) => value == null
            ? null
            : ConnectorArgsConnectorServiceTypeInfoUnion.fromValue(value),
      ),
  };

  /// Typed view of [partnerConnectorInfo].
  pulumi.Output<ConnectorArgsPartnerConnectorInfoUnion?>?
  get partnerConnectorInfoValue => switch (partnerConnectorInfo) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ConnectorArgsPartnerConnectorInfoUnion?>(
        input,
        (value) => value == null
            ? null
            : ConnectorArgsPartnerConnectorInfoUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'connectorBasicInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorInfoBase,
            Map<String, dynamic>
          >(connectorBasicInfo, (value) => value.toMap()),
      'connectorName': ?connectorName,
      'connectorServiceTypeInfo': ?connectorServiceTypeInfo,
      'environmentId': environmentId,
      'organizationName': organizationName,
      'partnerConnectorInfo': ?partnerConnectorInfo,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      connectorBasicInfo: pulumi.decodeOptionalObjectInput(
        map['connectorBasicInfo'],
        ConnectorInfoBase.fromMap,
      ),
      connectorName: pulumi.decodeOptionalInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      connectorServiceTypeInfo: pulumi.decodeOptionalInput(
        map['connectorServiceTypeInfo'],
        (value) => value,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      partnerConnectorInfo: pulumi.decodeOptionalInput(
        map['partnerConnectorInfo'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'connectorServiceType' wire property.
sealed class ConnectorArgsConnectorServiceTypeInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConnectorArgsConnectorServiceTypeInfoUnion item => item,
    AzureBlobStorageSinkConnectorServiceInfo item =>
      ConnectorArgsConnectorServiceTypeInfoUnionAsAzureBlobStorageSinkConnectorServiceInfo(
        item,
      ),
    AzureBlobStorageSourceConnectorServiceInfo item =>
      ConnectorArgsConnectorServiceTypeInfoUnionAsAzureBlobStorageSourceConnectorServiceInfo(
        item,
      ),
    AzureCosmosDBSinkConnectorServiceInfo item =>
      ConnectorArgsConnectorServiceTypeInfoUnionAsAzureCosmosDBSinkConnectorServiceInfo(
        item,
      ),
    AzureCosmosDBSourceConnectorServiceInfo item =>
      ConnectorArgsConnectorServiceTypeInfoUnionAsAzureCosmosDBSourceConnectorServiceInfo(
        item,
      ),
    AzureSynapseAnalyticsSinkConnectorServiceInfo item =>
      ConnectorArgsConnectorServiceTypeInfoUnionAsAzureSynapseAnalyticsSinkConnectorServiceInfo(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConnectorArgsConnectorServiceTypeInfoUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConnectorArgsConnectorServiceTypeInfoUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['connectorServiceType']) {
    'AzureBlobStorageSinkConnector' =>
      ConnectorArgsConnectorServiceTypeInfoUnionAsAzureBlobStorageSinkConnectorServiceInfo(
        AzureBlobStorageSinkConnectorServiceInfo.fromMap(map),
      ),
    'AzureBlobStorageSourceConnector' =>
      ConnectorArgsConnectorServiceTypeInfoUnionAsAzureBlobStorageSourceConnectorServiceInfo(
        AzureBlobStorageSourceConnectorServiceInfo.fromMap(map),
      ),
    'AzureCosmosDBSinkConnector' =>
      ConnectorArgsConnectorServiceTypeInfoUnionAsAzureCosmosDBSinkConnectorServiceInfo(
        AzureCosmosDBSinkConnectorServiceInfo.fromMap(map),
      ),
    'AzureCosmosDBSourceConnector' =>
      ConnectorArgsConnectorServiceTypeInfoUnionAsAzureCosmosDBSourceConnectorServiceInfo(
        AzureCosmosDBSourceConnectorServiceInfo.fromMap(map),
      ),
    'AzureSynapseAnalyticsSinkConnector' =>
      ConnectorArgsConnectorServiceTypeInfoUnionAsAzureSynapseAnalyticsSinkConnectorServiceInfo(
        AzureSynapseAnalyticsSinkConnectorServiceInfo.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConnectorArgsConnectorServiceTypeInfoUnion discriminator',
    ),
  };
}

final class const ConnectorArgsConnectorServiceTypeInfoUnionAsAzureBlobStorageSinkConnectorServiceInfo(
  final AzureBlobStorageSinkConnectorServiceInfo value,
) extends ConnectorArgsConnectorServiceTypeInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'connectorServiceType': 'AzureBlobStorageSinkConnector',
    ...value.toMap(),
  };
}

final class const ConnectorArgsConnectorServiceTypeInfoUnionAsAzureBlobStorageSourceConnectorServiceInfo(
  final AzureBlobStorageSourceConnectorServiceInfo value,
) extends ConnectorArgsConnectorServiceTypeInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'connectorServiceType': 'AzureBlobStorageSourceConnector',
    ...value.toMap(),
  };
}

final class const ConnectorArgsConnectorServiceTypeInfoUnionAsAzureCosmosDBSinkConnectorServiceInfo(
  final AzureCosmosDBSinkConnectorServiceInfo value,
) extends ConnectorArgsConnectorServiceTypeInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'connectorServiceType': 'AzureCosmosDBSinkConnector',
    ...value.toMap(),
  };
}

final class const ConnectorArgsConnectorServiceTypeInfoUnionAsAzureCosmosDBSourceConnectorServiceInfo(
  final AzureCosmosDBSourceConnectorServiceInfo value,
) extends ConnectorArgsConnectorServiceTypeInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'connectorServiceType': 'AzureCosmosDBSourceConnector',
    ...value.toMap(),
  };
}

final class const ConnectorArgsConnectorServiceTypeInfoUnionAsAzureSynapseAnalyticsSinkConnectorServiceInfo(
  final AzureSynapseAnalyticsSinkConnectorServiceInfo value,
) extends ConnectorArgsConnectorServiceTypeInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'connectorServiceType': 'AzureSynapseAnalyticsSinkConnector',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'partnerConnectorType' wire property.
sealed class ConnectorArgsPartnerConnectorInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConnectorArgsPartnerConnectorInfoUnion item => item,
    KafkaAzureBlobStorageSinkConnectorInfo item =>
      ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureBlobStorageSinkConnectorInfo(
        item,
      ),
    KafkaAzureBlobStorageSourceConnectorInfo item =>
      ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureBlobStorageSourceConnectorInfo(
        item,
      ),
    KafkaAzureCosmosDBSinkConnectorInfo item =>
      ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureCosmosDBSinkConnectorInfo(
        item,
      ),
    KafkaAzureCosmosDBSourceConnectorInfo item =>
      ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureCosmosDBSourceConnectorInfo(
        item,
      ),
    KafkaAzureSynapseAnalyticsSinkConnectorInfo item =>
      ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureSynapseAnalyticsSinkConnectorInfo(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConnectorArgsPartnerConnectorInfoUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConnectorArgsPartnerConnectorInfoUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['partnerConnectorType']) {
    'KafkaAzureBlobStorageSink' =>
      ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureBlobStorageSinkConnectorInfo(
        KafkaAzureBlobStorageSinkConnectorInfo.fromMap(map),
      ),
    'KafkaAzureBlobStorageSource' =>
      ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureBlobStorageSourceConnectorInfo(
        KafkaAzureBlobStorageSourceConnectorInfo.fromMap(map),
      ),
    'KafkaAzureCosmosDBSink' =>
      ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureCosmosDBSinkConnectorInfo(
        KafkaAzureCosmosDBSinkConnectorInfo.fromMap(map),
      ),
    'KafkaAzureCosmosDBSource' =>
      ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureCosmosDBSourceConnectorInfo(
        KafkaAzureCosmosDBSourceConnectorInfo.fromMap(map),
      ),
    'KafkaAzureSynapseAnalyticsSink' =>
      ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureSynapseAnalyticsSinkConnectorInfo(
        KafkaAzureSynapseAnalyticsSinkConnectorInfo.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConnectorArgsPartnerConnectorInfoUnion discriminator',
    ),
  };
}

final class const ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureBlobStorageSinkConnectorInfo(
  final KafkaAzureBlobStorageSinkConnectorInfo value,
) extends ConnectorArgsPartnerConnectorInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partnerConnectorType': 'KafkaAzureBlobStorageSink',
    ...value.toMap(),
  };
}

final class const ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureBlobStorageSourceConnectorInfo(
  final KafkaAzureBlobStorageSourceConnectorInfo value,
) extends ConnectorArgsPartnerConnectorInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partnerConnectorType': 'KafkaAzureBlobStorageSource',
    ...value.toMap(),
  };
}

final class const ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureCosmosDBSinkConnectorInfo(
  final KafkaAzureCosmosDBSinkConnectorInfo value,
) extends ConnectorArgsPartnerConnectorInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partnerConnectorType': 'KafkaAzureCosmosDBSink',
    ...value.toMap(),
  };
}

final class const ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureCosmosDBSourceConnectorInfo(
  final KafkaAzureCosmosDBSourceConnectorInfo value,
) extends ConnectorArgsPartnerConnectorInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partnerConnectorType': 'KafkaAzureCosmosDBSource',
    ...value.toMap(),
  };
}

final class const ConnectorArgsPartnerConnectorInfoUnionAsKafkaAzureSynapseAnalyticsSinkConnectorInfo(
  final KafkaAzureSynapseAnalyticsSinkConnectorInfo value,
) extends ConnectorArgsPartnerConnectorInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partnerConnectorType': 'KafkaAzureSynapseAnalyticsSink',
    ...value.toMap(),
  };
}
