// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Edifact agreement envelope settings.
class const EdifactEnvelopeSettingsResponse({
  /// The application reference id.
  final pulumi.Input<String?>? applicationReferenceId,

  /// The value indicating whether to apply delimiter string advice.
  required final pulumi.Input<bool> applyDelimiterStringAdvice,

  /// The communication agreement id.
  final pulumi.Input<String?>? communicationAgreementId,

  /// The value indicating whether to create grouping segments.
  required final pulumi.Input<bool> createGroupingSegments,

  /// The value indicating whether to enable default group headers.
  required final pulumi.Input<bool> enableDefaultGroupHeaders,

  /// The functional group id.
  final pulumi.Input<String?>? functionalGroupId,

  /// The group application password.
  final pulumi.Input<String?>? groupApplicationPassword,

  /// The group application receiver id.
  final pulumi.Input<String?>? groupApplicationReceiverId,

  /// The group application receiver qualifier.
  final pulumi.Input<String?>? groupApplicationReceiverQualifier,

  /// The group application sender id.
  final pulumi.Input<String?>? groupApplicationSenderId,

  /// The group application sender qualifier.
  final pulumi.Input<String?>? groupApplicationSenderQualifier,

  /// The group association assigned code.
  final pulumi.Input<String?>? groupAssociationAssignedCode,

  /// The group control number lower bound.
  required final pulumi.Input<double> groupControlNumberLowerBound,

  /// The group control number prefix.
  final pulumi.Input<String?>? groupControlNumberPrefix,

  /// The group control number suffix.
  final pulumi.Input<String?>? groupControlNumberSuffix,

  /// The group control number upper bound.
  required final pulumi.Input<double> groupControlNumberUpperBound,

  /// The group controlling agency code.
  final pulumi.Input<String?>? groupControllingAgencyCode,

  /// The group message release.
  final pulumi.Input<String?>? groupMessageRelease,

  /// The group message version.
  final pulumi.Input<String?>? groupMessageVersion,

  /// The interchange control number lower bound.
  required final pulumi.Input<double> interchangeControlNumberLowerBound,

  /// The interchange control number prefix.
  final pulumi.Input<String?>? interchangeControlNumberPrefix,

  /// The interchange control number suffix.
  final pulumi.Input<String?>? interchangeControlNumberSuffix,

  /// The interchange control number upper bound.
  required final pulumi.Input<double> interchangeControlNumberUpperBound,

  /// The value indicating whether the message is a test interchange.
  required final pulumi.Input<bool> isTestInterchange,

  /// The value indicating whether to overwrite existing transaction set control number.
  required final pulumi.Input<bool>
  overwriteExistingTransactionSetControlNumber,

  /// The processing priority code.
  final pulumi.Input<String?>? processingPriorityCode,

  /// The receiver internal identification.
  final pulumi.Input<String?>? receiverInternalIdentification,

  /// The receiver internal sub identification.
  final pulumi.Input<String?>? receiverInternalSubIdentification,

  /// The receiver reverse routing address.
  final pulumi.Input<String?>? receiverReverseRoutingAddress,

  /// The recipient reference password qualifier.
  final pulumi.Input<String?>? recipientReferencePasswordQualifier,

  /// The recipient reference password value.
  final pulumi.Input<String?>? recipientReferencePasswordValue,

  /// The value indicating whether to rollover group control number.
  required final pulumi.Input<bool> rolloverGroupControlNumber,

  /// The value indicating whether to rollover interchange control number.
  required final pulumi.Input<bool> rolloverInterchangeControlNumber,

  /// The value indicating whether to rollover transaction set control number.
  required final pulumi.Input<bool> rolloverTransactionSetControlNumber,

  /// The sender internal identification.
  final pulumi.Input<String?>? senderInternalIdentification,

  /// The sender internal sub identification.
  final pulumi.Input<String?>? senderInternalSubIdentification,

  /// The sender reverse routing address.
  final pulumi.Input<String?>? senderReverseRoutingAddress,

  /// The transaction set control number lower bound.
  required final pulumi.Input<double> transactionSetControlNumberLowerBound,

  /// The transaction set control number prefix.
  final pulumi.Input<String?>? transactionSetControlNumberPrefix,

  /// The transaction set control number suffix.
  final pulumi.Input<String?>? transactionSetControlNumberSuffix,

  /// The transaction set control number upper bound.
  required final pulumi.Input<double> transactionSetControlNumberUpperBound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationReferenceId': ?applicationReferenceId,
      'applyDelimiterStringAdvice': applyDelimiterStringAdvice,
      'communicationAgreementId': ?communicationAgreementId,
      'createGroupingSegments': createGroupingSegments,
      'enableDefaultGroupHeaders': enableDefaultGroupHeaders,
      'functionalGroupId': ?functionalGroupId,
      'groupApplicationPassword': ?groupApplicationPassword,
      'groupApplicationReceiverId': ?groupApplicationReceiverId,
      'groupApplicationReceiverQualifier': ?groupApplicationReceiverQualifier,
      'groupApplicationSenderId': ?groupApplicationSenderId,
      'groupApplicationSenderQualifier': ?groupApplicationSenderQualifier,
      'groupAssociationAssignedCode': ?groupAssociationAssignedCode,
      'groupControlNumberLowerBound': groupControlNumberLowerBound,
      'groupControlNumberPrefix': ?groupControlNumberPrefix,
      'groupControlNumberSuffix': ?groupControlNumberSuffix,
      'groupControlNumberUpperBound': groupControlNumberUpperBound,
      'groupControllingAgencyCode': ?groupControllingAgencyCode,
      'groupMessageRelease': ?groupMessageRelease,
      'groupMessageVersion': ?groupMessageVersion,
      'interchangeControlNumberLowerBound': interchangeControlNumberLowerBound,
      'interchangeControlNumberPrefix': ?interchangeControlNumberPrefix,
      'interchangeControlNumberSuffix': ?interchangeControlNumberSuffix,
      'interchangeControlNumberUpperBound': interchangeControlNumberUpperBound,
      'isTestInterchange': isTestInterchange,
      'overwriteExistingTransactionSetControlNumber':
          overwriteExistingTransactionSetControlNumber,
      'processingPriorityCode': ?processingPriorityCode,
      'receiverInternalIdentification': ?receiverInternalIdentification,
      'receiverInternalSubIdentification': ?receiverInternalSubIdentification,
      'receiverReverseRoutingAddress': ?receiverReverseRoutingAddress,
      'recipientReferencePasswordQualifier':
          ?recipientReferencePasswordQualifier,
      'recipientReferencePasswordValue': ?recipientReferencePasswordValue,
      'rolloverGroupControlNumber': rolloverGroupControlNumber,
      'rolloverInterchangeControlNumber': rolloverInterchangeControlNumber,
      'rolloverTransactionSetControlNumber':
          rolloverTransactionSetControlNumber,
      'senderInternalIdentification': ?senderInternalIdentification,
      'senderInternalSubIdentification': ?senderInternalSubIdentification,
      'senderReverseRoutingAddress': ?senderReverseRoutingAddress,
      'transactionSetControlNumberLowerBound':
          transactionSetControlNumberLowerBound,
      'transactionSetControlNumberPrefix': ?transactionSetControlNumberPrefix,
      'transactionSetControlNumberSuffix': ?transactionSetControlNumberSuffix,
      'transactionSetControlNumberUpperBound':
          transactionSetControlNumberUpperBound,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationReferenceId: pulumi.decodeOptionalInput(
        map['applicationReferenceId'],
        pulumi.decodeString,
      ),
      applyDelimiterStringAdvice: pulumi.decodeInput(
        map['applyDelimiterStringAdvice'],
        pulumi.decodeBool,
      ),
      communicationAgreementId: pulumi.decodeOptionalInput(
        map['communicationAgreementId'],
        pulumi.decodeString,
      ),
      createGroupingSegments: pulumi.decodeInput(
        map['createGroupingSegments'],
        pulumi.decodeBool,
      ),
      enableDefaultGroupHeaders: pulumi.decodeInput(
        map['enableDefaultGroupHeaders'],
        pulumi.decodeBool,
      ),
      functionalGroupId: pulumi.decodeOptionalInput(
        map['functionalGroupId'],
        pulumi.decodeString,
      ),
      groupApplicationPassword: pulumi.decodeOptionalInput(
        map['groupApplicationPassword'],
        pulumi.decodeString,
      ),
      groupApplicationReceiverId: pulumi.decodeOptionalInput(
        map['groupApplicationReceiverId'],
        pulumi.decodeString,
      ),
      groupApplicationReceiverQualifier: pulumi.decodeOptionalInput(
        map['groupApplicationReceiverQualifier'],
        pulumi.decodeString,
      ),
      groupApplicationSenderId: pulumi.decodeOptionalInput(
        map['groupApplicationSenderId'],
        pulumi.decodeString,
      ),
      groupApplicationSenderQualifier: pulumi.decodeOptionalInput(
        map['groupApplicationSenderQualifier'],
        pulumi.decodeString,
      ),
      groupAssociationAssignedCode: pulumi.decodeOptionalInput(
        map['groupAssociationAssignedCode'],
        pulumi.decodeString,
      ),
      groupControlNumberLowerBound: pulumi.decodeInput(
        map['groupControlNumberLowerBound'],
        pulumi.decodeNumber,
      ),
      groupControlNumberPrefix: pulumi.decodeOptionalInput(
        map['groupControlNumberPrefix'],
        pulumi.decodeString,
      ),
      groupControlNumberSuffix: pulumi.decodeOptionalInput(
        map['groupControlNumberSuffix'],
        pulumi.decodeString,
      ),
      groupControlNumberUpperBound: pulumi.decodeInput(
        map['groupControlNumberUpperBound'],
        pulumi.decodeNumber,
      ),
      groupControllingAgencyCode: pulumi.decodeOptionalInput(
        map['groupControllingAgencyCode'],
        pulumi.decodeString,
      ),
      groupMessageRelease: pulumi.decodeOptionalInput(
        map['groupMessageRelease'],
        pulumi.decodeString,
      ),
      groupMessageVersion: pulumi.decodeOptionalInput(
        map['groupMessageVersion'],
        pulumi.decodeString,
      ),
      interchangeControlNumberLowerBound: pulumi.decodeInput(
        map['interchangeControlNumberLowerBound'],
        pulumi.decodeNumber,
      ),
      interchangeControlNumberPrefix: pulumi.decodeOptionalInput(
        map['interchangeControlNumberPrefix'],
        pulumi.decodeString,
      ),
      interchangeControlNumberSuffix: pulumi.decodeOptionalInput(
        map['interchangeControlNumberSuffix'],
        pulumi.decodeString,
      ),
      interchangeControlNumberUpperBound: pulumi.decodeInput(
        map['interchangeControlNumberUpperBound'],
        pulumi.decodeNumber,
      ),
      isTestInterchange: pulumi.decodeInput(
        map['isTestInterchange'],
        pulumi.decodeBool,
      ),
      overwriteExistingTransactionSetControlNumber: pulumi.decodeInput(
        map['overwriteExistingTransactionSetControlNumber'],
        pulumi.decodeBool,
      ),
      processingPriorityCode: pulumi.decodeOptionalInput(
        map['processingPriorityCode'],
        pulumi.decodeString,
      ),
      receiverInternalIdentification: pulumi.decodeOptionalInput(
        map['receiverInternalIdentification'],
        pulumi.decodeString,
      ),
      receiverInternalSubIdentification: pulumi.decodeOptionalInput(
        map['receiverInternalSubIdentification'],
        pulumi.decodeString,
      ),
      receiverReverseRoutingAddress: pulumi.decodeOptionalInput(
        map['receiverReverseRoutingAddress'],
        pulumi.decodeString,
      ),
      recipientReferencePasswordQualifier: pulumi.decodeOptionalInput(
        map['recipientReferencePasswordQualifier'],
        pulumi.decodeString,
      ),
      recipientReferencePasswordValue: pulumi.decodeOptionalInput(
        map['recipientReferencePasswordValue'],
        pulumi.decodeString,
      ),
      rolloverGroupControlNumber: pulumi.decodeInput(
        map['rolloverGroupControlNumber'],
        pulumi.decodeBool,
      ),
      rolloverInterchangeControlNumber: pulumi.decodeInput(
        map['rolloverInterchangeControlNumber'],
        pulumi.decodeBool,
      ),
      rolloverTransactionSetControlNumber: pulumi.decodeInput(
        map['rolloverTransactionSetControlNumber'],
        pulumi.decodeBool,
      ),
      senderInternalIdentification: pulumi.decodeOptionalInput(
        map['senderInternalIdentification'],
        pulumi.decodeString,
      ),
      senderInternalSubIdentification: pulumi.decodeOptionalInput(
        map['senderInternalSubIdentification'],
        pulumi.decodeString,
      ),
      senderReverseRoutingAddress: pulumi.decodeOptionalInput(
        map['senderReverseRoutingAddress'],
        pulumi.decodeString,
      ),
      transactionSetControlNumberLowerBound: pulumi.decodeInput(
        map['transactionSetControlNumberLowerBound'],
        pulumi.decodeNumber,
      ),
      transactionSetControlNumberPrefix: pulumi.decodeOptionalInput(
        map['transactionSetControlNumberPrefix'],
        pulumi.decodeString,
      ),
      transactionSetControlNumberSuffix: pulumi.decodeOptionalInput(
        map['transactionSetControlNumberSuffix'],
        pulumi.decodeString,
      ),
      transactionSetControlNumberUpperBound: pulumi.decodeInput(
        map['transactionSetControlNumberUpperBound'],
        pulumi.decodeNumber,
      ),
    );
  }
}
