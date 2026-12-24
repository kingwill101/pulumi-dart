import 'package:pulumi/pulumi.dart' as pulumi;

/// Deprecated. The job is only visible to the owner. The visibility of the job. Defaults to Visibility.ACCOUNT_ONLY if not specified.
enum JobVisibilityJobsV4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  visibilityUnspecified("VISIBILITY_UNSPECIFIED"),
  accountOnly("ACCOUNT_ONLY"),
  sharedWithGoogle("SHARED_WITH_GOOGLE"),
  sharedWithPublic("SHARED_WITH_PUBLIC");

  static JobVisibilityJobsV4 fromValue(String value) => switch (value) {
    "VISIBILITY_UNSPECIFIED" => .visibilityUnspecified,
    "ACCOUNT_ONLY" => .accountOnly,
    "SHARED_WITH_GOOGLE" => .sharedWithGoogle,
    "SHARED_WITH_PUBLIC" => .sharedWithPublic,
    _ => throw ArgumentError('Unknown JobVisibilityJobsV4 value: $value'),
  };
}
