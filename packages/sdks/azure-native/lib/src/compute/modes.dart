import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the execution mode. In Audit mode, the system acts as if it is enforcing the access control policy, including emitting access denial entries in the logs but it does not actually deny any requests to host endpoints. In Enforce mode, the system will enforce the access control and it is the recommended mode of operation.
enum Modes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  audit("Audit"),
  enforce("Enforce"),
  disabled("Disabled");

  static Modes fromValue(String value) => switch (value) {
    "Audit" => .audit,
    "Enforce" => .enforce,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown Modes value: $value'),
  };
}
