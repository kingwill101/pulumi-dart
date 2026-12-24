import 'package:pulumi/pulumi.dart' as pulumi;

/// The activation state of the license.
enum ActivationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActivated("Activated"),
  valueDeactivated("Deactivated");

  static ActivationState fromValue(String value) => switch (value) {
    "Activated" => .valueActivated,
    "Deactivated" => .valueDeactivated,
    _ => throw ArgumentError('Unknown ActivationState value: $value'),
  };
}
