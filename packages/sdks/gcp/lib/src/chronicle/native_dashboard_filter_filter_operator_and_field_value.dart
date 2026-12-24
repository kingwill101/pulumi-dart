// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NativeDashboardFilterFilterOperatorAndFieldValue({
  /// The values for the modifier. All operators should have a single
  /// value other than 'IN' and 'BETWEEN'.
  final pulumi.Input<List<String>?>? fieldValues,

  /// The operator to apply to the field.
  /// Possible values are: `EQUAL`, `NOT_EQUAL`, `IN`, `GREATER_THAN`, `GREATER_THAN_OR_EQUAL_TO`, `LESS_THAN`, `LESS_THAN_OR_EQUAL_TO`, `BETWEEN`, `PAST`, `IS_NULL`, `IS_NOT_NULL`, `STARTS_WITH`, `ENDS_WITH`, `DOES_NOT_STARTS_WITH`, `DOES_NOT_ENDS_WITH`, `NOT_IN`, `CONTAINS`, `DOES_NOT_CONTAIN`.
  final pulumi.Input<String?>? filterOperator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldValues': ?fieldValues,
      'filterOperator': ?filterOperator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldValues: pulumi.decodeOptionalInput(
        map['fieldValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filterOperator: pulumi.decodeOptionalInput(
        map['filterOperator'],
        pulumi.decodeString,
      ),
    );
  }
}
