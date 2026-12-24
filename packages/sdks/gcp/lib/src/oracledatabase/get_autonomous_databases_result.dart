// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_autonomous_databases_autonomous_database.dart';

/// Result data returned by getAutonomousDatabases.
class const GetAutonomousDatabasesResult({
  final List<GetAutonomousDatabasesAutonomousDatabase>? autonomousDatabases,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autonomousDatabases': ?switch (autonomousDatabases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAutonomousDatabasesAutonomousDatabase,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autonomousDatabases: pulumi.decodeOptional(
        map['autonomousDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabasesAutonomousDatabase.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
