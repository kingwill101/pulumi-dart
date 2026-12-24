import 'package:pulumi/pulumi.dart' as pulumi;

/// Action to take when users access resources that require authentication. Defaults to redirect.
enum ApiConfigHandlerAuthFailActionAppengineV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  authFailActionUnspecified("AUTH_FAIL_ACTION_UNSPECIFIED"),
  authFailActionRedirect("AUTH_FAIL_ACTION_REDIRECT"),
  authFailActionUnauthorized("AUTH_FAIL_ACTION_UNAUTHORIZED");

  static ApiConfigHandlerAuthFailActionAppengineV1beta fromValue(
    String value,
  ) => switch (value) {
    "AUTH_FAIL_ACTION_UNSPECIFIED" => .authFailActionUnspecified,
    "AUTH_FAIL_ACTION_REDIRECT" => .authFailActionRedirect,
    "AUTH_FAIL_ACTION_UNAUTHORIZED" => .authFailActionUnauthorized,
    _ => throw ArgumentError(
      'Unknown ApiConfigHandlerAuthFailActionAppengineV1beta value: $value',
    ),
  };
}
