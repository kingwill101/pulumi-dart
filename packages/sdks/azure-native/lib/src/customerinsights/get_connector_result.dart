// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getConnector.
class const GetConnectorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// ID of the connector.
  final int? connectorId,

  /// Name of the connector.
  final String? connectorName,

  /// The connector properties.
  final Map<String, dynamic>? connectorProperties,

  /// Type of connector.
  final String? connectorType,

  /// The created time.
  final String? created,

  /// Description of the connector.
  final String? description,

  /// Display name of the connector.
  final String? displayName,

  /// Resource ID.
  final String? id,

  /// If this is an internal connector.
  final bool? isInternal,

  /// The last modified time.
  final String? lastModified,

  /// Resource name.
  final String? name,

  /// State of connector.
  final String? state,

  /// The hub name.
  final String? tenantId,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'connectorId': ?connectorId,
      'connectorName': ?connectorName,
      'connectorProperties': ?connectorProperties,
      'connectorType': ?connectorType,
      'created': ?created,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'isInternal': ?isInternal,
      'lastModified': ?lastModified,
      'name': ?name,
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
      connectorId: pulumi.decodeOptional(map['connectorId'], pulumi.decodeInt),
      connectorName: pulumi.decodeOptional(
        map['connectorName'],
        pulumi.decodeString,
      ),
      connectorProperties: pulumi.decodeOptional(
        map['connectorProperties'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      connectorType: pulumi.decodeOptional(
        map['connectorType'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isInternal: pulumi.decodeOptional(map['isInternal'], pulumi.decodeBool),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
