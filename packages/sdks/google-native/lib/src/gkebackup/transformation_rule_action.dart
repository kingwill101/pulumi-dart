// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transformation_rule_action_op.dart';

/// TransformationRuleAction defines a TransformationRule action based on the JSON Patch RFC (https://www.rfc-editor.org/rfc/rfc6902)
class const TransformationRuleAction({
  /// Optional. A string containing a JSON Pointer value that references the location in the target document to move the value from.
  final pulumi.Input<String?>? fromPath,

  /// op specifies the operation to perform.
  required final pulumi.Input<TransformationRuleActionOp> op,

  /// Optional. A string containing a JSON-Pointer value that references a location within the target document where the operation is performed.
  final pulumi.Input<String?>? path,

  /// Optional. A string that specifies the desired value in string format to use for transformation.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fromPath': ?fromPath,
      'op': pulumi.Input.mapInputValue<TransformationRuleActionOp, String>(
        op,
        (value) => value.wireValue,
      ),
      'path': ?path,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fromPath: pulumi.decodeOptionalInput(
        map['fromPath'],
        pulumi.decodeString,
      ),
      op: pulumi.decodeEnumInput(
        map['op'],
        TransformationRuleActionOp.fromValue,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
