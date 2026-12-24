// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolConnectorToolActionEntityOperation({
  /// (Output)
  /// ID of the entity.
  final pulumi.Input<String?>? entityId,

  /// (Output)
  /// Operation to perform on the entity.
  /// Possible values:
  /// OPERATION_TYPE_UNSPECIFIED
  /// LIST
  /// GET
  /// CREATE
  /// UPDATE
  /// DELETE
  final pulumi.Input<String?>? operation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'entityId': ?entityId, 'operation': ?operation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityId: pulumi.decodeOptionalInput(
        map['entityId'],
        pulumi.decodeString,
      ),
      operation: pulumi.decodeOptionalInput(
        map['operation'],
        pulumi.decodeString,
      ),
    );
  }
}
