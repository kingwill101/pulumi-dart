// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EvaluationGoldenTurnStepExpectationUpdatedVariables({
  /// Dummy property.
  final pulumi.Input<String?>? notes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'notes': ?notes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
    );
  }
}
