// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getInstance.
class const GetInstanceResult({
  /// Output Only. The globally unique hostname of the database.
  final String? databaseUrl,

  /// The fully qualified resource name of the database instance, in the form: `projects/{project-number}/locations/{location-id}/instances/{database-id}`.
  final String? name,

  /// The resource name of the project this instance belongs to. For example: `projects/{project-number}`.
  final String? project,

  /// The database's lifecycle state. Read-only.
  final String? state,

  /// Immutable. The database instance type. On creation only USER_DATABASE is allowed, which is also the default when omitted.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseUrl': ?databaseUrl,
      'name': ?name,
      'project': ?project,
      'state': ?state,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseUrl: pulumi.decodeOptional(
        map['databaseUrl'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
