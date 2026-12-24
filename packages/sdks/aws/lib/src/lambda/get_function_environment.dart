// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionEnvironment({
  /// Map of environment variables that are accessible from the function code during execution.
  required final pulumi.Input<Map<String, String>> variables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'variables': variables};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      variables: pulumi.decodeInput(
        map['variables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
