import 'package:pulumi/pulumi.dart' as pulumi;

/// Job Type to support polymorphic resource.
enum HciJobType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  configureCVM("ConfigureCVM"),
  configureSdnIntegration("ConfigureSdnIntegration");

  static HciJobType fromValue(String value) => switch (value) {
    "ConfigureCVM" => .configureCVM,
    "ConfigureSdnIntegration" => .configureSdnIntegration,
    _ => throw ArgumentError('Unknown HciJobType value: $value'),
  };
}
