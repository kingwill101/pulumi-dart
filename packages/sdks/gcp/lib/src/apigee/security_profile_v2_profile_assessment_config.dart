// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityProfileV2ProfileAssessmentConfig({
  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> assessment,

  /// The weight of the assessment.
  /// Possible values are: `MINOR`, `MODERATE`, `MAJOR`.
  required final pulumi.Input<String> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'assessment': assessment, 'weight': weight};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessment: pulumi.decodeInput(map['assessment'], pulumi.decodeString),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeString),
    );
  }
}
