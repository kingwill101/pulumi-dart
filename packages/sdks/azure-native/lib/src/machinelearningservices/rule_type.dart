import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of a managed network Outbound Rule of a machine learning workspace.
enum RuleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fQDN("FQDN"),
  privateEndpoint("PrivateEndpoint"),
  serviceTag("ServiceTag");

  static RuleType fromValue(String value) => switch (value) {
    "FQDN" => .fQDN,
    "PrivateEndpoint" => .privateEndpoint,
    "ServiceTag" => .serviceTag,
    _ => throw ArgumentError('Unknown RuleType value: $value'),
  };
}
