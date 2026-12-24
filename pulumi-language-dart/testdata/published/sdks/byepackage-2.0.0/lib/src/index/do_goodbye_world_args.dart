// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_do_goodbye_world_args_doc}
/// Arguments for doGoodbyeWorld.
/// {@endtemplate}
/// {@macro pulumi_index_do_goodbye_world_args_doc}
class const DoGoodbyeWorldArgs({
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
