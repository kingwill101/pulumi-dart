// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_do_goodbye_args_doc}
/// Arguments for doGoodbye.
/// {@endtemplate}
/// {@macro pulumi_index_do_goodbye_args_doc}
class const DoGoodbyeArgs({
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
