// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'segment_terminator_suffix.dart';

/// The X12 delimiter override settings.
class const X12DelimiterOverrides({
  /// The component separator.
  required final pulumi.Input<int> componentSeparator,

  /// The data element separator.
  required final pulumi.Input<int> dataElementSeparator,

  /// The message id.
  final pulumi.Input<String?>? messageId,

  /// The protocol version.
  final pulumi.Input<String?>? protocolVersion,

  /// The replacement character.
  required final pulumi.Input<int> replaceCharacter,

  /// The value indicating whether to replace separators in payload.
  required final pulumi.Input<bool> replaceSeparatorsInPayload,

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
      'messageId': ?messageId,
      'protocolVersion': ?protocolVersion,
      'replaceCharacter': replaceCharacter,
      'replaceSeparatorsInPayload': replaceSeparatorsInPayload,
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
      messageId: pulumi.decodeOptionalInput(
        map['messageId'],
        pulumi.decodeString,
      ),
      protocolVersion: pulumi.decodeOptionalInput(
        map['protocolVersion'],
        pulumi.decodeString,
      ),
      replaceCharacter: pulumi.decodeInput(
        map['replaceCharacter'],
        pulumi.decodeInt,
      ),
      replaceSeparatorsInPayload: pulumi.decodeInput(
        map['replaceSeparatorsInPayload'],
        pulumi.decodeBool,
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
