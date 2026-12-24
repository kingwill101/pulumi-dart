import 'package:pulumi/pulumi.dart' as pulumi;

/// Profile specifies the set of SSL features that can be used by the load balancer when negotiating SSL with clients. This can be one of COMPATIBLE, MODERN, RESTRICTED, or CUSTOM. If using CUSTOM, the set of SSL features to enable must be specified in the customFeatures field.
enum SslPolicyProfileComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  compatible("COMPATIBLE"),
  custom("CUSTOM"),
  modern("MODERN"),
  restricted("RESTRICTED");

  static SslPolicyProfileComputeV1 fromValue(String value) => switch (value) {
    "COMPATIBLE" => .compatible,
    "CUSTOM" => .custom,
    "MODERN" => .modern,
    "RESTRICTED" => .restricted,
    _ => throw ArgumentError('Unknown SslPolicyProfileComputeV1 value: $value'),
  };
}
