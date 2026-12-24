import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the default action of allow or deny when no other rules match.
enum DefaultAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueDeny("Deny");

  static DefaultAction fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    "Deny" => .valueDeny,
    _ => throw ArgumentError('Unknown DefaultAction value: $value'),
  };
}
