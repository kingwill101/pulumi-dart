// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_databases_database.dart';

/// Result data returned by getDatabases.
class const GetDatabasesResult({
  final List<GetDatabasesDatabase>? databases,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instance,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases': ?switch (databases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDatabasesDatabase, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'instance': ?instance,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databases: pulumi.decodeOptional(
        map['databases'],
        (value) => pulumi.decodeObjectList(value, GetDatabasesDatabase.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instance: pulumi.decodeOptional(map['instance'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
