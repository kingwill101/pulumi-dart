// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InferenceProfileModelSource({
  /// ARN of the model.
  required final pulumi.Input<String> copyFrom,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'copyFrom': copyFrom};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyFrom: pulumi.decodeInput(map['copyFrom'], pulumi.decodeString),
    );
  }
}
