// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppTemplateInitContainerEnv({
  /// The name of the Container App.
  required final pulumi.Input<String> name,

  /// The name of the secret that contains the value for this environment variable.
  required final pulumi.Input<String> secretName,

  /// The HTTP Header value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'secretName': secretName,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
