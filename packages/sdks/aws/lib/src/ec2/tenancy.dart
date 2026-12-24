import 'package:pulumi/pulumi.dart' as pulumi;

enum Tenancy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("default"),
  dedicated("dedicated");

  static Tenancy fromValue(String value) => switch (value) {
    "default" => .default_,
    "dedicated" => .dedicated,
    _ => throw ArgumentError('Unknown Tenancy value: $value'),
  };
}
