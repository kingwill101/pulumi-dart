// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_values_args_doc}
/// Arguments for getValues.
/// {@endtemplate}
/// {@macro pulumi_index_get_values_args_doc}
class const GetValuesArgs({
  required final pulumi.Input<List<String>> names,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'names': names,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      names: pulumi.decodeInput(map['names'], (value) => pulumi.decodeList(value, pulumi.decodeString)),
    );
  }
}
