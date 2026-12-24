import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies when to stop hosts during ramp down period.
enum StopHostsWhen(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueZeroSessions("ZeroSessions"),
  valueZeroActiveSessions("ZeroActiveSessions");

  static StopHostsWhen fromValue(String value) => switch (value) {
    "ZeroSessions" => .valueZeroSessions,
    "ZeroActiveSessions" => .valueZeroActiveSessions,
    _ => throw ArgumentError('Unknown StopHostsWhen value: $value'),
  };
}
