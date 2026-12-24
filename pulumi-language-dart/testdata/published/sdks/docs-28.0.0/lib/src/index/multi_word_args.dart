// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_multi_word_args_doc}
/// Arguments for multiWord.
/// {@endtemplate}
/// {@macro pulumi_index_multi_word_args_doc}
class const MultiWordArgs({
  /// Will be used to set out.
  required final pulumi.Input<bool> in_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'in': in_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      in_: pulumi.decodeInput(map['in'], pulumi.decodeBool),
    );
  }
}
