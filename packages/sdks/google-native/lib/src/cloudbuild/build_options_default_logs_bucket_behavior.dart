import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Option to specify how default logs buckets are setup.
enum BuildOptionsDefaultLogsBucketBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  defaultLogsBucketBehaviorUnspecified(
    "DEFAULT_LOGS_BUCKET_BEHAVIOR_UNSPECIFIED",
  ),
  regionalUserOwnedBucket("REGIONAL_USER_OWNED_BUCKET");

  static BuildOptionsDefaultLogsBucketBehavior fromValue(String value) =>
      switch (value) {
        "DEFAULT_LOGS_BUCKET_BEHAVIOR_UNSPECIFIED" =>
          .defaultLogsBucketBehaviorUnspecified,
        "REGIONAL_USER_OWNED_BUCKET" => .regionalUserOwnedBucket,
        _ => throw ArgumentError(
          'Unknown BuildOptionsDefaultLogsBucketBehavior value: $value',
        ),
      };
}
