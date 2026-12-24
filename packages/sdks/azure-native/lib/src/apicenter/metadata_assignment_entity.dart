import 'package:pulumi/pulumi.dart' as pulumi;

/// The entities this metadata schema component gets applied to.
enum MetadataAssignmentEntity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  api("api"),
  environment("environment"),
  deployment("deployment");

  static MetadataAssignmentEntity fromValue(String value) => switch (value) {
    "api" => .api,
    "environment" => .environment,
    "deployment" => .deployment,
    _ => throw ArgumentError('Unknown MetadataAssignmentEntity value: $value'),
  };
}
