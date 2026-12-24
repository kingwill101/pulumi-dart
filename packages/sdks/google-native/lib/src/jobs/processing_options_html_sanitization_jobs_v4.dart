import 'package:pulumi/pulumi.dart' as pulumi;

/// Option for job HTML content sanitization. Applied fields are: * description * applicationInfo.instruction * incentives * qualifications * responsibilities HTML tags in these fields may be stripped if sanitiazation isn't disabled. Defaults to HtmlSanitization.SIMPLE_FORMATTING_ONLY.
enum ProcessingOptionsHtmlSanitizationJobsV4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  htmlSanitizationUnspecified("HTML_SANITIZATION_UNSPECIFIED"),
  htmlSanitizationDisabled("HTML_SANITIZATION_DISABLED"),
  simpleFormattingOnly("SIMPLE_FORMATTING_ONLY");

  static ProcessingOptionsHtmlSanitizationJobsV4 fromValue(String value) =>
      switch (value) {
        "HTML_SANITIZATION_UNSPECIFIED" => .htmlSanitizationUnspecified,
        "HTML_SANITIZATION_DISABLED" => .htmlSanitizationDisabled,
        "SIMPLE_FORMATTING_ONLY" => .simpleFormattingOnly,
        _ => throw ArgumentError(
          'Unknown ProcessingOptionsHtmlSanitizationJobsV4 value: $value',
        ),
      };
}
