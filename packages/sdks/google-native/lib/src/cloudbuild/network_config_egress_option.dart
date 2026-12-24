import 'package:pulumi/pulumi.dart' as pulumi;

/// Option to configure network egress for the workers.
enum NetworkConfigEgressOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  egressOptionUnspecified("EGRESS_OPTION_UNSPECIFIED"),
  noPublicEgress("NO_PUBLIC_EGRESS"),
  publicEgress("PUBLIC_EGRESS");

  static NetworkConfigEgressOption fromValue(String value) => switch (value) {
    "EGRESS_OPTION_UNSPECIFIED" => .egressOptionUnspecified,
    "NO_PUBLIC_EGRESS" => .noPublicEgress,
    "PUBLIC_EGRESS" => .publicEgress,
    _ => throw ArgumentError('Unknown NetworkConfigEgressOption value: $value'),
  };
}
