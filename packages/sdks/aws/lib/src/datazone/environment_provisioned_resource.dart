// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentProvisionedResource({
  /// The name of the environment.
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> provider,
  required final pulumi.Input<String> type,

  /// The value of an environment profile parameter.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'provider': provider,
      'type': type,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provider: pulumi.decodeInput(map['provider'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
