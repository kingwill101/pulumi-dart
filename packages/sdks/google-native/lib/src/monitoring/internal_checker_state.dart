import 'package:pulumi/pulumi.dart' as pulumi;

/// The current operational state of the internal checker.
enum InternalCheckerState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  creating("CREATING"),
  running("RUNNING");

  static InternalCheckerState fromValue(String value) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "CREATING" => .creating,
    "RUNNING" => .running,
    _ => throw ArgumentError('Unknown InternalCheckerState value: $value'),
  };
}
