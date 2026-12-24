import 'package:pulumi/pulumi.dart' as pulumi;

/// Forwarding path for this TargetNameServer. If unset or set to DEFAULT, Cloud DNS makes forwarding decisions based on address ranges; that is, RFC1918 addresses go to the VPC network, non-RFC1918 addresses go to the internet. When set to PRIVATE, Cloud DNS always sends queries through the VPC network for this target.
enum PolicyAlternativeNameServerConfigTargetNameServerForwardingPathDnsV1beta2(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  default_("default"),
  private("private");

  static PolicyAlternativeNameServerConfigTargetNameServerForwardingPathDnsV1beta2
  fromValue(String value) => switch (value) {
    "default" => .default_,
    "private" => .private,
    _ => throw ArgumentError(
      'Unknown PolicyAlternativeNameServerConfigTargetNameServerForwardingPathDnsV1beta2 value: $value',
    ),
  };
}
