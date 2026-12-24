// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomModelsModelSummary({
  /// Creation time of the model.
  required final pulumi.Input<String> creationTime,

  /// ARN of the custom model.
  required final pulumi.Input<String> modelArn,

  /// Name of the custom model.
  required final pulumi.Input<String> modelName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': creationTime,
      'modelArn': modelArn,
      'modelName': modelName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      modelArn: pulumi.decodeInput(map['modelArn'], pulumi.decodeString),
      modelName: pulumi.decodeInput(map['modelName'], pulumi.decodeString),
    );
  }
}
