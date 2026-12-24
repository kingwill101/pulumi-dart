// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FindingsRefinementOutcomeFilter({
  /// The operator to be applied to the outcome variable.
  /// Possible values:
  /// EQUAL
  /// CONTAINS
  /// MATCHES_REGEX
  /// MATCHES_CIDR
  required final pulumi.Input<String> outcomeFilterOperator,

  /// The value of the outcome variable to match.
  required final pulumi.Input<String> outcomeValue,

  /// The outcome variable name.
  required final pulumi.Input<String> outcomeVariable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'outcomeFilterOperator': outcomeFilterOperator,
      'outcomeValue': outcomeValue,
      'outcomeVariable': outcomeVariable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outcomeFilterOperator: pulumi.decodeInput(
        map['outcomeFilterOperator'],
        pulumi.decodeString,
      ),
      outcomeValue: pulumi.decodeInput(
        map['outcomeValue'],
        pulumi.decodeString,
      ),
      outcomeVariable: pulumi.decodeInput(
        map['outcomeVariable'],
        pulumi.decodeString,
      ),
    );
  }
}
