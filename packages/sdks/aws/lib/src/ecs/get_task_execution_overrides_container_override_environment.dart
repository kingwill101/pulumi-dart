// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTaskExecutionOverridesContainerOverrideEnvironment({
  /// Name of the key-value pair. For environment variables, this is the name of the environment variable.
  required final pulumi.Input<String> key,

  /// Value of the key-value pair. For environment variables, this is the value of the environment variable.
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
