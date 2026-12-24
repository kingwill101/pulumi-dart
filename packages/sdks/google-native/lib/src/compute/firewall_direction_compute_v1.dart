import 'package:pulumi/pulumi.dart' as pulumi;

/// Direction of traffic to which this firewall applies, either `INGRESS` or `EGRESS`. The default is `INGRESS`. For `EGRESS` traffic, you cannot specify the sourceTags fields.
enum FirewallDirectionComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  egress("EGRESS"),
  ingress("INGRESS");

  static FirewallDirectionComputeV1 fromValue(String value) => switch (value) {
    "EGRESS" => .egress,
    "INGRESS" => .ingress,
    _ => throw ArgumentError(
      'Unknown FirewallDirectionComputeV1 value: $value',
    ),
  };
}
