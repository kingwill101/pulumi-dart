// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetScriptDagNodeArg({
  /// Name of the argument or property.
  required final pulumi.Input<String> name,

  /// Boolean if the value is used as a parameter. Defaults to `false`.
  final pulumi.Input<bool?>? param,

  /// Value of the argument or property.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'param': ?param, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      param: pulumi.decodeOptionalInput(map['param'], pulumi.decodeBool),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
