import 'package:pulumi/pulumi.dart' as pulumi;

/// The zone's visibility: public zones are exposed to the Internet, while private zones are visible only to Virtual Private Cloud resources.
enum ManagedZoneVisibilityDnsV1beta2(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  public("public"),
  private("private");

  static ManagedZoneVisibilityDnsV1beta2 fromValue(String value) =>
      switch (value) {
        "public" => .public,
        "private" => .private,
        _ => throw ArgumentError(
          'Unknown ManagedZoneVisibilityDnsV1beta2 value: $value',
        ),
      };
}
