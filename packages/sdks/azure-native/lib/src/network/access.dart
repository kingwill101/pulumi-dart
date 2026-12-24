import 'package:pulumi/pulumi.dart' as pulumi;

/// The access type of the rule.
enum Access(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueDeny("Deny");

  static Access fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    "Deny" => .valueDeny,
    _ => throw ArgumentError('Unknown Access value: $value'),
  };
}
