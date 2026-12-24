import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode of authentication in SqlServer.
enum Mode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMixed("Mixed"),
  valueWindows("Windows"),
  valueUndefined("Undefined");

  static Mode fromValue(String value) => switch (value) {
    "Mixed" => .valueMixed,
    "Windows" => .valueWindows,
    "Undefined" => .valueUndefined,
    _ => throw ArgumentError('Unknown Mode value: $value'),
  };
}
