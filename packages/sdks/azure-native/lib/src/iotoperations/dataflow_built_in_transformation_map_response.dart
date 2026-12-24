// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dataflow BuiltIn Transformation map properties
class const DataflowBuiltInTransformationMapResponse({
  /// A user provided optional description of the mapping function.
  final pulumi.Input<String?>? description,

  /// Modify the inputs field(s) to the final output field. Example: $1 * 2.2 (Assuming inputs section $1 is provided)
  final pulumi.Input<String?>? expression,

  /// List of fields for mapping in JSON path expression.
  required final pulumi.Input<List<String>> inputs,

  /// Where and how the input fields to be organized in the output record.
  required final pulumi.Input<String> output,

  /// Type of transformation.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'expression': ?expression,
      'inputs': inputs,
      'output': output,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      inputs: pulumi.decodeInput(
        map['inputs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      output: pulumi.decodeInput(map['output'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
