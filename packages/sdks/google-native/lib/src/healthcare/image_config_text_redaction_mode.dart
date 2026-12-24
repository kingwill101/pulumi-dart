import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines how to redact text from image.
enum ImageConfigTextRedactionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  textRedactionModeUnspecified("TEXT_REDACTION_MODE_UNSPECIFIED"),
  redactAllText("REDACT_ALL_TEXT"),
  redactSensitiveText("REDACT_SENSITIVE_TEXT"),
  redactNoText("REDACT_NO_TEXT");

  static ImageConfigTextRedactionMode fromValue(String value) =>
      switch (value) {
        "TEXT_REDACTION_MODE_UNSPECIFIED" => .textRedactionModeUnspecified,
        "REDACT_ALL_TEXT" => .redactAllText,
        "REDACT_SENSITIVE_TEXT" => .redactSensitiveText,
        "REDACT_NO_TEXT" => .redactNoText,
        _ => throw ArgumentError(
          'Unknown ImageConfigTextRedactionMode value: $value',
        ),
      };
}
