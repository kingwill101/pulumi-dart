import 'package:pulumi/pulumi.dart' as pulumi;

/// The preflight notifications.
enum TemplateDeploymentPreflightNotifications(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  unregisteredSubscriptions("UnregisteredSubscriptions");

  static TemplateDeploymentPreflightNotifications fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "UnregisteredSubscriptions" => .unregisteredSubscriptions,
        _ => throw ArgumentError(
          'Unknown TemplateDeploymentPreflightNotifications value: $value',
        ),
      };
}
