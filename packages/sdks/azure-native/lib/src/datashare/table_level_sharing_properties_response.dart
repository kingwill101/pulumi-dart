// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Table level sharing properties dto for kusto data set properties
class const TableLevelSharingPropertiesResponse({
  /// External tables to be excluded in the data set
  final pulumi.Input<List<String>?>? externalTablesToExclude,

  /// External tables to be included in the data set
  final pulumi.Input<List<String>?>? externalTablesToInclude,

  /// Materialized views to be excluded in the data set
  final pulumi.Input<List<String>?>? materializedViewsToExclude,

  /// Materialized views to be included in the data set
  final pulumi.Input<List<String>?>? materializedViewsToInclude,

  /// Tables to be excluded in the data set
  final pulumi.Input<List<String>?>? tablesToExclude,

  /// Tables to be included in the data set
  final pulumi.Input<List<String>?>? tablesToInclude,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalTablesToExclude': ?externalTablesToExclude,
      'externalTablesToInclude': ?externalTablesToInclude,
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
