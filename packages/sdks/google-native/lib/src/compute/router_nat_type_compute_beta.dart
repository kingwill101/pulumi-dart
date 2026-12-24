import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether this NAT is used for public or private IP translation. If unspecified, it defaults to PUBLIC.
enum RouterNatTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  private("PRIVATE"),
  public("PUBLIC");

  static RouterNatTypeComputeBeta fromValue(String value) => switch (value) {
    "PRIVATE" => .private,
    "PUBLIC" => .public,
    _ => throw ArgumentError('Unknown RouterNatTypeComputeBeta value: $value'),
  };
}
