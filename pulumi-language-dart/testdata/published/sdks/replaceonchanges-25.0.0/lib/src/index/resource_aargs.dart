// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_resource_aargs_doc}
/// The set of arguments for ResourceA.
/// {@endtemplate}
/// {@macro pulumi_index_resource_aargs_doc}
class const ResourceAArgs({
  final pulumi.Input<bool?>? replaceProp,
  required final pulumi.Input<bool> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replaceProp': ?replaceProp,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replaceProp: pulumi.decodeOptionalInput(map['replaceProp'], pulumi.decodeBool),
      value: pulumi.decodeInput(map['value'], pulumi.decodeBool),
    );
  }
}
