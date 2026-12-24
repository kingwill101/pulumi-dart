// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_config_args_doc}
/// Arguments for getConfig.
/// {@endtemplate}
/// {@macro pulumi_index_get_config_args_doc}
class const GetConfigArgs({
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'text': text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
