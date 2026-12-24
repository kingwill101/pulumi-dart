// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowOnExceptionStepTagStepDetailsTag({
  /// Name assigned to the tag that you create.
  required final pulumi.Input<String> key,

  /// Value that corresponds to the key.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
