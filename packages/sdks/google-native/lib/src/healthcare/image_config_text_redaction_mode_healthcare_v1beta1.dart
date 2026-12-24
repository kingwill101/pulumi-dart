import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines how to redact text from image.
enum ImageConfigTextRedactionModeHealthcareV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  textRedactionModeUnspecified("TEXT_REDACTION_MODE_UNSPECIFIED"),
  redactAllText("REDACT_ALL_TEXT"),
  redactSensitiveText("REDACT_SENSITIVE_TEXT"),
  redactNoText("REDACT_NO_TEXT"),
  redactSensitiveTextCleanDescriptors(
    "REDACT_SENSITIVE_TEXT_CLEAN_DESCRIPTORS",
  );

  static ImageConfigTextRedactionModeHealthcareV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "TEXT_REDACTION_MODE_UNSPECIFIED" => .textRedactionModeUnspecified,
    "REDACT_ALL_TEXT" => .redactAllText,
    "REDACT_SENSITIVE_TEXT" => .redactSensitiveText,
    "REDACT_NO_TEXT" => .redactNoText,
    "REDACT_SENSITIVE_TEXT_CLEAN_DESCRIPTORS" =>
      .redactSensitiveTextCleanDescriptors,
    _ => throw ArgumentError(
      'Unknown ImageConfigTextRedactionModeHealthcareV1beta1 value: $value',
    ),
  };
}
