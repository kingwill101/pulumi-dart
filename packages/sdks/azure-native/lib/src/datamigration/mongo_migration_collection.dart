// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Mongo source and target database and collection details.
class const MongoMigrationCollection({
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
      'sourceCollection': ?sourceCollection,
      'sourceDatabase': ?sourceDatabase,
      'targetCollection': ?targetCollection,
      'targetDatabase': ?targetDatabase,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
