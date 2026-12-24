// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Tables that will be included and excluded in the follower database
class const TableLevelSharingPropertiesResponse({
  /// List of external tables to exclude from the follower database
  final pulumi.Input<List<String>?>? externalTablesToExclude,

  /// List of external tables to include in the follower database
  final pulumi.Input<List<String>?>? externalTablesToInclude,

  /// List of functions to exclude from the follower database
  final pulumi.Input<List<String>?>? functionsToExclude,

  /// List of functions to include in the follower database
  final pulumi.Input<List<String>?>? functionsToInclude,

  /// List of materialized views to exclude from the follower database
  final pulumi.Input<List<String>?>? materializedViewsToExclude,

  /// List of materialized views to include in the follower database
  final pulumi.Input<List<String>?>? materializedViewsToInclude,

  /// List of tables to exclude from the follower database
  final pulumi.Input<List<String>?>? tablesToExclude,

  /// List of tables to include in the follower database
  final pulumi.Input<List<String>?>? tablesToInclude,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalTablesToExclude': ?externalTablesToExclude,
      'externalTablesToInclude': ?externalTablesToInclude,
      'functionsToExclude': ?functionsToExclude,
      'functionsToInclude': ?functionsToInclude,
      'materializedViewsToExclude': ?materializedViewsToExclude,
      'materializedViewsToInclude': ?materializedViewsToInclude,
      'tablesToExclude': ?tablesToExclude,
      'tablesToInclude': ?tablesToInclude,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalTablesToExclude: pulumi.decodeOptionalInput(
        map['externalTablesToExclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      externalTablesToInclude: pulumi.decodeOptionalInput(
        map['externalTablesToInclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      functionsToExclude: pulumi.decodeOptionalInput(
        map['functionsToExclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      functionsToInclude: pulumi.decodeOptionalInput(
        map['functionsToInclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      materializedViewsToExclude: pulumi.decodeOptionalInput(
        map['materializedViewsToExclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      materializedViewsToInclude: pulumi.decodeOptionalInput(
        map['materializedViewsToInclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tablesToExclude: pulumi.decodeOptionalInput(
        map['tablesToExclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tablesToInclude: pulumi.decodeOptionalInput(
        map['tablesToInclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
