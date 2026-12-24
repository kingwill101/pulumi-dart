// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationInfoTypeTransformationsTransformationPrimitiveTransformationCryptoDeterministicConfigSurrogateInfoTypeSensitivityScore({
  /// The sensitivity score applied to the resource.
  /// Possible values are: `SENSITIVITY_LOW`, `SENSITIVITY_MODERATE`, `SENSITIVITY_HIGH`.
  required final pulumi.Input<String> score,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'score': score};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(score: pulumi.decodeInput(map['score'], pulumi.decodeString));
  }
}
