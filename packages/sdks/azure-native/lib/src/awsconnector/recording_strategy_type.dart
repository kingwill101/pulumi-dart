import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum RecordingStrategyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aLLSUPPORTEDRESOURCETYPES("ALL_SUPPORTED_RESOURCE_TYPES"),
  eXCLUSIONBYRESOURCETYPES("EXCLUSION_BY_RESOURCE_TYPES"),
  iNCLUSIONBYRESOURCETYPES("INCLUSION_BY_RESOURCE_TYPES");

  static RecordingStrategyType fromValue(String value) => switch (value) {
    "ALL_SUPPORTED_RESOURCE_TYPES" => .aLLSUPPORTEDRESOURCETYPES,
    "EXCLUSION_BY_RESOURCE_TYPES" => .eXCLUSIONBYRESOURCETYPES,
    "INCLUSION_BY_RESOURCE_TYPES" => .iNCLUSIONBYRESOURCETYPES,
    _ => throw ArgumentError('Unknown RecordingStrategyType value: $value'),
  };
}
