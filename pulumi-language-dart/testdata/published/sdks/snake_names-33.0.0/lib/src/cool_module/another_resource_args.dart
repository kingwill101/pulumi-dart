// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cool_module_another_resource_args_doc}
/// The set of arguments for AnotherResource.
/// {@endtemplate}
/// {@macro pulumi_cool_module_another_resource_args_doc}
class const AnotherResourceArgs({
  required final pulumi.Input<String> theInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'the_input': theInput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      theInput: pulumi.decodeInput(map['the_input'], pulumi.decodeString),
    );
  }
}
