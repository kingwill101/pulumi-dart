// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The X12 schema reference.
class const X12SchemaReferenceResponse({
  /// The message id.
  required final pulumi.Input<String> messageId,

  /// The schema name.
  required final pulumi.Input<String> schemaName,

  /// The schema version.
  required final pulumi.Input<String> schemaVersion,

  /// The sender application id.
  final pulumi.Input<String?>? senderApplicationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messageId': messageId,
      'schemaName': schemaName,
      'schemaVersion': schemaVersion,
      'senderApplicationId': ?senderApplicationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageId: pulumi.decodeInput(map['messageId'], pulumi.decodeString),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
      schemaVersion: pulumi.decodeInput(
        map['schemaVersion'],
        pulumi.decodeString,
      ),
      senderApplicationId: pulumi.decodeOptionalInput(
        map['senderApplicationId'],
        pulumi.decodeString,
      ),
    );
  }
}
