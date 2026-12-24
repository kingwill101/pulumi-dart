import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the warning code.
enum ScanRunWarningTraceCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  codeUnspecified("CODE_UNSPECIFIED"),
  insufficientCrawlResults("INSUFFICIENT_CRAWL_RESULTS"),
  tooManyCrawlResults("TOO_MANY_CRAWL_RESULTS"),
  tooManyFuzzTasks("TOO_MANY_FUZZ_TASKS"),
  blockedByIap("BLOCKED_BY_IAP"),
  noStartingUrlFoundForManagedScan("NO_STARTING_URL_FOUND_FOR_MANAGED_SCAN");

  static ScanRunWarningTraceCode fromValue(String value) => switch (value) {
    "CODE_UNSPECIFIED" => .codeUnspecified,
    "INSUFFICIENT_CRAWL_RESULTS" => .insufficientCrawlResults,
    "TOO_MANY_CRAWL_RESULTS" => .tooManyCrawlResults,
    "TOO_MANY_FUZZ_TASKS" => .tooManyFuzzTasks,
    "BLOCKED_BY_IAP" => .blockedByIap,
    "NO_STARTING_URL_FOUND_FOR_MANAGED_SCAN" =>
      .noStartingUrlFoundForManagedScan,
    _ => throw ArgumentError('Unknown ScanRunWarningTraceCode value: $value'),
  };
}
