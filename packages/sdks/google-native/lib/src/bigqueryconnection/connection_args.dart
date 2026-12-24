// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_sql_properties.dart';

/// {@template pulumi_bigqueryconnection_v1beta1_connection_args_doc}
/// The set of arguments for Connection.
/// {@endtemplate}
/// {@macro pulumi_bigqueryconnection_v1beta1_connection_args_doc}
class const ConnectionArgs({
  /// Cloud SQL properties.
  final pulumi.Input<CloudSqlProperties?>? cloudSql,

  /// Optional. Connection id that should be assigned to the created connection.
  final pulumi.Input<String?>? connectionId,

  /// User provided description.
  final pulumi.Input<String?>? description,

  /// User provided display name for the connection.
  final pulumi.Input<String?>? friendlyName,
  final pulumi.Input<String?>? location,

  /// The resource name of the connection in the form of: `projects/{project_id}/locations/{location_id}/connections/{connection_id}`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSql':
          ?pulumi.Input.mapOptionalInputValue<
            CloudSqlProperties,
            Map<String, dynamic>
          >(cloudSql, (value) => value.toMap()),
      'connectionId': ?connectionId,
      'description': ?description,
      'friendlyName': ?friendlyName,
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSql: pulumi.decodeOptionalObjectInput(
        map['cloudSql'],
        CloudSqlProperties.fromMap,
      ),
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
