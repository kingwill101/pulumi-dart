// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataCellsFilterTableDataRowFilter({
  /// (Optional) A wildcard that matches all rows. Required when applying column-level filtering without row-level filtering. Use an empty block: `allRowsWildcard {}`.
  final pulumi.Input<Map<String, dynamic>?>? allRowsWildcard,

  /// (Optional) A PartiQL predicate expression for row-level filtering.
  final pulumi.Input<String?>? filterExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allRowsWildcard': ?allRowsWildcard,
      'filterExpression': ?filterExpression,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allRowsWildcard: pulumi.decodeOptionalInput(
        map['allRowsWildcard'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      filterExpression: pulumi.decodeOptionalInput(
        map['filterExpression'],
        pulumi.decodeString,
      ),
    );
  }
}
