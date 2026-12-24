import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the expiration behavior of a free instance. The default of ExpireBehavior is `REMOVE_AFTER_GRACE_PERIOD`. This can be modified during or after creation, and before expiration.
enum FreeInstanceMetadataExpireBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  expireBehaviorUnspecified("EXPIRE_BEHAVIOR_UNSPECIFIED"),
  freeToProvisioned("FREE_TO_PROVISIONED"),
  removeAfterGracePeriod("REMOVE_AFTER_GRACE_PERIOD");

  static FreeInstanceMetadataExpireBehavior fromValue(String value) =>
      switch (value) {
        "EXPIRE_BEHAVIOR_UNSPECIFIED" => .expireBehaviorUnspecified,
        "FREE_TO_PROVISIONED" => .freeToProvisioned,
        "REMOVE_AFTER_GRACE_PERIOD" => .removeAfterGracePeriod,
        _ => throw ArgumentError(
          'Unknown FreeInstanceMetadataExpireBehavior value: $value',
        ),
      };
}
