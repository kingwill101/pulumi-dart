// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of the link mapping of prediction.
class const PredictionResponseMappings({
  /// The grade of the link mapping.
  required final pulumi.Input<String> grade,

  /// The reason of the link mapping.
  required final pulumi.Input<String> reason,

  /// The score of the link mapping.
  required final pulumi.Input<String> score,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'grade': grade, 'reason': reason, 'score': score};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grade: pulumi.decodeInput(map['grade'], pulumi.decodeString),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      score: pulumi.decodeInput(map['score'], pulumi.decodeString),
    );
  }
}
