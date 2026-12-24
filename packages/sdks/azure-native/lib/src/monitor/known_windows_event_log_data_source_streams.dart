import 'package:pulumi/pulumi.dart' as pulumi;

enum KnownWindowsEventLogDataSourceStreams(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftWindowsEvent("Microsoft-WindowsEvent"),
  valueMicrosoftEvent("Microsoft-Event");

  static KnownWindowsEventLogDataSourceStreams fromValue(String value) =>
      switch (value) {
        "Microsoft-WindowsEvent" => .valueMicrosoftWindowsEvent,
        "Microsoft-Event" => .valueMicrosoftEvent,
        _ => throw ArgumentError(
          'Unknown KnownWindowsEventLogDataSourceStreams value: $value',
        ),
      };
}
