import 'package:pulumi/pulumi.dart' as pulumi;

/// The way resources to remediate are discovered. Defaults to ExistingNonCompliant if not specified.
enum ResourceDiscoveryMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  existingNonCompliant("ExistingNonCompliant"),
  reEvaluateCompliance("ReEvaluateCompliance");

  static ResourceDiscoveryMode fromValue(String value) => switch (value) {
    "ExistingNonCompliant" => .existingNonCompliant,
    "ReEvaluateCompliance" => .reEvaluateCompliance,
    _ => throw ArgumentError('Unknown ResourceDiscoveryMode value: $value'),
  };
}
