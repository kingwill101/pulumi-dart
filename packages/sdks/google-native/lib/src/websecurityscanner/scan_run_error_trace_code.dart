import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the error reason code.
enum ScanRunErrorTraceCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  codeUnspecified("CODE_UNSPECIFIED"),
  internalError("INTERNAL_ERROR"),
  scanConfigIssue("SCAN_CONFIG_ISSUE"),
  authenticationConfigIssue("AUTHENTICATION_CONFIG_ISSUE"),
  timedOutWhileScanning("TIMED_OUT_WHILE_SCANNING"),
  tooManyRedirects("TOO_MANY_REDIRECTS"),
  tooManyHttpErrors("TOO_MANY_HTTP_ERRORS"),
  startingUrlsCrawlHttpErrors("STARTING_URLS_CRAWL_HTTP_ERRORS");

  static ScanRunErrorTraceCode fromValue(String value) => switch (value) {
    "CODE_UNSPECIFIED" => .codeUnspecified,
    "INTERNAL_ERROR" => .internalError,
    "SCAN_CONFIG_ISSUE" => .scanConfigIssue,
    "AUTHENTICATION_CONFIG_ISSUE" => .authenticationConfigIssue,
    "TIMED_OUT_WHILE_SCANNING" => .timedOutWhileScanning,
    "TOO_MANY_REDIRECTS" => .tooManyRedirects,
    "TOO_MANY_HTTP_ERRORS" => .tooManyHttpErrors,
    "STARTING_URLS_CRAWL_HTTP_ERRORS" => .startingUrlsCrawlHttpErrors,
    _ => throw ArgumentError('Unknown ScanRunErrorTraceCode value: $value'),
  };
}
