// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_multi_argument_invoke_args_doc}
/// Arguments for multiArgumentInvoke.
/// {@endtemplate}
/// {@macro pulumi_index_multi_argument_invoke_args_doc}
class const MultiArgumentInvokeArgs({
  required final pulumi.Input<String> first,
  final pulumi.Input<String?>? second,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'first': first,
      'second': ?second,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      first: pulumi.decodeInput(map['first'], pulumi.decodeString),
      second: pulumi.decodeOptionalInput(map['second'], pulumi.decodeString),
    );
  }
}
