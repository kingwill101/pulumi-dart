import 'package:pulumi/pulumi.dart' as pulumi;

enum KnownSyslogDataSourceStreams(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftSyslog("Microsoft-Syslog");

  static KnownSyslogDataSourceStreams fromValue(String value) =>
      switch (value) {
        "Microsoft-Syslog" => .valueMicrosoftSyslog,
        _ => throw ArgumentError(
          'Unknown KnownSyslogDataSourceStreams value: $value',
        ),
      };
}
