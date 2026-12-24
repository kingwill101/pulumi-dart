// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'segment_terminator_suffix.dart';

/// The X12 agreement framing settings.
class const X12FramingSettings({
  /// The X12 character set.
  required final pulumi.Input<dynamic> characterSet,

  /// The component separator.
  required final pulumi.Input<int> componentSeparator,

  /// The data element separator.
  required final pulumi.Input<int> dataElementSeparator,

  /// The replacement character.
  required final pulumi.Input<int> replaceCharacter,

  /// The value indicating whether to replace separators in payload.
  required final pulumi.Input<bool> replaceSeparatorsInPayload,

  /// The segment terminator.
  required final pulumi.Input<int> segmentTerminator,

  /// The segment terminator suffix.
  required final pulumi.Input<SegmentTerminatorSuffix> segmentTerminatorSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'characterSet': characterSet,
      'componentSeparator': componentSeparator,
      'dataElementSeparator': dataElementSeparator,
      'replaceCharacter': replaceCharacter,
      'replaceSeparatorsInPayload': replaceSeparatorsInPayload,
      'segmentTerminator': segmentTerminator,
      'segmentTerminatorSuffix':
          pulumi.Input.mapInputValue<SegmentTerminatorSuffix, String>(
            segmentTerminatorSuffix,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      characterSet: pulumi.decodeInput(map['characterSet'], (value) => value),
      componentSeparator: pulumi.decodeInput(
        map['componentSeparator'],
        pulumi.decodeInt,
      ),
      dataElementSeparator: pulumi.decodeInput(
        map['dataElementSeparator'],
        pulumi.decodeInt,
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
    );
  }
}
