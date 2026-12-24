import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The purpose of the key.
enum WorkloadIdentityPoolKeyUse(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  keyUseUnspecified("KEY_USE_UNSPECIFIED"),
  encryption("ENCRYPTION");

  static WorkloadIdentityPoolKeyUse fromValue(String value) => switch (value) {
    "KEY_USE_UNSPECIFIED" => .keyUseUnspecified,
    "ENCRYPTION" => .encryption,
    _ => throw ArgumentError(
      'Unknown WorkloadIdentityPoolKeyUse value: $value',
    ),
  };
}
