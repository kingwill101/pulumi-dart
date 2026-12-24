// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The X12 envelope override settings.
class const X12EnvelopeOverrideResponse({
  /// The date format.
  required final pulumi.Input<String> dateFormat,

  /// The functional identifier code.
  final pulumi.Input<String?>? functionalIdentifierCode,

  /// The header version.
  required final pulumi.Input<String> headerVersion,

  /// The message id on which this envelope settings has to be applied.
  required final pulumi.Input<String> messageId,

  /// The protocol version on which this envelope settings has to be applied.
  required final pulumi.Input<String> protocolVersion,

  /// The receiver application id.
  required final pulumi.Input<String> receiverApplicationId,

  /// The responsible agency code.
  required final pulumi.Input<String> responsibleAgencyCode,

  /// The sender application id.
  required final pulumi.Input<String> senderApplicationId,

  /// The target namespace on which this envelope settings has to be applied.
  required final pulumi.Input<String> targetNamespace,

  /// The time format.
  required final pulumi.Input<String> timeFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dateFormat': dateFormat,
      'functionalIdentifierCode': ?functionalIdentifierCode,
      'headerVersion': headerVersion,
      'messageId': messageId,
      'protocolVersion': protocolVersion,
      'receiverApplicationId': receiverApplicationId,
      'responsibleAgencyCode': responsibleAgencyCode,
      'senderApplicationId': senderApplicationId,
      'targetNamespace': targetNamespace,
      'timeFormat': timeFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dateFormat: pulumi.decodeInput(map['dateFormat'], pulumi.decodeString),
      functionalIdentifierCode: pulumi.decodeOptionalInput(
        map['functionalIdentifierCode'],
        pulumi.decodeString,
      ),
      headerVersion: pulumi.decodeInput(
        map['headerVersion'],
        pulumi.decodeString,
      ),
      messageId: pulumi.decodeInput(map['messageId'], pulumi.decodeString),
      protocolVersion: pulumi.decodeInput(
        map['protocolVersion'],
        pulumi.decodeString,
      ),
      receiverApplicationId: pulumi.decodeInput(
        map['receiverApplicationId'],
        pulumi.decodeString,
      ),
      responsibleAgencyCode: pulumi.decodeInput(
        map['responsibleAgencyCode'],
        pulumi.decodeString,
      ),
      senderApplicationId: pulumi.decodeInput(
        map['senderApplicationId'],
        pulumi.decodeString,
      ),
      targetNamespace: pulumi.decodeInput(
        map['targetNamespace'],
        pulumi.decodeString,
      ),
      timeFormat: pulumi.decodeInput(map['timeFormat'], pulumi.decodeString),
    );
  }
}
