import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether this NAT is used for public or private IP translation. If unspecified, it defaults to PUBLIC.
enum RouterNatTypeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  private("PRIVATE"),
  public("PUBLIC");

  static RouterNatTypeComputeV1 fromValue(String value) => switch (value) {
    "PRIVATE" => .private,
    "PUBLIC" => .public,
    _ => throw ArgumentError('Unknown RouterNatTypeComputeV1 value: $value'),
  };
}
