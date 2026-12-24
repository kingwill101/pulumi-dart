// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QaQuestionMetrics({
  /// (Output)
  /// Accuracy of the model. Measures the percentage of correct answers the
  /// model gave on the test set.
  final pulumi.Input<double?>? accuracy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accuracy': ?accuracy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accuracy: pulumi.decodeOptionalInput(
        map['accuracy'],
        pulumi.decodeNumber,
      ),
    );
  }
}
