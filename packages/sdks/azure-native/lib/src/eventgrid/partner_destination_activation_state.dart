import 'package:pulumi/pulumi.dart' as pulumi;

/// Activation state of the partner destination.
enum PartnerDestinationActivationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNeverActivated("NeverActivated"),
  valueActivated("Activated");

  static PartnerDestinationActivationState fromValue(String value) =>
      switch (value) {
        "NeverActivated" => .valueNeverActivated,
        "Activated" => .valueActivated,
        _ => throw ArgumentError(
          'Unknown PartnerDestinationActivationState value: $value',
        ),
      };
}
