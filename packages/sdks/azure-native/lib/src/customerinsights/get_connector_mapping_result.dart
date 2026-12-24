// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_mapping_properties_response.dart';

/// Result data returned by getConnectorMapping.
class const GetConnectorMappingResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The connector mapping name
  final String? connectorMappingName,

  /// The connector name.
  final String? connectorName,

  /// Type of connector.
  final String? connectorType,

  /// The created time.
  final String? created,

  /// The DataFormat ID.
  final String? dataFormatId,

  /// The description of the connector mapping.
  final String? description,

  /// Display name for the connector mapping.
  final String? displayName,

  /// Defines which entity type the file should map to.
  final String? entityType,

  /// The mapping entity name.
  final String? entityTypeName,

  /// Resource ID.
  final String? id,

  /// The last modified time.
  final String? lastModified,

  /// The properties of the mapping.
  final ConnectorMappingPropertiesResponse? mappingProperties,

  /// Resource name.
  final String? name,

  /// The next run time based on customer's settings.
  final String? nextRunTime,

  /// The RunId.
  final String? runId,

  /// State of connector mapping.
  final String? state,

  /// The hub name.
  final String? tenantId,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'connectorMappingName': ?connectorMappingName,
      'connectorName': ?connectorName,
      'connectorType': ?connectorType,
      'created': ?created,
      'dataFormatId': ?dataFormatId,
      'description': ?description,
      'displayName': ?displayName,
      'entityType': ?entityType,
      'entityTypeName': ?entityTypeName,
      'id': ?id,
      'lastModified': ?lastModified,
      'mappingProperties': ?mappingProperties?.toMap(),
      'name': ?name,
      'nextRunTime': ?nextRunTime,
      'runId': ?runId,
      'state': ?state,
      'tenantId': ?tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectorMappingName: pulumi.decodeOptional(
        map['connectorMappingName'],
        pulumi.decodeString,
      ),
      connectorName: pulumi.decodeOptional(
        map['connectorName'],
        pulumi.decodeString,
      ),
      connectorType: pulumi.decodeOptional(
        map['connectorType'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      dataFormatId: pulumi.decodeOptional(
        map['dataFormatId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      entityType: pulumi.decodeOptional(map['entityType'], pulumi.decodeString),
      entityTypeName: pulumi.decodeOptional(
        map['entityTypeName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      mappingProperties: pulumi.decodeNullableObject(
        map['mappingProperties'],
        ConnectorMappingPropertiesResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nextRunTime: pulumi.decodeOptional(
        map['nextRunTime'],
        pulumi.decodeString,
      ),
      runId: pulumi.decodeOptional(map['runId'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
