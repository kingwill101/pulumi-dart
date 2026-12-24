// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVariablesEncrypted({
  /// The description of the Automation Variable.
  required final pulumi.Input<String> description,

  /// Specifies if the Automation Variable is encrypted.
  required final pulumi.Input<bool> encrypted,
  required final pulumi.Input<String> id,

  /// The name of the Automation Variable.
  required final pulumi.Input<String> name,

  /// The value of the Automation Variable.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'encrypted': encrypted,
      'id': id,
      'name': name,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      encrypted: pulumi.decodeInput(map['encrypted'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
