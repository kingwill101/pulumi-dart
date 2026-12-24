// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_collection_info_connector_response.dart';

/// Result data returned by getConnector.
class const GetConnectorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Collection information
  final ConnectorCollectionInfoConnectorResponse? collection,

  /// Connector definition creation datetime
  final String? createdOn,

  /// Credentials authentication key (eg AWS ARN)
  final String? credentialsKey,

  /// Connector DisplayName (defaults to Name)
  final String? displayName,

  /// Connector id
  final String? id,

  /// Connector kind (eg aws)
  final String? kind,

  /// Connector location
  final String? location,

  /// Connector last modified datetime
  final String? modifiedOn,

  /// Connector name
  final String? name,

  /// Connector providerAccountId (determined from credentials)
  final String? providerAccountId,

  /// Identifying source report. (For AWS this is a CUR report name, defined with Daily and with Resources)
  final String? reportId,

  /// Connector status
  final String? status,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Connector type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'collection': ?collection?.toMap(),
      'createdOn': ?createdOn,
      'credentialsKey': ?credentialsKey,
      'displayName': ?displayName,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'providerAccountId': ?providerAccountId,
      'reportId': ?reportId,
      'status': ?status,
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
      collection: pulumi.decodeNullableObject(
        map['collection'],
        ConnectorCollectionInfoConnectorResponse.fromMap,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      credentialsKey: pulumi.decodeOptional(
        map['credentialsKey'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      providerAccountId: pulumi.decodeOptional(
        map['providerAccountId'],
        pulumi.decodeString,
      ),
      reportId: pulumi.decodeOptional(map['reportId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
