// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collection_endpoint_resource_response_identity.dart';
import 'data_collection_endpoint_resource_response_system_data.dart';
import 'data_collection_endpoint_response_configuration_access.dart';
import 'data_collection_endpoint_response_failover_configuration.dart';
import 'data_collection_endpoint_response_logs_ingestion.dart';
import 'data_collection_endpoint_response_metadata.dart';
import 'data_collection_endpoint_response_metrics_ingestion.dart';
import 'data_collection_endpoint_response_network_acls.dart';
import 'private_link_scoped_resource_response.dart';

/// Result data returned by getDataCollectionEndpoint.
class const GetDataCollectionEndpointResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The endpoint used by clients to access their configuration.
  final DataCollectionEndpointResponseConfigurationAccess? configurationAccess,

  /// Description of the data collection endpoint.
  final String? description,

  /// Resource entity tag (ETag).
  final String? etag,

  /// Failover configuration on this endpoint. This property is READ-ONLY.
  final DataCollectionEndpointResponseFailoverConfiguration?
  failoverConfiguration,

  /// Fully qualified ID of the resource.
  final String? id,

  /// Managed service identity of the resource.
  final DataCollectionEndpointResourceResponseIdentity? identity,

  /// The immutable ID of this data collection endpoint resource. This property is READ-ONLY.
  final String? immutableId,

  /// The kind of the resource.
  final String? kind,

  /// The geo-location where the resource lives.
  final String? location,

  /// The endpoint used by clients to ingest logs.
  final DataCollectionEndpointResponseLogsIngestion? logsIngestion,

  /// Metadata for the resource. This property is READ-ONLY.
  final DataCollectionEndpointResponseMetadata? metadata,

  /// The endpoint used by clients to ingest metrics.
  final DataCollectionEndpointResponseMetricsIngestion? metricsIngestion,

  /// The name of the resource.
  final String? name,

  /// Network access control rules for the endpoints.
  final DataCollectionEndpointResponseNetworkAcls? networkAcls,

  /// List of Azure Monitor Private Link Scope Resources to which this data collection endpoint resource is associated. This property is READ-ONLY.
  final List<PrivateLinkScopedResourceResponse>? privateLinkScopedResources,

  /// The resource provisioning state. This property is READ-ONLY.
  final String? provisioningState,

  /// Metadata pertaining to creation and last modification of the resource.
  final DataCollectionEndpointResourceResponseSystemData? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'configurationAccess': ?configurationAccess?.toMap(),
      'description': ?description,
      'etag': ?etag,
      'failoverConfiguration': ?failoverConfiguration?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'immutableId': ?immutableId,
      'kind': ?kind,
      'location': ?location,
      'logsIngestion': ?logsIngestion?.toMap(),
      'metadata': ?metadata?.toMap(),
      'metricsIngestion': ?metricsIngestion?.toMap(),
      'name': ?name,
      'networkAcls': ?networkAcls?.toMap(),
      'privateLinkScopedResources': ?switch (privateLinkScopedResources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateLinkScopedResourceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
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
      configurationAccess: pulumi.decodeNullableObject(
        map['configurationAccess'],
        DataCollectionEndpointResponseConfigurationAccess.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      failoverConfiguration: pulumi.decodeNullableObject(
        map['failoverConfiguration'],
        DataCollectionEndpointResponseFailoverConfiguration.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        DataCollectionEndpointResourceResponseIdentity.fromMap,
      ),
      immutableId: pulumi.decodeOptional(
        map['immutableId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logsIngestion: pulumi.decodeNullableObject(
        map['logsIngestion'],
        DataCollectionEndpointResponseLogsIngestion.fromMap,
      ),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        DataCollectionEndpointResponseMetadata.fromMap,
      ),
      metricsIngestion: pulumi.decodeNullableObject(
        map['metricsIngestion'],
        DataCollectionEndpointResponseMetricsIngestion.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkAcls: pulumi.decodeNullableObject(
        map['networkAcls'],
        DataCollectionEndpointResponseNetworkAcls.fromMap,
      ),
      privateLinkScopedResources: pulumi.decodeOptional(
        map['privateLinkScopedResources'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkScopedResourceResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        DataCollectionEndpointResourceResponseSystemData.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
