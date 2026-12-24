// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_invoke_with_default_args_doc}
/// Arguments for invokeWithDefault.
/// {@endtemplate}
/// {@macro pulumi_index_invoke_with_default_args_doc}
class InvokeWithDefaultArgs {
  final pulumi.Input<String?>? value;

  /// Creates a new [InvokeWithDefaultArgs].
  /// [value] Optional.
  InvokeWithDefaultArgs({
    pulumi.Input<String?>? value,
  }) : value = value ?? pulumi.Input.fromValue('default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?value,
    };
  }

  factory InvokeWithDefaultArgs.fromMap(Map<String, dynamic> map) {
    return InvokeWithDefaultArgs(
      value: (() { final guardedValue = map['value']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
