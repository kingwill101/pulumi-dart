import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_postgresql_databases_database.dart';

/// Result data returned by getPostgresqlDatabases.
class const GetPostgresqlDatabasesResult({
  final List<GetPostgresqlDatabasesDatabase>? databases,
  final String? projectId,
  final List<String>? queries,
  final int? total,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases': ?switch (databases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPostgresqlDatabasesDatabase,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'projectId': ?projectId,
      'queries': ?queries,
      'total': ?total,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databases: pulumi.decodeOptional(
        map['databases'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPostgresqlDatabasesDatabase.fromMap,
        ),
      ),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      queries: pulumi.decodeOptional(
        map['queries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      total: pulumi.decodeOptional(map['total'], pulumi.decodeInt),
    );
  }
}
