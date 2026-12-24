import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of access mode this instance.
enum RuntimeAccessConfigAccessType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  runtimeAccessTypeUnspecified("RUNTIME_ACCESS_TYPE_UNSPECIFIED"),
  singleUser("SINGLE_USER"),
  serviceAccount("SERVICE_ACCOUNT");

  static RuntimeAccessConfigAccessType fromValue(String value) =>
      switch (value) {
        "RUNTIME_ACCESS_TYPE_UNSPECIFIED" => .runtimeAccessTypeUnspecified,
        "SINGLE_USER" => .singleUser,
        "SERVICE_ACCOUNT" => .serviceAccount,
        _ => throw ArgumentError(
          'Unknown RuntimeAccessConfigAccessType value: $value',
        ),
      };
}
