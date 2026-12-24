// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AttachedDatabaseConfigurationSharing({
  /// List of external tables exclude from the follower database.
  final pulumi.Input<List<String>?>? externalTablesToExcludes,

  /// List of external tables to include in the follower database.
  final pulumi.Input<List<String>?>? externalTablesToIncludes,

  /// List of functions to exclude from the follower database.
  final pulumi.Input<List<String>?>? functionsToExcludes,

  /// List of functions to include in the follower database.
  final pulumi.Input<List<String>?>? functionsToIncludes,

  /// List of materialized views exclude from the follower database.
  final pulumi.Input<List<String>?>? materializedViewsToExcludes,

  /// List of materialized views to include in the follower database.
  final pulumi.Input<List<String>?>? materializedViewsToIncludes,

  /// List of tables to exclude from the follower database.
  final pulumi.Input<List<String>?>? tablesToExcludes,

  /// List of tables to include in the follower database.
  final pulumi.Input<List<String>?>? tablesToIncludes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalTablesToExcludes': ?externalTablesToExcludes,
      'externalTablesToIncludes': ?externalTablesToIncludes,
      'functionsToExcludes': ?functionsToExcludes,
      'functionsToIncludes': ?functionsToIncludes,
      'materializedViewsToExcludes': ?materializedViewsToExcludes,
      'materializedViewsToIncludes': ?materializedViewsToIncludes,
      'tablesToExcludes': ?tablesToExcludes,
      'tablesToIncludes': ?tablesToIncludes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalTablesToExcludes: pulumi.decodeOptionalInput(
        map['externalTablesToExcludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      externalTablesToIncludes: pulumi.decodeOptionalInput(
        map['externalTablesToIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      functionsToExcludes: pulumi.decodeOptionalInput(
        map['functionsToExcludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      functionsToIncludes: pulumi.decodeOptionalInput(
        map['functionsToIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      materializedViewsToExcludes: pulumi.decodeOptionalInput(
        map['materializedViewsToExcludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      materializedViewsToIncludes: pulumi.decodeOptionalInput(
        map['materializedViewsToIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tablesToExcludes: pulumi.decodeOptionalInput(
        map['tablesToExcludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tablesToIncludes: pulumi.decodeOptionalInput(
        map['tablesToIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
