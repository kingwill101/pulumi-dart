import 'package:pulumi/pulumi.dart' as pulumi;

/// The zone's visibility: public zones are exposed to the Internet, while private zones are visible only to Virtual Private Cloud resources.
enum ManagedZoneVisibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  public("public"),
  private("private");

  static ManagedZoneVisibility fromValue(String value) => switch (value) {
    "public" => .public,
    "private" => .private,
    _ => throw ArgumentError('Unknown ManagedZoneVisibility value: $value'),
  };
}
