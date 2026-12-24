// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_secret_invoke_args_doc}
/// Arguments for secretInvoke.
/// {@endtemplate}
/// {@macro pulumi_index_secret_invoke_args_doc}
class const SecretInvokeArgs({
  required final pulumi.Input<bool> secretResponse,
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretResponse': secretResponse,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretResponse: pulumi.decodeInput(map['secretResponse'], pulumi.decodeBool),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
