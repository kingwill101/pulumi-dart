// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Environment
class const EnvironmentResponse({
  /// Environment variable key-value pairs. For more information, see [Using Lambda environment variables](https://docs.aws.amazon.com/lambda/latest/dg/configuration-envvars.html).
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
