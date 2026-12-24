import 'package:pulumi/pulumi.dart' as pulumi;

enum CVSSv3PrivilegesRequiredContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  privilegesRequiredUnspecified("PRIVILEGES_REQUIRED_UNSPECIFIED"),
  privilegesRequiredNone("PRIVILEGES_REQUIRED_NONE"),
  privilegesRequiredLow("PRIVILEGES_REQUIRED_LOW"),
  privilegesRequiredHigh("PRIVILEGES_REQUIRED_HIGH");

  static CVSSv3PrivilegesRequiredContaineranalysisV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "PRIVILEGES_REQUIRED_UNSPECIFIED" => .privilegesRequiredUnspecified,
    "PRIVILEGES_REQUIRED_NONE" => .privilegesRequiredNone,
    "PRIVILEGES_REQUIRED_LOW" => .privilegesRequiredLow,
    "PRIVILEGES_REQUIRED_HIGH" => .privilegesRequiredHigh,
    _ => throw ArgumentError(
      'Unknown CVSSv3PrivilegesRequiredContaineranalysisV1beta1 value: $value',
    ),
  };
}
