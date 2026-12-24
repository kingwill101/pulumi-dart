// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_invoke_secret_args_doc}
/// Arguments for invokeSecret.
/// {@endtemplate}
/// {@macro pulumi_index_invoke_secret_args_doc}
class const InvokeSecretArgs({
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
