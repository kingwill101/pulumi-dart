import 'package:pulumi/pulumi.dart' as pulumi;

/// The state.
enum SubscriptionFeatureRegistrationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueNotRegistered("NotRegistered"),
  valuePending("Pending"),
  valueRegistering("Registering"),
  valueRegistered("Registered"),
  valueUnregistering("Unregistering"),
  valueUnregistered("Unregistered");

  static SubscriptionFeatureRegistrationState fromValue(String value) =>
      switch (value) {
        "NotSpecified" => .valueNotSpecified,
        "NotRegistered" => .valueNotRegistered,
        "Pending" => .valuePending,
        "Registering" => .valueRegistering,
        "Registered" => .valueRegistered,
        "Unregistering" => .valueUnregistering,
        "Unregistered" => .valueUnregistered,
        _ => throw ArgumentError(
          'Unknown SubscriptionFeatureRegistrationState value: $value',
        ),
      };
}
