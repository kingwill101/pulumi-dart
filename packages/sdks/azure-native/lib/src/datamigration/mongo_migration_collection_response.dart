// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_migration_progress_details_response.dart';

/// Mongo source and target database and collection details.
class const MongoMigrationCollectionResponse({
  /// Detailed migration status. Not included by default.
  required final pulumi.Input<MongoMigrationProgressDetailsResponse>
  migrationProgressDetails,

  /// Source collection name.
  final pulumi.Input<String?>? sourceCollection,

  /// Source database name.
  final pulumi.Input<String?>? sourceDatabase,

  /// Target collection name.
  final pulumi.Input<String?>? targetCollection,

  /// Target database name.
  final pulumi.Input<String?>? targetDatabase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrationProgressDetails':
          pulumi.Input.mapInputValue<
            MongoMigrationProgressDetailsResponse,
            Map<String, dynamic>
          >(migrationProgressDetails, (value) => value.toMap()),
      'sourceCollection': ?sourceCollection,
      'sourceDatabase': ?sourceDatabase,
      'targetCollection': ?targetCollection,
      'targetDatabase': ?targetDatabase,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrationProgressDetails: pulumi.decodeObjectInput(
        map['migrationProgressDetails'],
        MongoMigrationProgressDetailsResponse.fromMap,
      ),
      sourceCollection: pulumi.decodeOptionalInput(
        map['sourceCollection'],
        pulumi.decodeString,
      ),
      sourceDatabase: pulumi.decodeOptionalInput(
        map['sourceDatabase'],
        pulumi.decodeString,
      ),
      targetCollection: pulumi.decodeOptionalInput(
        map['targetCollection'],
        pulumi.decodeString,
      ),
      targetDatabase: pulumi.decodeOptionalInput(
        map['targetDatabase'],
        pulumi.decodeString,
      ),
    );
  }
}
