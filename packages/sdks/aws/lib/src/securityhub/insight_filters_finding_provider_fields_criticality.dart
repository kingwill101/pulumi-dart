// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightFiltersFindingProviderFieldsCriticality({
  /// The equal-to condition to be applied to a single field when querying for findings, provided as a String.
  final pulumi.Input<String?>? eq,

  /// The greater-than-equal condition to be applied to a single field when querying for findings, provided as a String.
  final pulumi.Input<String?>? gte,

  /// The less-than-equal condition to be applied to a single field when querying for findings, provided as a String.
  final pulumi.Input<String?>? lte,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'eq': ?eq, 'gte': ?gte, 'lte': ?lte};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eq: pulumi.decodeOptionalInput(map['eq'], pulumi.decodeString),
      gte: pulumi.decodeOptionalInput(map['gte'], pulumi.decodeString),
      lte: pulumi.decodeOptionalInput(map['lte'], pulumi.decodeString),
    );
  }
}
