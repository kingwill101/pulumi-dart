// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuardrailContentPolicyConfigFiltersConfig({
  /// Action to take when harmful content is detected. Valid values: `BLOCK`, `NONE`.
  final pulumi.Input<String?>? inputAction,

  /// Whether to enable guardrail evaluation on input.
  final pulumi.Input<bool?>? inputEnabled,

  /// List of selected input modalities. Valid values: `IMAGE`, `TEXT`.
  final pulumi.Input<List<String>?>? inputModalities,

  /// Strength for filters. Valid values: `NONE`, `LOW`, `MEDIUM`, `HIGH`.
  required final pulumi.Input<String> inputStrength,

  /// Action to take when harmful content is detected. Valid values: `BLOCK`, `NONE`.
  final pulumi.Input<String?>? outputAction,

  /// Whether to enable guardrail evaluation on output.
  final pulumi.Input<bool?>? outputEnabled,

  /// List of selected output modalities. Valid values: `IMAGE`, `TEXT`.
  final pulumi.Input<List<String>?>? outputModalities,

  /// Strength for filters. Valid values: `NONE`, `LOW`, `MEDIUM`, `HIGH`.
  required final pulumi.Input<String> outputStrength,

  /// Type of contextual grounding filter.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputAction': ?inputAction,
      'inputEnabled': ?inputEnabled,
      'inputModalities': ?inputModalities,
      'inputStrength': inputStrength,
      'outputAction': ?outputAction,
      'outputEnabled': ?outputEnabled,
      'outputModalities': ?outputModalities,
      'outputStrength': outputStrength,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputAction: pulumi.decodeOptionalInput(
        map['inputAction'],
        pulumi.decodeString,
      ),
      inputEnabled: pulumi.decodeOptionalInput(
        map['inputEnabled'],
        pulumi.decodeBool,
      ),
      inputModalities: pulumi.decodeOptionalInput(
        map['inputModalities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inputStrength: pulumi.decodeInput(
        map['inputStrength'],
        pulumi.decodeString,
      ),
      outputAction: pulumi.decodeOptionalInput(
        map['outputAction'],
        pulumi.decodeString,
      ),
      outputEnabled: pulumi.decodeOptionalInput(
        map['outputEnabled'],
        pulumi.decodeBool,
      ),
      outputModalities: pulumi.decodeOptionalInput(
        map['outputModalities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outputStrength: pulumi.decodeInput(
        map['outputStrength'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
