// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dataflow BuiltIn Transformation dataset properties
class const DataflowBuiltInTransformationDatasetResponse({
  /// A user provided optional description of the dataset.
  final pulumi.Input<String?>? description,

  /// Condition to enrich data from Broker State Store. Example: $1 &lt; 0 || $1 &gt; $2 (Assuming inputs section $1 and $2 are provided)
  final pulumi.Input<String?>? expression,

  /// List of fields for enriching from the Broker State Store.
  required final pulumi.Input<List<String>> inputs,

  /// The key of the dataset.
  required final pulumi.Input<String> key,

  /// The reference to the schema that describes the dataset. Allowed: JSON Schema/draft-7.
  final pulumi.Input<String?>? schemaRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'expression': ?expression,
      'inputs': inputs,
      'key': key,
      'schemaRef': ?schemaRef,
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
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      schemaRef: pulumi.decodeOptionalInput(
        map['schemaRef'],
        pulumi.decodeString,
      ),
    );
  }
}
