import 'package:pulumi/pulumi.dart' as pulumi;

/// Level of login required to access this resource. Defaults to optional.
enum ApiConfigHandlerLoginAppengineV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  loginUnspecified("LOGIN_UNSPECIFIED"),
  loginOptional("LOGIN_OPTIONAL"),
  loginAdmin("LOGIN_ADMIN"),
  loginRequired("LOGIN_REQUIRED");

  static ApiConfigHandlerLoginAppengineV1beta fromValue(String value) =>
      switch (value) {
        "LOGIN_UNSPECIFIED" => .loginUnspecified,
        "LOGIN_OPTIONAL" => .loginOptional,
        "LOGIN_ADMIN" => .loginAdmin,
        "LOGIN_REQUIRED" => .loginRequired,
        _ => throw ArgumentError(
          'Unknown ApiConfigHandlerLoginAppengineV1beta value: $value',
        ),
      };
}
