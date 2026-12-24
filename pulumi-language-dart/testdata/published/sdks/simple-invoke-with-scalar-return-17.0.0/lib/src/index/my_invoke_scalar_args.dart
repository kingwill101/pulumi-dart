// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_my_invoke_scalar_args_doc}
/// Arguments for myInvokeScalar.
/// {@endtemplate}
/// {@macro pulumi_index_my_invoke_scalar_args_doc}
class const MyInvokeScalarArgs({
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
