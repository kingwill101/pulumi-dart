// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The X12 agreement envelope settings.
class const X12EnvelopeSettingsResponse({
  /// The controls standards id.
  required final pulumi.Input<int> controlStandardsId,

  /// The control version number.
  required final pulumi.Input<String> controlVersionNumber,

  /// The value indicating whether to enable default group headers.
  required final pulumi.Input<bool> enableDefaultGroupHeaders,

  /// The functional group id.
  final pulumi.Input<String?>? functionalGroupId,

  /// The group control number lower bound.
  required final pulumi.Input<int> groupControlNumberLowerBound,

  /// The group control number upper bound.
  required final pulumi.Input<int> groupControlNumberUpperBound,

  /// The group header agency code.
  required final pulumi.Input<String> groupHeaderAgencyCode,

  /// The group header date format.
  required final pulumi.Input<String> groupHeaderDateFormat,

  /// The group header time format.
  required final pulumi.Input<String> groupHeaderTimeFormat,

  /// The group header version.
  required final pulumi.Input<String> groupHeaderVersion,

  /// The interchange  control number lower bound.
  required final pulumi.Input<int> interchangeControlNumberLowerBound,

  /// The interchange  control number upper bound.
  required final pulumi.Input<int> interchangeControlNumberUpperBound,

  /// The value indicating whether to overwrite existing transaction set control number.
  required final pulumi.Input<bool>
  overwriteExistingTransactionSetControlNumber,

  /// The receiver application id.
  required final pulumi.Input<String> receiverApplicationId,

  /// The value indicating whether to rollover group control number.
  required final pulumi.Input<bool> rolloverGroupControlNumber,

  /// The value indicating whether to rollover interchange control number.
  required final pulumi.Input<bool> rolloverInterchangeControlNumber,

  /// The value indicating whether to rollover transaction set control number.
  required final pulumi.Input<bool> rolloverTransactionSetControlNumber,

  /// The sender application id.
  required final pulumi.Input<String> senderApplicationId,

  /// The transaction set control number lower bound.
  required final pulumi.Input<int> transactionSetControlNumberLowerBound,

  /// The transaction set control number prefix.
  final pulumi.Input<String?>? transactionSetControlNumberPrefix,

  /// The transaction set control number suffix.
  final pulumi.Input<String?>? transactionSetControlNumberSuffix,

  /// The transaction set control number upper bound.
  required final pulumi.Input<int> transactionSetControlNumberUpperBound,

  /// The usage indicator.
  required final pulumi.Input<String> usageIndicator,

  /// The value indicating whether to use control standards id as repetition character.
  required final pulumi.Input<bool> useControlStandardsIdAsRepetitionCharacter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlStandardsId': controlStandardsId,
      'controlVersionNumber': controlVersionNumber,
      'enableDefaultGroupHeaders': enableDefaultGroupHeaders,
      'functionalGroupId': ?functionalGroupId,
      'groupControlNumberLowerBound': groupControlNumberLowerBound,
      'groupControlNumberUpperBound': groupControlNumberUpperBound,
      'groupHeaderAgencyCode': groupHeaderAgencyCode,
      'groupHeaderDateFormat': groupHeaderDateFormat,
      'groupHeaderTimeFormat': groupHeaderTimeFormat,
      'groupHeaderVersion': groupHeaderVersion,
      'interchangeControlNumberLowerBound': interchangeControlNumberLowerBound,
      'interchangeControlNumberUpperBound': interchangeControlNumberUpperBound,
      'overwriteExistingTransactionSetControlNumber':
          overwriteExistingTransactionSetControlNumber,
      'receiverApplicationId': receiverApplicationId,
      'rolloverGroupControlNumber': rolloverGroupControlNumber,
      'rolloverInterchangeControlNumber': rolloverInterchangeControlNumber,
      'rolloverTransactionSetControlNumber':
          rolloverTransactionSetControlNumber,
      'senderApplicationId': senderApplicationId,
      'transactionSetControlNumberLowerBound':
          transactionSetControlNumberLowerBound,
      'transactionSetControlNumberPrefix': ?transactionSetControlNumberPrefix,
      'transactionSetControlNumberSuffix': ?transactionSetControlNumberSuffix,
      'transactionSetControlNumberUpperBound':
          transactionSetControlNumberUpperBound,
      'usageIndicator': usageIndicator,
      'useControlStandardsIdAsRepetitionCharacter':
          useControlStandardsIdAsRepetitionCharacter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlStandardsId: pulumi.decodeInput(
        map['controlStandardsId'],
        pulumi.decodeInt,
      ),
      controlVersionNumber: pulumi.decodeInput(
        map['controlVersionNumber'],
        pulumi.decodeString,
      ),
      enableDefaultGroupHeaders: pulumi.decodeInput(
        map['enableDefaultGroupHeaders'],
        pulumi.decodeBool,
      ),
      functionalGroupId: pulumi.decodeOptionalInput(
        map['functionalGroupId'],
        pulumi.decodeString,
      ),
      groupControlNumberLowerBound: pulumi.decodeInput(
        map['groupControlNumberLowerBound'],
        pulumi.decodeInt,
      ),
      groupControlNumberUpperBound: pulumi.decodeInput(
        map['groupControlNumberUpperBound'],
        pulumi.decodeInt,
      ),
      groupHeaderAgencyCode: pulumi.decodeInput(
        map['groupHeaderAgencyCode'],
        pulumi.decodeString,
      ),
      groupHeaderDateFormat: pulumi.decodeInput(
        map['groupHeaderDateFormat'],
        pulumi.decodeString,
      ),
      groupHeaderTimeFormat: pulumi.decodeInput(
        map['groupHeaderTimeFormat'],
        pulumi.decodeString,
      ),
      groupHeaderVersion: pulumi.decodeInput(
        map['groupHeaderVersion'],
        pulumi.decodeString,
      ),
      interchangeControlNumberLowerBound: pulumi.decodeInput(
        map['interchangeControlNumberLowerBound'],
        pulumi.decodeInt,
      ),
      interchangeControlNumberUpperBound: pulumi.decodeInput(
        map['interchangeControlNumberUpperBound'],
        pulumi.decodeInt,
      ),
      overwriteExistingTransactionSetControlNumber: pulumi.decodeInput(
        map['overwriteExistingTransactionSetControlNumber'],
        pulumi.decodeBool,
      ),
      receiverApplicationId: pulumi.decodeInput(
        map['receiverApplicationId'],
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
      senderApplicationId: pulumi.decodeInput(
        map['senderApplicationId'],
        pulumi.decodeString,
      ),
      transactionSetControlNumberLowerBound: pulumi.decodeInput(
        map['transactionSetControlNumberLowerBound'],
        pulumi.decodeInt,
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
        pulumi.decodeInt,
      ),
      usageIndicator: pulumi.decodeInput(
        map['usageIndicator'],
        pulumi.decodeString,
      ),
      useControlStandardsIdAsRepetitionCharacter: pulumi.decodeInput(
        map['useControlStandardsIdAsRepetitionCharacter'],
        pulumi.decodeBool,
      ),
    );
  }
}
