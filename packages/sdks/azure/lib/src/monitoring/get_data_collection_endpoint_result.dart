// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDataCollectionEndpoint.
class const GetDataCollectionEndpointResult({
  /// The endpoint used for accessing configuration, e.g., `https://mydce-abcd.eastus-1.control.monitor.azure.com`.
  final String? configurationAccessEndpoint,

  /// Specifies a description for the Data Collection Endpoint.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The immutable ID of the Data Collection Endpoint.
  final String? immutableId,

  /// The kind of the Data Collection Endpoint. Possible values are `Linux` and `Windows`.
  final String? kind,

  /// The Azure Region where the Data Collection Endpoint should exist.
  final String? location,

  /// The endpoint used for ingesting logs, e.g., `https://mydce-abcd.eastus-1.ingest.monitor.azure.com`.
  final String? logsIngestionEndpoint,

  /// The endpoint used for ingesting metrics, e.g., `https://mydce-abcd.eastus-1.metrics.ingest.monitor.azure.com`.
  final String? metricsIngestionEndpoint,
  final String? name,

  /// Whether network access from public internet to the Data Collection Endpoint are allowed. Possible values are `true` and `false`.
  final bool? publicNetworkAccessEnabled,
  final String? resourceGroupName,

  /// A mapping of tags which should be assigned to the Data Collection Endpoint.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationAccessEndpoint': ?configurationAccessEndpoint,
      'description': ?description,
      'id': ?id,
      'immutableId': ?immutableId,
      'kind': ?kind,
      'location': ?location,
      'logsIngestionEndpoint': ?logsIngestionEndpoint,
      'metricsIngestionEndpoint': ?metricsIngestionEndpoint,
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationAccessEndpoint: pulumi.decodeOptional(
        map['configurationAccessEndpoint'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      immutableId: pulumi.decodeOptional(
        map['immutableId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logsIngestionEndpoint: pulumi.decodeOptional(
        map['logsIngestionEndpoint'],
        pulumi.decodeString,
      ),
      metricsIngestionEndpoint: pulumi.decodeOptional(
        map['metricsIngestionEndpoint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptional(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
