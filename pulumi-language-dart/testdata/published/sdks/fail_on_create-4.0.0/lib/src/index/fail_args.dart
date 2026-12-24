// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_fail_args_doc}
/// Arguments for fail.
/// {@endtemplate}
/// {@macro pulumi_index_fail_args_doc}
class FailArgs {
  final pulumi.Input<bool> value;

  /// Creates a new [FailArgs].
  /// [value] Required.
  const FailArgs({
    required this.value,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': value,
    };
  }

  factory FailArgs.fromMap(Map<String, dynamic> map) {
    return FailArgs(
      value: pulumi.Input.fromValue(map['value'] as bool),
    );
  }
}
