// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_connector_data_lake_data_destination_response.dart';
import 'analytics_connector_fhir_service_data_source_response.dart';
import 'analytics_connector_fhir_to_parquet_mapping_response.dart';
import 'service_managed_identity_response_identity.dart';
import 'system_data_response.dart';

/// Result data returned by getAnalyticsConnector.
class const GetAnalyticsConnectorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Data destination configuration for Analytics Connector.
  final AnalyticsConnectorDataLakeDataDestinationResponse?
  dataDestinationConfiguration,

  /// Data mapping configuration for Analytics Connector.
  final AnalyticsConnectorFhirToParquetMappingResponse?
  dataMappingConfiguration,

  /// Data source for Analytics Connector.
  final AnalyticsConnectorFhirServiceDataSourceResponse?
  dataSourceConfiguration,

  /// An etag associated with the resource, used for optimistic concurrency when editing it.
  final String? etag,

  /// The resource identifier.
  final String? id,

  /// Setting indicating whether the service has a managed identity associated with it.
  final ServiceManagedIdentityResponseIdentity? identity,

  /// The resource location.
  final String? location,

  /// The resource name.
  final String? name,

  /// The provisioning state.
  final String? provisioningState,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataDestinationConfiguration': ?dataDestinationConfiguration?.toMap(),
      'dataMappingConfiguration': ?dataMappingConfiguration?.toMap(),
      'dataSourceConfiguration': ?dataSourceConfiguration?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataDestinationConfiguration: pulumi.decodeNullableObject(
        map['dataDestinationConfiguration'],
        AnalyticsConnectorDataLakeDataDestinationResponse.fromMap,
      ),
      dataMappingConfiguration: pulumi.decodeNullableObject(
        map['dataMappingConfiguration'],
        AnalyticsConnectorFhirToParquetMappingResponse.fromMap,
      ),
      dataSourceConfiguration: pulumi.decodeNullableObject(
        map['dataSourceConfiguration'],
        AnalyticsConnectorFhirServiceDataSourceResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ServiceManagedIdentityResponseIdentity.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
