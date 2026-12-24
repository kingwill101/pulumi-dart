import 'package:pulumi/pulumi.dart' as pulumi;

/// Destination server for DNS queries to be forwarded from localDNS.
enum LocalDNSForwardDestination(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueClusterCoreDNS("ClusterCoreDNS"),
  valueVnetDNS("VnetDNS");

  static LocalDNSForwardDestination fromValue(String value) => switch (value) {
    "ClusterCoreDNS" => .valueClusterCoreDNS,
    "VnetDNS" => .valueVnetDNS,
    _ => throw ArgumentError(
      'Unknown LocalDNSForwardDestination value: $value',
    ),
  };
}
