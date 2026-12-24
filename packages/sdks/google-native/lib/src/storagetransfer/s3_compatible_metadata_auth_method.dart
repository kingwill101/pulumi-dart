import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the authentication and authorization method used by the storage service. When not specified, Transfer Service will attempt to determine right auth method to use.
enum S3CompatibleMetadataAuthMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  authMethodUnspecified("AUTH_METHOD_UNSPECIFIED"),
  authMethodAwsSignatureV4("AUTH_METHOD_AWS_SIGNATURE_V4"),
  authMethodAwsSignatureV2("AUTH_METHOD_AWS_SIGNATURE_V2");

  static S3CompatibleMetadataAuthMethod fromValue(String value) =>
      switch (value) {
        "AUTH_METHOD_UNSPECIFIED" => .authMethodUnspecified,
        "AUTH_METHOD_AWS_SIGNATURE_V4" => .authMethodAwsSignatureV4,
        "AUTH_METHOD_AWS_SIGNATURE_V2" => .authMethodAwsSignatureV2,
        _ => throw ArgumentError(
          'Unknown S3CompatibleMetadataAuthMethod value: $value',
        ),
      };
}
