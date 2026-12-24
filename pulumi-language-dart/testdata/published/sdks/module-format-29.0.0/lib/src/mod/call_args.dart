// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'resource_type.dart';

/// {@template pulumi_mod_nested_resource_call_args_doc}
/// Arguments for call.
/// {@endtemplate}
/// {@macro pulumi_mod_nested_resource_call_args_doc}
class const CallArgs({
  required final pulumi.Input<ResourceType> self,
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
      self: pulumi.decodeInput(map['__self__'], (value) => value as ResourceType),
      input: pulumi.decodeInput(map['input'], pulumi.decodeString),
    );
  }
}
