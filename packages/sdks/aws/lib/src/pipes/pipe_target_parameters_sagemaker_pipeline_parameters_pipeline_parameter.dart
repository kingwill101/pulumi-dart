// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeTargetParametersSagemakerPipelineParametersPipelineParameter({
  /// Name of parameter to start execution of a SageMaker AI Model Building Pipeline. Maximum length of 256.
  required final pulumi.Input<String> name,

  /// Value of parameter to start execution of a SageMaker AI Model Building Pipeline. Maximum length of 1024.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
