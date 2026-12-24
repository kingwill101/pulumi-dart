import 'package:pulumi/pulumi.dart' as pulumi;

/// Deployment model version upgrade option.
enum DeploymentModelVersionUpgradeOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOnceNewDefaultVersionAvailable("OnceNewDefaultVersionAvailable"),
  valueOnceCurrentVersionExpired("OnceCurrentVersionExpired"),
  valueNoAutoUpgrade("NoAutoUpgrade");

  static DeploymentModelVersionUpgradeOption fromValue(String value) =>
      switch (value) {
        "OnceNewDefaultVersionAvailable" =>
          .valueOnceNewDefaultVersionAvailable,
        "OnceCurrentVersionExpired" => .valueOnceCurrentVersionExpired,
        "NoAutoUpgrade" => .valueNoAutoUpgrade,
        _ => throw ArgumentError(
          'Unknown DeploymentModelVersionUpgradeOption value: $value',
        ),
      };
}
