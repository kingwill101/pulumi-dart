// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_connector_data_lake_data_destination.dart';
import 'analytics_connector_fhir_service_data_source.dart';
import 'analytics_connector_fhir_to_parquet_mapping.dart';
import 'service_managed_identity_identity.dart';

/// {@template pulumi_healthcareapis_analytics_connector_args_doc}
/// The set of arguments for AnalyticsConnector.
/// {@endtemplate}
/// {@macro pulumi_healthcareapis_analytics_connector_args_doc}
class const AnalyticsConnectorArgs({
  /// The name of Analytics Connector resource.
  final pulumi.Input<String?>? analyticsConnectorName,

  /// Data destination configuration for Analytics Connector.
  required final pulumi.Input<AnalyticsConnectorDataLakeDataDestination>
  dataDestinationConfiguration,

  /// Data mapping configuration for Analytics Connector.
  required final pulumi.Input<AnalyticsConnectorFhirToParquetMapping>
  dataMappingConfiguration,

  /// Data source for Analytics Connector.
  required final pulumi.Input<AnalyticsConnectorFhirServiceDataSource>
  dataSourceConfiguration,

  /// Setting indicating whether the service has a managed identity associated with it.
  final pulumi.Input<ServiceManagedIdentityIdentity?>? identity,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group that contains the service instance.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of workspace resource.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticsConnectorName': ?analyticsConnectorName,
      'dataDestinationConfiguration':
          pulumi.Input.mapInputValue<
            AnalyticsConnectorDataLakeDataDestination,
            Map<String, dynamic>
          >(dataDestinationConfiguration, (value) => value.toMap()),
      'dataMappingConfiguration':
          pulumi.Input.mapInputValue<
            AnalyticsConnectorFhirToParquetMapping,
            Map<String, dynamic>
          >(dataMappingConfiguration, (value) => value.toMap()),
      'dataSourceConfiguration':
          pulumi.Input.mapInputValue<
            AnalyticsConnectorFhirServiceDataSource,
            Map<String, dynamic>
          >(dataSourceConfiguration, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceManagedIdentityIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticsConnectorName: pulumi.decodeOptionalInput(
        map['analyticsConnectorName'],
        pulumi.decodeString,
      ),
      dataDestinationConfiguration: pulumi.decodeObjectInput(
        map['dataDestinationConfiguration'],
        AnalyticsConnectorDataLakeDataDestination.fromMap,
      ),
      dataMappingConfiguration: pulumi.decodeObjectInput(
        map['dataMappingConfiguration'],
        AnalyticsConnectorFhirToParquetMapping.fromMap,
      ),
      dataSourceConfiguration: pulumi.decodeObjectInput(
        map['dataSourceConfiguration'],
        AnalyticsConnectorFhirServiceDataSource.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ServiceManagedIdentityIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
