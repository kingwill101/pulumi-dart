// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_component_foreign_child_args_doc}
/// The set of arguments for ComponentForeignChild.
/// {@endtemplate}
/// {@macro pulumi_index_component_foreign_child_args_doc}
class const ComponentForeignChildArgs({
  required final pulumi.Input<bool> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeInput(map['value'], pulumi.decodeBool),
    );
  }
}
