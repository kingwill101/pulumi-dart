import 'package:pulumi/pulumi.dart' as pulumi;

/// Action to take when users access resources that require authentication. Defaults to redirect.
enum ApiConfigHandlerAuthFailAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  authFailActionUnspecified("AUTH_FAIL_ACTION_UNSPECIFIED"),
  authFailActionRedirect("AUTH_FAIL_ACTION_REDIRECT"),
  authFailActionUnauthorized("AUTH_FAIL_ACTION_UNAUTHORIZED");

  static ApiConfigHandlerAuthFailAction fromValue(String value) =>
      switch (value) {
        "AUTH_FAIL_ACTION_UNSPECIFIED" => .authFailActionUnspecified,
        "AUTH_FAIL_ACTION_REDIRECT" => .authFailActionRedirect,
        "AUTH_FAIL_ACTION_UNAUTHORIZED" => .authFailActionUnauthorized,
        _ => throw ArgumentError(
          'Unknown ApiConfigHandlerAuthFailAction value: $value',
        ),
      };
}
