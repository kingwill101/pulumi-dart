// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppTemplateInitContainerEnv({
  /// The name of the environment variable for the container.
  required final pulumi.Input<String> name,

  /// The name of the secret that contains the value for this environment variable.
  final pulumi.Input<String?>? secretName,

  /// The value for this environment variable.
  ///
  /// &gt; **Note:** This value is ignored if `secretName` is used
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'secretName': ?secretName,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
