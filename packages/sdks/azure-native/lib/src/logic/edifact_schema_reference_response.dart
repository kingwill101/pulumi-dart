// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Edifact schema reference.
class const EdifactSchemaReferenceResponse({
  /// The association assigned code.
  final pulumi.Input<String?>? associationAssignedCode,

  /// The message id.
  required final pulumi.Input<String> messageId,

  /// The message release version.
  required final pulumi.Input<String> messageRelease,

  /// The message version.
  required final pulumi.Input<String> messageVersion,

  /// The schema name.
  required final pulumi.Input<String> schemaName,

  /// The sender application id.
  final pulumi.Input<String?>? senderApplicationId,

  /// The sender application qualifier.
  final pulumi.Input<String?>? senderApplicationQualifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationAssignedCode': ?associationAssignedCode,
      'messageId': messageId,
      'messageRelease': messageRelease,
      'messageVersion': messageVersion,
      'schemaName': schemaName,
      'senderApplicationId': ?senderApplicationId,
      'senderApplicationQualifier': ?senderApplicationQualifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationAssignedCode: pulumi.decodeOptionalInput(
        map['associationAssignedCode'],
        pulumi.decodeString,
      ),
      messageId: pulumi.decodeInput(map['messageId'], pulumi.decodeString),
      messageRelease: pulumi.decodeInput(
        map['messageRelease'],
        pulumi.decodeString,
      ),
      messageVersion: pulumi.decodeInput(
        map['messageVersion'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
      senderApplicationId: pulumi.decodeOptionalInput(
        map['senderApplicationId'],
        pulumi.decodeString,
      ),
      senderApplicationQualifier: pulumi.decodeOptionalInput(
        map['senderApplicationQualifier'],
        pulumi.decodeString,
      ),
    );
  }
}
