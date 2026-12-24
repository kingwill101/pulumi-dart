import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Option for job HTML content sanitization. Applied fields are: * description * applicationInfo.instruction * incentives * qualifications * responsibilities HTML tags in these fields may be stripped if sanitiazation is not disabled. Defaults to HtmlSanitization.SIMPLE_FORMATTING_ONLY.
enum ProcessingOptionsHtmlSanitization(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  htmlSanitizationUnspecified("HTML_SANITIZATION_UNSPECIFIED"),
  htmlSanitizationDisabled("HTML_SANITIZATION_DISABLED"),
  simpleFormattingOnly("SIMPLE_FORMATTING_ONLY");

  static ProcessingOptionsHtmlSanitization fromValue(String value) =>
      switch (value) {
        "HTML_SANITIZATION_UNSPECIFIED" => .htmlSanitizationUnspecified,
        "HTML_SANITIZATION_DISABLED" => .htmlSanitizationDisabled,
        "SIMPLE_FORMATTING_ONLY" => .simpleFormattingOnly,
        _ => throw ArgumentError(
          'Unknown ProcessingOptionsHtmlSanitization value: $value',
        ),
      };
}
