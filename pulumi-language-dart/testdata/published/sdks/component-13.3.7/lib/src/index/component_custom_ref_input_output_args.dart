// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'custom.dart';

/// {@template pulumi_index_component_custom_ref_input_output_args_doc}
/// The set of arguments for ComponentCustomRefInputOutput.
/// {@endtemplate}
/// {@macro pulumi_index_component_custom_ref_input_output_args_doc}
class const ComponentCustomRefInputOutputArgs({
  required final pulumi.Input<Custom> inputRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputRef': inputRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputRef: pulumi.decodeInput(map['inputRef'], (value) => value as Custom),
    );
  }
}
