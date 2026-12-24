// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRuleCriteriaCriticality({
  /// The equal-to condition to be applied to a single field when querying for findings, provided as a String.
  final pulumi.Input<double?>? eq,
  final pulumi.Input<double?>? gt,

  /// The greater-than-equal condition to be applied to a single field when querying for findings, provided as a String.
  final pulumi.Input<double?>? gte,
  final pulumi.Input<double?>? lt,

  /// The less-than-equal condition to be applied to a single field when querying for findings, provided as a String.
  final pulumi.Input<double?>? lte,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eq': ?eq,
      'gt': ?gt,
      'gte': ?gte,
      'lt': ?lt,
      'lte': ?lte,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eq: pulumi.decodeOptionalInput(map['eq'], pulumi.decodeNumber),
      gt: pulumi.decodeOptionalInput(map['gt'], pulumi.decodeNumber),
      gte: pulumi.decodeOptionalInput(map['gte'], pulumi.decodeNumber),
      lt: pulumi.decodeOptionalInput(map['lt'], pulumi.decodeNumber),
      lte: pulumi.decodeOptionalInput(map['lte'], pulumi.decodeNumber),
    );
  }
}
