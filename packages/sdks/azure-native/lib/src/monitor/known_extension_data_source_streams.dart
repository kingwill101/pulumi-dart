import 'package:pulumi/pulumi.dart' as pulumi;

enum KnownExtensionDataSourceStreams(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftEvent("Microsoft-Event"),
  valueMicrosoftInsightsMetrics("Microsoft-InsightsMetrics"),
  valueMicrosoftPerf("Microsoft-Perf"),
  valueMicrosoftSyslog("Microsoft-Syslog"),
  valueMicrosoftWindowsEvent("Microsoft-WindowsEvent");

  static KnownExtensionDataSourceStreams fromValue(String value) =>
      switch (value) {
        "Microsoft-Event" => .valueMicrosoftEvent,
        "Microsoft-InsightsMetrics" => .valueMicrosoftInsightsMetrics,
        "Microsoft-Perf" => .valueMicrosoftPerf,
        "Microsoft-Syslog" => .valueMicrosoftSyslog,
        "Microsoft-WindowsEvent" => .valueMicrosoftWindowsEvent,
        _ => throw ArgumentError(
          'Unknown KnownExtensionDataSourceStreams value: $value',
        ),
      };
}
