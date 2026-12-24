import 'package:pulumi/pulumi.dart' as pulumi;

/// The default network action to apply.
enum NetworkAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueDeny("Deny");

  static NetworkAction fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    "Deny" => .valueDeny,
    _ => throw ArgumentError('Unknown NetworkAction value: $value'),
  };
}
