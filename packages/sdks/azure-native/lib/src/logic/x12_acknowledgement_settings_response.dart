// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The X12 agreement acknowledgement settings.
class const X12AcknowledgementSettingsResponse({
  /// The acknowledgement control number lower bound.
  required final pulumi.Input<int> acknowledgementControlNumberLowerBound,

  /// The acknowledgement control number prefix.
  final pulumi.Input<String?>? acknowledgementControlNumberPrefix,

  /// The acknowledgement control number suffix.
  final pulumi.Input<String?>? acknowledgementControlNumberSuffix,

  /// The acknowledgement control number upper bound.
  required final pulumi.Input<int> acknowledgementControlNumberUpperBound,

  /// The value indicating whether to batch functional acknowledgements.
  required final pulumi.Input<bool> batchFunctionalAcknowledgements,

  /// The value indicating whether to batch implementation acknowledgements.
  required final pulumi.Input<bool> batchImplementationAcknowledgements,

  /// The value indicating whether to batch the technical acknowledgements.
  required final pulumi.Input<bool> batchTechnicalAcknowledgements,

  /// The functional acknowledgement version.
  final pulumi.Input<String?>? functionalAcknowledgementVersion,

  /// The implementation acknowledgement version.
  final pulumi.Input<String?>? implementationAcknowledgementVersion,

  /// The value indicating whether functional acknowledgement is needed.
  required final pulumi.Input<bool> needFunctionalAcknowledgement,

  /// The value indicating whether implementation acknowledgement is needed.
  required final pulumi.Input<bool> needImplementationAcknowledgement,

  /// The value indicating whether a loop is needed for valid messages.
  required final pulumi.Input<bool> needLoopForValidMessages,

  /// The value indicating whether technical acknowledgement is needed.
  required final pulumi.Input<bool> needTechnicalAcknowledgement,

  /// The value indicating whether to rollover acknowledgement control number.
  required final pulumi.Input<bool> rolloverAcknowledgementControlNumber,

  /// The value indicating whether to send synchronous acknowledgement.
  required final pulumi.Input<bool> sendSynchronousAcknowledgement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acknowledgementControlNumberLowerBound':
          acknowledgementControlNumberLowerBound,
      'acknowledgementControlNumberPrefix': ?acknowledgementControlNumberPrefix,
      'acknowledgementControlNumberSuffix': ?acknowledgementControlNumberSuffix,
      'acknowledgementControlNumberUpperBound':
          acknowledgementControlNumberUpperBound,
      'batchFunctionalAcknowledgements': batchFunctionalAcknowledgements,
      'batchImplementationAcknowledgements':
          batchImplementationAcknowledgements,
      'batchTechnicalAcknowledgements': batchTechnicalAcknowledgements,
      'functionalAcknowledgementVersion': ?functionalAcknowledgementVersion,
      'implementationAcknowledgementVersion':
          ?implementationAcknowledgementVersion,
      'needFunctionalAcknowledgement': needFunctionalAcknowledgement,
      'needImplementationAcknowledgement': needImplementationAcknowledgement,
      'needLoopForValidMessages': needLoopForValidMessages,
      'needTechnicalAcknowledgement': needTechnicalAcknowledgement,
      'rolloverAcknowledgementControlNumber':
          rolloverAcknowledgementControlNumber,
      'sendSynchronousAcknowledgement': sendSynchronousAcknowledgement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acknowledgementControlNumberLowerBound: pulumi.decodeInput(
        map['acknowledgementControlNumberLowerBound'],
        pulumi.decodeInt,
      ),
      acknowledgementControlNumberPrefix: pulumi.decodeOptionalInput(
        map['acknowledgementControlNumberPrefix'],
        pulumi.decodeString,
      ),
      acknowledgementControlNumberSuffix: pulumi.decodeOptionalInput(
        map['acknowledgementControlNumberSuffix'],
        pulumi.decodeString,
      ),
      acknowledgementControlNumberUpperBound: pulumi.decodeInput(
        map['acknowledgementControlNumberUpperBound'],
        pulumi.decodeInt,
      ),
      batchFunctionalAcknowledgements: pulumi.decodeInput(
        map['batchFunctionalAcknowledgements'],
        pulumi.decodeBool,
      ),
      batchImplementationAcknowledgements: pulumi.decodeInput(
        map['batchImplementationAcknowledgements'],
        pulumi.decodeBool,
      ),
      batchTechnicalAcknowledgements: pulumi.decodeInput(
        map['batchTechnicalAcknowledgements'],
        pulumi.decodeBool,
      ),
      functionalAcknowledgementVersion: pulumi.decodeOptionalInput(
        map['functionalAcknowledgementVersion'],
        pulumi.decodeString,
      ),
      implementationAcknowledgementVersion: pulumi.decodeOptionalInput(
        map['implementationAcknowledgementVersion'],
        pulumi.decodeString,
      ),
      needFunctionalAcknowledgement: pulumi.decodeInput(
        map['needFunctionalAcknowledgement'],
        pulumi.decodeBool,
      ),
      needImplementationAcknowledgement: pulumi.decodeInput(
        map['needImplementationAcknowledgement'],
        pulumi.decodeBool,
      ),
      needLoopForValidMessages: pulumi.decodeInput(
        map['needLoopForValidMessages'],
        pulumi.decodeBool,
      ),
      needTechnicalAcknowledgement: pulumi.decodeInput(
        map['needTechnicalAcknowledgement'],
        pulumi.decodeBool,
      ),
      rolloverAcknowledgementControlNumber: pulumi.decodeInput(
        map['rolloverAcknowledgementControlNumber'],
        pulumi.decodeBool,
      ),
      sendSynchronousAcknowledgement: pulumi.decodeInput(
        map['sendSynchronousAcknowledgement'],
        pulumi.decodeBool,
      ),
    );
  }
}
