import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the HTTP authentication type.
enum HttpAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueClientCertificate("ClientCertificate"),
  valueActiveDirectoryOAuth("ActiveDirectoryOAuth"),
  valueBasic("Basic");

  static HttpAuthenticationType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "ClientCertificate" => .valueClientCertificate,
    "ActiveDirectoryOAuth" => .valueActiveDirectoryOAuth,
    "Basic" => .valueBasic,
    _ => throw ArgumentError('Unknown HttpAuthenticationType value: $value'),
  };
}
