// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestorePlanRestoreConfigTransformationRuleFieldAction({
  /// A string containing a JSON Pointer value that references the
  /// location in the target document to move the value from.
  final pulumi.Input<String?>? fromPath,

  /// Specifies the operation to perform.
  /// Possible values are: `REMOVE`, `MOVE`, `COPY`, `ADD`, `TEST`, `REPLACE`.
  required final pulumi.Input<String> op,

  /// A string containing a JSON-Pointer value that references a
  /// location within the target document where the operation is performed.
  final pulumi.Input<String?>? path,

  /// A string that specifies the desired value in string format
  /// to use for transformation.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fromPath': ?fromPath,
      'op': op,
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
      op: pulumi.decodeInput(map['op'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
