import 'package:pulumi/pulumi.dart' as pulumi;

/// Direction of traffic to which this firewall applies, either `INGRESS` or `EGRESS`. The default is `INGRESS`. For `EGRESS` traffic, you cannot specify the sourceTags fields.
enum FirewallDirectionComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  egress("EGRESS"),
  ingress("INGRESS");

  static FirewallDirectionComputeBeta fromValue(String value) =>
      switch (value) {
        "EGRESS" => .egress,
        "INGRESS" => .ingress,
        _ => throw ArgumentError(
          'Unknown FirewallDirectionComputeBeta value: $value',
        ),
      };
}
