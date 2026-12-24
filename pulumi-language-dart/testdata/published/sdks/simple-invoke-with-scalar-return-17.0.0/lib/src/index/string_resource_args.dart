// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_string_resource_args_doc}
/// The set of arguments for StringResource.
/// {@endtemplate}
/// {@macro pulumi_index_string_resource_args_doc}
class const StringResourceArgs({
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
