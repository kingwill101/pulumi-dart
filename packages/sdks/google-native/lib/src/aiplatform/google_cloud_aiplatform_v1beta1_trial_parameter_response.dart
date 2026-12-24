// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A message representing a parameter to be tuned.
class const GoogleCloudAiplatformV1beta1TrialParameterResponse({
  /// The ID of the parameter. The parameter should be defined in StudySpec's Parameters.
  required final pulumi.Input<String> parameterId,

  /// The value of the parameter. `number_value` will be set if a parameter defined in StudySpec is in type 'INTEGER', 'DOUBLE' or 'DISCRETE'. `string_value` will be set if a parameter defined in StudySpec is in type 'CATEGORICAL'.
  required final pulumi.Input<dynamic> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parameterId': parameterId, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterId: pulumi.decodeInput(map['parameterId'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], (value) => value),
    );
  }
}
