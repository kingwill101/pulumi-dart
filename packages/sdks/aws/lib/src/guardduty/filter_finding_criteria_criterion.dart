// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FilterFindingCriteriaCriterion({
  /// List of string values to be evaluated.
  final pulumi.Input<List<String>?>? equals,

  /// Name of the field to be evaluated. The full list of field names can be found in [AWS documentation](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_filter-findings.html#filter_criteria).
  required final pulumi.Input<String> field,

  /// Value to be evaluated. Accepts either an integer given as a string (i.e., enclosed in quotations) or a date in [RFC 3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? greaterThan,

  /// Value to be evaluated. Accepts either an integer given as a string (i.e., enclosed in quotations) or a date in [RFC 3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? greaterThanOrEqual,

  /// Value to be evaluated. Accepts either an integer given as a string (i.e., enclosed in quotations) or a date in [RFC 3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? lessThan,

  /// Value to be evaluated. Accepts either an integer given as a string (i.e., enclosed in quotations) or a date in [RFC 3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? lessThanOrEqual,

  /// List of string values to be evaluated as matching conditions.
  final pulumi.Input<List<String>?>? matches,

  /// List of string values to be evaluated.
  final pulumi.Input<List<String>?>? notEquals,

  /// List of string values to be evaluated as non-matching conditions.
  final pulumi.Input<List<String>?>? notMatches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'equals': ?equals,
      'field': field,
      'greaterThan': ?greaterThan,
      'greaterThanOrEqual': ?greaterThanOrEqual,
      'lessThan': ?lessThan,
      'lessThanOrEqual': ?lessThanOrEqual,
      'matches': ?matches,
      'notEquals': ?notEquals,
      'notMatches': ?notMatches,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      equals: pulumi.decodeOptionalInput(
        map['equals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      greaterThan: pulumi.decodeOptionalInput(
        map['greaterThan'],
        pulumi.decodeString,
      ),
      greaterThanOrEqual: pulumi.decodeOptionalInput(
        map['greaterThanOrEqual'],
        pulumi.decodeString,
      ),
      lessThan: pulumi.decodeOptionalInput(
        map['lessThan'],
        pulumi.decodeString,
      ),
      lessThanOrEqual: pulumi.decodeOptionalInput(
        map['lessThanOrEqual'],
        pulumi.decodeString,
      ),
      matches: pulumi.decodeOptionalInput(
        map['matches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notEquals: pulumi.decodeOptionalInput(
        map['notEquals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notMatches: pulumi.decodeOptionalInput(
        map['notMatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
