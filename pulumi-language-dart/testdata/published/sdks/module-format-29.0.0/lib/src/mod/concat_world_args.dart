// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mod_nested_concat_world_concat_world_args_doc}
/// Arguments for concatWorld.
/// {@endtemplate}
/// {@macro pulumi_mod_nested_concat_world_concat_world_args_doc}
class const ConcatWorldArgs({
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
