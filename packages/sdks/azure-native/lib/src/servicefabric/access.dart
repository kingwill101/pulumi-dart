import 'package:pulumi/pulumi.dart' as pulumi;

/// The network traffic is allowed or denied.
enum Access(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("allow"),
  valueDeny("deny");

  static Access fromValue(String value) => switch (value) {
    "allow" => .valueAllow,
    "deny" => .valueDeny,
    _ => throw ArgumentError('Unknown Access value: $value'),
  };
}
