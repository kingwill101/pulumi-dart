// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionEnvironment({
  /// Map of environment variables available to your Lambda function during execution.
  final pulumi.Input<Map<String, String>?>? variables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'variables': ?variables};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      variables: pulumi.decodeOptionalInput(
        map['variables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
