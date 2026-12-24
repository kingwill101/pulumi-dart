// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_mine_resource_index_mine_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_mine_resource_index_mine_args_doc}
class const ResourceIndexMineArgs({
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
