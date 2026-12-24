import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Specifies the default server behavior when the header is empty. If not specified, the `ScopeProfile.PERMIT_EMPTY_SCOPE` option is used.
enum ConsentHeaderHandlingProfile(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  scopeProfileUnspecified("SCOPE_PROFILE_UNSPECIFIED"),
  permitEmptyScope("PERMIT_EMPTY_SCOPE"),
  requiredOnRead("REQUIRED_ON_READ");

  static ConsentHeaderHandlingProfile fromValue(String value) =>
      switch (value) {
        "SCOPE_PROFILE_UNSPECIFIED" => .scopeProfileUnspecified,
        "PERMIT_EMPTY_SCOPE" => .permitEmptyScope,
        "REQUIRED_ON_READ" => .requiredOnRead,
        _ => throw ArgumentError(
          'Unknown ConsentHeaderHandlingProfile value: $value',
        ),
      };
}
