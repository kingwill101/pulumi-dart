// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_multi_word_args_doc}
/// Arguments for multiWord.
/// {@endtemplate}
/// {@macro pulumi_index_multi_word_args_doc}
class MultiWordArgs {
  /// Will be used to set out.
  final pulumi.Input<bool> in_;

  /// Creates a new [MultiWordArgs].
  /// [in_] Will be used to set out.
  const MultiWordArgs({
    required this.in_,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'in': in_,
    };
  }

  factory MultiWordArgs.fromMap(Map<String, dynamic> map) {
    return MultiWordArgs(
      in_: pulumi.Input.fromValue(map['in'] as bool),
    );
  }
}
