// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_subset_example_args_doc}
/// The set of arguments for SubsetExample.
/// {@endtemplate}
/// {@macro pulumi_index_subset_example_args_doc}
class const SubsetExampleArgs({
  final pulumi.Input<dynamic>? unionOf,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'unionOf': ?unionOf,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      unionOf: pulumi.decodeOptionalInput(map['unionOf'], (value) => value),
    );
  }
}
