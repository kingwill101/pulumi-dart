// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FindingsFilterFindingCriteriaCriterion({
  /// Value for the property exclusively matches (equals an exact match for) all the specified values. If you specify multiple values, Amazon Macie uses AND logic to join the values.
  final pulumi.Input<List<String>?>? eqExactMatches,

  /// Value for the property matches (equals) the specified value. If you specify multiple values, Amazon Macie uses OR logic to join the values.
  final pulumi.Input<List<String>?>? eqs,

  /// Name of the field to be evaluated.
  required final pulumi.Input<String> field,

  /// Value for the property is greater than the specified value.
  final pulumi.Input<String?>? gt,

  /// Value for the property is greater than or equal to the specified value.
  final pulumi.Input<String?>? gte,

  /// Value for the property is less than the specified value.
  final pulumi.Input<String?>? lt,

  /// Value for the property is less than or equal to the specified value.
  final pulumi.Input<String?>? lte,

  /// Value for the property doesn't match (doesn't equal) the specified value. If you specify multiple values, Amazon Macie uses OR logic to join the values.
  final pulumi.Input<List<String>?>? neqs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eqExactMatches': ?eqExactMatches,
      'eqs': ?eqs,
      'field': field,
      'gt': ?gt,
      'gte': ?gte,
      'lt': ?lt,
      'lte': ?lte,
      'neqs': ?neqs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eqExactMatches: pulumi.decodeOptionalInput(
        map['eqExactMatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      eqs: pulumi.decodeOptionalInput(
        map['eqs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      gt: pulumi.decodeOptionalInput(map['gt'], pulumi.decodeString),
      gte: pulumi.decodeOptionalInput(map['gte'], pulumi.decodeString),
      lt: pulumi.decodeOptionalInput(map['lt'], pulumi.decodeString),
      lte: pulumi.decodeOptionalInput(map['lte'], pulumi.decodeString),
      neqs: pulumi.decodeOptionalInput(
        map['neqs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
