// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_example_args_doc}
/// The set of arguments for Example.
/// {@endtemplate}
/// {@macro pulumi_index_example_args_doc}
class const ExampleArgs({
  final pulumi.Input<List<dynamic>?>? arrayOfUnionOf,
  final pulumi.Input<dynamic>? unionOf,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayOfUnionOf': ?arrayOfUnionOf,
      'unionOf': ?unionOf,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayOfUnionOf: pulumi.decodeOptionalInput(map['arrayOfUnionOf'], (value) => pulumi.decodeList(value, (value) => value)),
      unionOf: pulumi.decodeOptionalInput(map['unionOf'], (value) => value),
    );
  }
}
