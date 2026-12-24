// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'nested_input.dart';

/// {@template pulumi_cool_module_some_resource_args_doc}
/// The set of arguments for SomeResource.
/// {@endtemplate}
/// {@macro pulumi_cool_module_some_resource_args_doc}
class const SomeResourceArgs({
  required final pulumi.Input<NestedInput> nested,
  required final pulumi.Input<bool> theInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nested': pulumi.Input.mapInputValue<NestedInput, Map<String, dynamic>>(nested, (value) => value.toMap()),
      'the_input': theInput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nested: pulumi.decodeObjectInput(map['nested'], NestedInput.fromMap),
      theInput: pulumi.decodeInput(map['the_input'], pulumi.decodeBool),
    );
  }
}
