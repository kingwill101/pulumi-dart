// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_server_database_details_response_sqladmin_v1beta4.dart';

/// Result data returned by getDatabase.
class const GetDatabaseSqladminV1beta4Result({
  /// The Cloud SQL charset value.
  final String? charset,

  /// The Cloud SQL collation value.
  final String? collation,

  /// This field is deprecated and will be removed from a future version of the API.
  final String? etag,

  /// The name of the Cloud SQL instance. This does not include the project ID.
  final String? instance,

  /// This is always `sql#database`.
  final String? kind,

  /// The name of the database in the Cloud SQL instance. This does not include the project ID or instance name.
  final String? name,

  /// The project ID of the project containing the Cloud SQL database. The Google apps domain is prefixed if applicable.
  final String? project,

  /// The URI of this resource.
  final String? selfLink,
  final SqlServerDatabaseDetailsResponseSqladminV1beta4?
  sqlserverDatabaseDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'charset': ?charset,
      'collation': ?collation,
      'etag': ?etag,
      'instance': ?instance,
      'kind': ?kind,
      'name': ?name,
      'project': ?project,
      'selfLink': ?selfLink,
      'sqlserverDatabaseDetails': ?sqlserverDatabaseDetails?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      charset: pulumi.decodeOptional(map['charset'], pulumi.decodeString),
      collation: pulumi.decodeOptional(map['collation'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      instance: pulumi.decodeOptional(map['instance'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      sqlserverDatabaseDetails: pulumi.decodeNullableObject(
        map['sqlserverDatabaseDetails'],
        SqlServerDatabaseDetailsResponseSqladminV1beta4.fromMap,
      ),
    );
  }
}
