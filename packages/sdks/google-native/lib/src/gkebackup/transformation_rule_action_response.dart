// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// TransformationRuleAction defines a TransformationRule action based on the JSON Patch RFC (https://www.rfc-editor.org/rfc/rfc6902)
class const TransformationRuleActionResponse({
  /// Optional. A string containing a JSON Pointer value that references the location in the target document to move the value from.
  required final pulumi.Input<String> fromPath,

  /// op specifies the operation to perform.
  required final pulumi.Input<String> op,

  /// Optional. A string containing a JSON-Pointer value that references a location within the target document where the operation is performed.
  required final pulumi.Input<String> path,

  /// Optional. A string that specifies the desired value in string format to use for transformation.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fromPath': fromPath,
      'op': op,
      'path': path,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fromPath: pulumi.decodeInput(map['fromPath'], pulumi.decodeString),
      op: pulumi.decodeInput(map['op'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
