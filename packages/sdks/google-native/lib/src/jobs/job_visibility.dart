import 'package:pulumi/pulumi.dart' as pulumi;

/// Deprecated. The job is only visible to the owner. The visibility of the job. Defaults to Visibility.ACCOUNT_ONLY if not specified.
enum JobVisibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  visibilityUnspecified("VISIBILITY_UNSPECIFIED"),
  accountOnly("ACCOUNT_ONLY"),
  sharedWithGoogle("SHARED_WITH_GOOGLE"),
  sharedWithPublic("SHARED_WITH_PUBLIC");

  static JobVisibility fromValue(String value) => switch (value) {
    "VISIBILITY_UNSPECIFIED" => .visibilityUnspecified,
    "ACCOUNT_ONLY" => .accountOnly,
    "SHARED_WITH_GOOGLE" => .sharedWithGoogle,
    "SHARED_WITH_PUBLIC" => .sharedWithPublic,
    _ => throw ArgumentError('Unknown JobVisibility value: $value'),
  };
}
