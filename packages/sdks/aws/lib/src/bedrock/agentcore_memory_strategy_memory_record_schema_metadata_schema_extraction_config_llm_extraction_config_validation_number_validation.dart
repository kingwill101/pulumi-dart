// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidationNumberValidation({
  /// Maximum allowed value.
  final pulumi.Input<double?>? maxValue,

  /// Minimum allowed value.
  final pulumi.Input<double?>? minValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxValue': ?maxValue, 'minValue': ?minValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxValue: pulumi.decodeOptionalInput(
        map['maxValue'],
        pulumi.decodeNumber,
      ),
      minValue: pulumi.decodeOptionalInput(
        map['minValue'],
        pulumi.decodeNumber,
      ),
    );
  }
}
