import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether a VM will get shutdown when it has idled for a period of time.
enum ShutdownOnIdleMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueUserAbsence("UserAbsence"),
  valueLowUsage("LowUsage");

  static ShutdownOnIdleMode fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "UserAbsence" => .valueUserAbsence,
    "LowUsage" => .valueLowUsage,
    _ => throw ArgumentError('Unknown ShutdownOnIdleMode value: $value'),
  };
}
