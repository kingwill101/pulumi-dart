// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Edifact envelope override settings.
class const EdifactEnvelopeOverrideResponse({
  /// The application password.
  final pulumi.Input<String?>? applicationPassword,

  /// The association assigned code.
  final pulumi.Input<String?>? associationAssignedCode,

  /// The controlling agency code.
  final pulumi.Input<String?>? controllingAgencyCode,

  /// The functional group id.
  final pulumi.Input<String?>? functionalGroupId,

  /// The group header message release.
  final pulumi.Input<String?>? groupHeaderMessageRelease,

  /// The group header message version.
  final pulumi.Input<String?>? groupHeaderMessageVersion,

  /// The message association assigned code.
  final pulumi.Input<String?>? messageAssociationAssignedCode,

  /// The message id on which this envelope settings has to be applied.
  final pulumi.Input<String?>? messageId,

  /// The message release version on which this envelope settings has to be applied.
  final pulumi.Input<String?>? messageRelease,

  /// The message version on which this envelope settings has to be applied.
  final pulumi.Input<String?>? messageVersion,

  /// The receiver application id.
  final pulumi.Input<String?>? receiverApplicationId,

  /// The receiver application qualifier.
  final pulumi.Input<String?>? receiverApplicationQualifier,

  /// The sender application id.
  final pulumi.Input<String?>? senderApplicationId,

  /// The sender application qualifier.
  final pulumi.Input<String?>? senderApplicationQualifier,

  /// The target namespace on which this envelope settings has to be applied.
  final pulumi.Input<String?>? targetNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationPassword': ?applicationPassword,
      'associationAssignedCode': ?associationAssignedCode,
      'controllingAgencyCode': ?controllingAgencyCode,
      'functionalGroupId': ?functionalGroupId,
      'groupHeaderMessageRelease': ?groupHeaderMessageRelease,
      'groupHeaderMessageVersion': ?groupHeaderMessageVersion,
      'messageAssociationAssignedCode': ?messageAssociationAssignedCode,
      'messageId': ?messageId,
      'messageRelease': ?messageRelease,
      'messageVersion': ?messageVersion,
      'receiverApplicationId': ?receiverApplicationId,
      'receiverApplicationQualifier': ?receiverApplicationQualifier,
      'senderApplicationId': ?senderApplicationId,
      'senderApplicationQualifier': ?senderApplicationQualifier,
      'targetNamespace': ?targetNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationPassword: pulumi.decodeOptionalInput(
        map['applicationPassword'],
        pulumi.decodeString,
      ),
      associationAssignedCode: pulumi.decodeOptionalInput(
        map['associationAssignedCode'],
        pulumi.decodeString,
      ),
      controllingAgencyCode: pulumi.decodeOptionalInput(
        map['controllingAgencyCode'],
        pulumi.decodeString,
      ),
      functionalGroupId: pulumi.decodeOptionalInput(
        map['functionalGroupId'],
        pulumi.decodeString,
      ),
      groupHeaderMessageRelease: pulumi.decodeOptionalInput(
        map['groupHeaderMessageRelease'],
        pulumi.decodeString,
      ),
      groupHeaderMessageVersion: pulumi.decodeOptionalInput(
        map['groupHeaderMessageVersion'],
        pulumi.decodeString,
      ),
      messageAssociationAssignedCode: pulumi.decodeOptionalInput(
        map['messageAssociationAssignedCode'],
        pulumi.decodeString,
      ),
      messageId: pulumi.decodeOptionalInput(
        map['messageId'],
        pulumi.decodeString,
      ),
      messageRelease: pulumi.decodeOptionalInput(
        map['messageRelease'],
        pulumi.decodeString,
      ),
      messageVersion: pulumi.decodeOptionalInput(
        map['messageVersion'],
        pulumi.decodeString,
      ),
      receiverApplicationId: pulumi.decodeOptionalInput(
        map['receiverApplicationId'],
        pulumi.decodeString,
      ),
      receiverApplicationQualifier: pulumi.decodeOptionalInput(
        map['receiverApplicationQualifier'],
        pulumi.decodeString,
      ),
      senderApplicationId: pulumi.decodeOptionalInput(
        map['senderApplicationId'],
        pulumi.decodeString,
      ),
      senderApplicationQualifier: pulumi.decodeOptionalInput(
        map['senderApplicationQualifier'],
        pulumi.decodeString,
      ),
      targetNamespace: pulumi.decodeOptionalInput(
        map['targetNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
