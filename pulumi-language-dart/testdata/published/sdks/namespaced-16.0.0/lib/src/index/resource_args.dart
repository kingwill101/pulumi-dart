// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_component/index.dart' as pulumi_component_index;

/// {@template pulumi_index_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_resource_args_doc}
class const ResourceArgs({
  final pulumi.Input<pulumi_component_index.Custom?>? resourceRef,
  required final pulumi.Input<bool> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceRef': ?resourceRef,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceRef: pulumi.decodeOptionalInput(map['resourceRef'], (value) => value as pulumi_component_index.Custom),
      value: pulumi.decodeInput(map['value'], pulumi.decodeBool),
    );
  }
}
