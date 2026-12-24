// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_input.dart';
import 'function_output.dart';

/// The properties that are associated with an aggregate function.
class const AggregateFunctionProperties({
  /// The physical binding of the function. For example, in the Azure Machine Learning web service’s case, this describes the endpoint.
  final pulumi.Input<dynamic>? binding,
  final pulumi.Input<List<FunctionInput>?>? inputs,

  /// Describes the output of a function.
  final pulumi.Input<FunctionOutput?>? output,

  /// Indicates the type of function.
  /// Expected value is 'Aggregate'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binding': ?binding,
      'inputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionInput>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) =>
                pulumi.Input.encodeList<FunctionInput, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binding: pulumi.decodeOptionalInput(map['binding'], (value) => value),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) => pulumi.decodeObjectList(value, FunctionInput.fromMap),
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        FunctionOutput.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
