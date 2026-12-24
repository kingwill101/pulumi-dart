// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edifact_decimal_indicator.dart';
import 'segment_terminator_suffix.dart';

/// The Edifact delimiter override settings.
class const EdifactDelimiterOverride({
  /// The component separator.
  required final pulumi.Input<int> componentSeparator,

  /// The data element separator.
  required final pulumi.Input<int> dataElementSeparator,

  /// The decimal point indicator.
  required final pulumi.Input<EdifactDecimalIndicator> decimalPointIndicator,

  /// The message association assigned code.
  final pulumi.Input<String?>? messageAssociationAssignedCode,

  /// The message id.
  final pulumi.Input<String?>? messageId,

  /// The message release.
  final pulumi.Input<String?>? messageRelease,

  /// The message version.
  final pulumi.Input<String?>? messageVersion,

  /// The release indicator.
  required final pulumi.Input<int> releaseIndicator,

  /// The repetition separator.
  required final pulumi.Input<int> repetitionSeparator,

  /// The segment terminator.
  required final pulumi.Input<int> segmentTerminator,

  /// The segment terminator suffix.
  required final pulumi.Input<SegmentTerminatorSuffix> segmentTerminatorSuffix,

  /// The target namespace on which this delimiter settings has to be applied.
  final pulumi.Input<String?>? targetNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentSeparator': componentSeparator,
      'dataElementSeparator': dataElementSeparator,
      'decimalPointIndicator':
          pulumi.Input.mapInputValue<EdifactDecimalIndicator, String>(
            decimalPointIndicator,
            (value) => value.wireValue,
          ),
      'messageAssociationAssignedCode': ?messageAssociationAssignedCode,
      'messageId': ?messageId,
      'messageRelease': ?messageRelease,
      'messageVersion': ?messageVersion,
      'releaseIndicator': releaseIndicator,
      'repetitionSeparator': repetitionSeparator,
      'segmentTerminator': segmentTerminator,
      'segmentTerminatorSuffix':
          pulumi.Input.mapInputValue<SegmentTerminatorSuffix, String>(
            segmentTerminatorSuffix,
            (value) => value.wireValue,
          ),
      'targetNamespace': ?targetNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentSeparator: pulumi.decodeInput(
        map['componentSeparator'],
        pulumi.decodeInt,
      ),
      dataElementSeparator: pulumi.decodeInput(
        map['dataElementSeparator'],
        pulumi.decodeInt,
      ),
      decimalPointIndicator: pulumi.decodeEnumInput(
        map['decimalPointIndicator'],
        EdifactDecimalIndicator.fromValue,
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
      releaseIndicator: pulumi.decodeInput(
        map['releaseIndicator'],
        pulumi.decodeInt,
      ),
      repetitionSeparator: pulumi.decodeInput(
        map['repetitionSeparator'],
        pulumi.decodeInt,
      ),
      segmentTerminator: pulumi.decodeInput(
        map['segmentTerminator'],
        pulumi.decodeInt,
      ),
      segmentTerminatorSuffix: pulumi.decodeEnumInput(
        map['segmentTerminatorSuffix'],
        SegmentTerminatorSuffix.fromValue,
      ),
      targetNamespace: pulumi.decodeOptionalInput(
        map['targetNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
