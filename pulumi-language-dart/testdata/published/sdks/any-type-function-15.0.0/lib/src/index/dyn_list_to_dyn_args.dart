// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_dyn_list_to_dyn_args_doc}
/// Arguments for dynListToDyn.
/// {@endtemplate}
/// {@macro pulumi_index_dyn_list_to_dyn_args_doc}
class const DynListToDynArgs({
  final pulumi.Input<List<dynamic>?>? inputs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputs': ?inputs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputs: pulumi.decodeOptionalInput(map['inputs'], (value) => pulumi.decodeList(value, (value) => value)),
    );
  }
}
