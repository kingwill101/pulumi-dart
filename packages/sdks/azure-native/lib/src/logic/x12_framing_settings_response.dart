// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The X12 agreement framing settings.
class const X12FramingSettingsResponse({
  /// The X12 character set.
  required final pulumi.Input<String> characterSet,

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
  required final pulumi.Input<String> segmentTerminatorSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'characterSet': characterSet,
      'componentSeparator': componentSeparator,
      'dataElementSeparator': dataElementSeparator,
      'replaceCharacter': replaceCharacter,
      'replaceSeparatorsInPayload': replaceSeparatorsInPayload,
      'segmentTerminator': segmentTerminator,
      'segmentTerminatorSuffix': segmentTerminatorSuffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      characterSet: pulumi.decodeInput(
        map['characterSet'],
        pulumi.decodeString,
      ),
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
      segmentTerminatorSuffix: pulumi.decodeInput(
        map['segmentTerminatorSuffix'],
        pulumi.decodeString,
      ),
    );
  }
}
