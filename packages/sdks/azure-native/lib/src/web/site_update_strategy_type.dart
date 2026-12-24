import 'package:pulumi/pulumi.dart' as pulumi;

/// Function app site update strategy type. Available options: Recreate, RollingUpdate
enum SiteUpdateStrategyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  recreate("Recreate"),
  rollingUpdate("RollingUpdate");

  static SiteUpdateStrategyType fromValue(String value) => switch (value) {
    "Recreate" => .recreate,
    "RollingUpdate" => .rollingUpdate,
    _ => throw ArgumentError('Unknown SiteUpdateStrategyType value: $value'),
  };
}
