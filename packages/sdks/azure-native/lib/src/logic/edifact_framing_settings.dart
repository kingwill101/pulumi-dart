// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edifact_decimal_indicator.dart';
import 'segment_terminator_suffix.dart';

/// The Edifact agreement framing settings.
class const EdifactFramingSettings({
  /// The character encoding.
  final pulumi.Input<String?>? characterEncoding,

  /// The EDIFACT frame setting characterSet.
  required final pulumi.Input<dynamic> characterSet,

  /// The component separator.
  required final pulumi.Input<int> componentSeparator,

  /// The data element separator.
  required final pulumi.Input<int> dataElementSeparator,

  /// The EDIFACT frame setting decimal indicator.
  required final pulumi.Input<EdifactDecimalIndicator> decimalPointIndicator,

  /// The protocol version.
  required final pulumi.Input<int> protocolVersion,

  /// The release indicator.
  required final pulumi.Input<int> releaseIndicator,

  /// The repetition separator.
  required final pulumi.Input<int> repetitionSeparator,

  /// The segment terminator.
  required final pulumi.Input<int> segmentTerminator,

  /// The EDIFACT frame setting segment terminator suffix.
  required final pulumi.Input<SegmentTerminatorSuffix> segmentTerminatorSuffix,

  /// The service code list directory version.
  final pulumi.Input<String?>? serviceCodeListDirectoryVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'characterEncoding': ?characterEncoding,
      'characterSet': characterSet,
      'componentSeparator': componentSeparator,
      'dataElementSeparator': dataElementSeparator,
      'decimalPointIndicator':
          pulumi.Input.mapInputValue<EdifactDecimalIndicator, String>(
            decimalPointIndicator,
            (value) => value.wireValue,
          ),
      'protocolVersion': protocolVersion,
      'releaseIndicator': releaseIndicator,
      'repetitionSeparator': repetitionSeparator,
      'segmentTerminator': segmentTerminator,
      'segmentTerminatorSuffix':
          pulumi.Input.mapInputValue<SegmentTerminatorSuffix, String>(
            segmentTerminatorSuffix,
            (value) => value.wireValue,
          ),
      'serviceCodeListDirectoryVersion': ?serviceCodeListDirectoryVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      characterEncoding: pulumi.decodeOptionalInput(
        map['characterEncoding'],
        pulumi.decodeString,
      ),
      characterSet: pulumi.decodeInput(map['characterSet'], (value) => value),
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
      protocolVersion: pulumi.decodeInput(
        map['protocolVersion'],
        pulumi.decodeInt,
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
      serviceCodeListDirectoryVersion: pulumi.decodeOptionalInput(
        map['serviceCodeListDirectoryVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
