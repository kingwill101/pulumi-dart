// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_identity_invoke_args_doc}
/// Arguments for identity.
/// {@endtemplate}
/// {@macro pulumi_index_identity_invoke_args_doc}
class const IdentityInvokeArgs({
  required final pulumi.Input<String> input,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'input': input,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      input: pulumi.decodeInput(map['input'], pulumi.decodeString),
    );
  }
}
