import 'package:pulumi/pulumi.dart' as pulumi;

/// Activation state of the partner topic.
enum PartnerTopicActivationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNeverActivated("NeverActivated"),
  valueActivated("Activated"),
  valueDeactivated("Deactivated");

  static PartnerTopicActivationState fromValue(String value) => switch (value) {
    "NeverActivated" => .valueNeverActivated,
    "Activated" => .valueActivated,
    "Deactivated" => .valueDeactivated,
    _ => throw ArgumentError(
      'Unknown PartnerTopicActivationState value: $value',
    ),
  };
}
