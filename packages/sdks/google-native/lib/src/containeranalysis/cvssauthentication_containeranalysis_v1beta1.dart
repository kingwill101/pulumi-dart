import 'package:pulumi/pulumi.dart' as pulumi;

/// Defined in CVSS v2
enum CVSSAuthenticationContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  authenticationUnspecified("AUTHENTICATION_UNSPECIFIED"),
  authenticationMultiple("AUTHENTICATION_MULTIPLE"),
  authenticationSingle("AUTHENTICATION_SINGLE"),
  authenticationNone("AUTHENTICATION_NONE");

  static CVSSAuthenticationContaineranalysisV1beta1 fromValue(String value) =>
      switch (value) {
        "AUTHENTICATION_UNSPECIFIED" => .authenticationUnspecified,
        "AUTHENTICATION_MULTIPLE" => .authenticationMultiple,
        "AUTHENTICATION_SINGLE" => .authenticationSingle,
        "AUTHENTICATION_NONE" => .authenticationNone,
        _ => throw ArgumentError(
          'Unknown CVSSAuthenticationContaineranalysisV1beta1 value: $value',
        ),
      };
}
