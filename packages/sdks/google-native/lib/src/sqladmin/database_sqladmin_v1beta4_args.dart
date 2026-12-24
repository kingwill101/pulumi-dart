// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_server_database_details_sqladmin_v1beta4.dart';

/// {@template pulumi_sqladmin_v1beta4_database_sqladmin_v1beta4_args_doc}
/// The set of arguments for Database.
/// {@endtemplate}
/// {@macro pulumi_sqladmin_v1beta4_database_sqladmin_v1beta4_args_doc}
class const DatabaseSqladminV1beta4Args({
  /// The Cloud SQL charset value.
  final pulumi.Input<String?>? charset,

  /// The Cloud SQL collation value.
  final pulumi.Input<String?>? collation,

  /// This field is deprecated and will be removed from a future version of the API.
  final pulumi.Input<String?>? etag,

  /// The name of the Cloud SQL instance. This does not include the project ID.
  required final pulumi.Input<String> instance,

  /// This is always `sql#database`.
  final pulumi.Input<String?>? kind,

  /// The name of the database in the Cloud SQL instance. This does not include the project ID or instance name.
  final pulumi.Input<String?>? name,

  /// The project ID of the project containing the Cloud SQL database. The Google apps domain is prefixed if applicable.
  final pulumi.Input<String?>? project,

  /// The URI of this resource.
  final pulumi.Input<String?>? selfLink,
  final pulumi.Input<SqlServerDatabaseDetailsSqladminV1beta4?>?
  sqlserverDatabaseDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'charset': ?charset,
      'collation': ?collation,
      'etag': ?etag,
      'instance': instance,
      'kind': ?kind,
      'name': ?name,
      'project': ?project,
      'selfLink': ?selfLink,
      'sqlserverDatabaseDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SqlServerDatabaseDetailsSqladminV1beta4,
            Map<String, dynamic>
          >(sqlserverDatabaseDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      charset: pulumi.decodeOptionalInput(map['charset'], pulumi.decodeString),
      collation: pulumi.decodeOptionalInput(
        map['collation'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      sqlserverDatabaseDetails: pulumi.decodeOptionalObjectInput(
        map['sqlserverDatabaseDetails'],
        SqlServerDatabaseDetailsSqladminV1beta4.fromMap,
      ),
    );
  }
}
