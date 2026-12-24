// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_sql_properties_response.dart';

/// Result data returned by getConnection.
class const GetConnectionResult({
  /// Cloud SQL properties.
  final CloudSqlPropertiesResponse? cloudSql,

  /// The creation timestamp of the connection.
  final String? creationTime,

  /// User provided description.
  final String? description,

  /// User provided display name for the connection.
  final String? friendlyName,

  /// True, if credential is configured for this connection.
  final bool? hasCredential,

  /// The last update timestamp of the connection.
  final String? lastModifiedTime,

  /// The resource name of the connection in the form of: `projects/{project_id}/locations/{location_id}/connections/{connection_id}`
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSql': ?cloudSql?.toMap(),
      'creationTime': ?creationTime,
      'description': ?description,
      'friendlyName': ?friendlyName,
      'hasCredential': ?hasCredential,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSql: pulumi.decodeNullableObject(
        map['cloudSql'],
        CloudSqlPropertiesResponse.fromMap,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hasCredential: pulumi.decodeOptional(
        map['hasCredential'],
        pulumi.decodeBool,
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
