import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum Tenancy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dedicated("dedicated"),
  default_("default"),
  host("host");

  static Tenancy fromValue(String value) => switch (value) {
    "dedicated" => .dedicated,
    "default" => .default_,
    "host" => .host,
    _ => throw ArgumentError('Unknown Tenancy value: $value'),
  };
}
