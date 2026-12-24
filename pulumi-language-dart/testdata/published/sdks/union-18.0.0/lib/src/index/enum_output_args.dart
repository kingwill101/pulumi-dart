// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_enum_output_args_doc}
/// The set of arguments for EnumOutput.
/// {@endtemplate}
/// {@macro pulumi_index_enum_output_args_doc}
class const EnumOutputArgs({
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
