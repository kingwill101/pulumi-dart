// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'resource_index_mine.dart';

/// {@template pulumi_index_mine_call_index_mine_args_doc}
/// Arguments for call.
/// {@endtemplate}
/// {@macro pulumi_index_mine_call_index_mine_args_doc}
class const CallIndexMineArgs({
  required final pulumi.Input<ResourceIndexMine> self,
  required final pulumi.Input<String> input,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      '__self__': self,
      'input': input,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      self: pulumi.decodeInput(map['__self__'], (value) => value as ResourceIndexMine),
      input: pulumi.decodeInput(map['input'], pulumi.decodeString),
    );
  }
}
