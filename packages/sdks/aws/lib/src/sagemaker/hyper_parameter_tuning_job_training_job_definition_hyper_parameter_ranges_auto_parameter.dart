// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperParameterTuningJobTrainingJobDefinitionHyperParameterRangesAutoParameter({
  /// Parameter name.
  required final pulumi.Input<String> name,

  /// Value hint for the parameter.
  required final pulumi.Input<String> valueHint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'valueHint': valueHint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      valueHint: pulumi.decodeInput(map['valueHint'], pulumi.decodeString),
    );
  }
}
