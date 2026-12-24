// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A message representing a parameter to be tuned. Contains the name of the parameter and the suggested value to use for this trial.
class const GoogleCloudMlV1TrialParameterResponse({
  /// Must be set if ParameterType is DOUBLE or DISCRETE.
  required final pulumi.Input<double> floatValue,

  /// Must be set if ParameterType is INTEGER
  required final pulumi.Input<String> intValue,

  /// The name of the parameter.
  required final pulumi.Input<String> parameter,

  /// Must be set if ParameterTypeis CATEGORICAL
  required final pulumi.Input<String> stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'floatValue': floatValue,
      'intValue': intValue,
      'parameter': parameter,
      'stringValue': stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      floatValue: pulumi.decodeInput(map['floatValue'], pulumi.decodeNumber),
      intValue: pulumi.decodeInput(map['intValue'], pulumi.decodeString),
      parameter: pulumi.decodeInput(map['parameter'], pulumi.decodeString),
      stringValue: pulumi.decodeInput(map['stringValue'], pulumi.decodeString),
    );
  }
}
