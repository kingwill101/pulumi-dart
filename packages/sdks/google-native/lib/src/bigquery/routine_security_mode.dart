import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The security mode of the routine, if defined. If not defined, the security mode is automatically determined from the routine's configuration.
enum RoutineSecurityMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  securityModeUnspecified("SECURITY_MODE_UNSPECIFIED"),
  definer("DEFINER"),
  invoker("INVOKER");

  static RoutineSecurityMode fromValue(String value) => switch (value) {
    "SECURITY_MODE_UNSPECIFIED" => .securityModeUnspecified,
    "DEFINER" => .definer,
    "INVOKER" => .invoker,
    _ => throw ArgumentError('Unknown RoutineSecurityMode value: $value'),
  };
}
