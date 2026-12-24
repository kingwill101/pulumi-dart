// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cool_module_some_resource_args_doc}
/// The set of arguments for SomeResource.
/// {@endtemplate}
/// {@macro pulumi_cool_module_some_resource_args_doc}
class const SomeResourceArgs({
  final pulumi.Input<String?>? resourceName,
  required final pulumi.Input<bool> theInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceName': ?resourceName,
      'theInput': theInput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceName: pulumi.decodeOptionalInput(map['resourceName'], pulumi.decodeString),
      theInput: pulumi.decodeInput(map['theInput'], pulumi.decodeBool),
    );
  }
}
