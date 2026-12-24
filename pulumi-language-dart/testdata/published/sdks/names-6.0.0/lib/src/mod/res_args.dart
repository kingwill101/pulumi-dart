// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mod_nested_res_args_doc}
/// The set of arguments for Res.
/// {@endtemplate}
/// {@macro pulumi_mod_nested_res_args_doc}
class const ResArgs({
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
