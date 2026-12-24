import 'package:pulumi/pulumi.dart' as pulumi;

/// Default Action for Network Rule Set
enum DefaultAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDeny("Deny"),
  valueAllow("Allow");

  static DefaultAction fromValue(String value) => switch (value) {
    "Deny" => .valueDeny,
    "Allow" => .valueAllow,
    _ => throw ArgumentError('Unknown DefaultAction value: $value'),
  };
}
