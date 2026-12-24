import 'package:pulumi/pulumi.dart' as pulumi;

/// Error condition this handler applies to.
enum ErrorHandlerErrorCodeAppengineV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  errorCodeUnspecified("ERROR_CODE_UNSPECIFIED"),
  errorCodeDefault("ERROR_CODE_DEFAULT"),
  errorCodeOverQuota("ERROR_CODE_OVER_QUOTA"),
  errorCodeDosApiDenial("ERROR_CODE_DOS_API_DENIAL"),
  errorCodeTimeout("ERROR_CODE_TIMEOUT");

  static ErrorHandlerErrorCodeAppengineV1beta fromValue(String value) =>
      switch (value) {
        "ERROR_CODE_UNSPECIFIED" => .errorCodeUnspecified,
        "ERROR_CODE_DEFAULT" => .errorCodeDefault,
        "ERROR_CODE_OVER_QUOTA" => .errorCodeOverQuota,
        "ERROR_CODE_DOS_API_DENIAL" => .errorCodeDosApiDenial,
        "ERROR_CODE_TIMEOUT" => .errorCodeTimeout,
        _ => throw ArgumentError(
          'Unknown ErrorHandlerErrorCodeAppengineV1beta value: $value',
        ),
      };
}
