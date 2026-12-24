import 'package:pulumi/pulumi.dart' as pulumi;

/// The validation scheme used to authenticate the client. Default value is SubjectMatchesAuthenticationName.
enum ClientCertificateValidationScheme(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSubjectMatchesAuthenticationName("SubjectMatchesAuthenticationName"),
  valueDnsMatchesAuthenticationName("DnsMatchesAuthenticationName"),
  valueUriMatchesAuthenticationName("UriMatchesAuthenticationName"),
  valueIpMatchesAuthenticationName("IpMatchesAuthenticationName"),
  valueEmailMatchesAuthenticationName("EmailMatchesAuthenticationName"),
  valueThumbprintMatch("ThumbprintMatch");

  static ClientCertificateValidationScheme fromValue(String value) =>
      switch (value) {
        "SubjectMatchesAuthenticationName" =>
          .valueSubjectMatchesAuthenticationName,
        "DnsMatchesAuthenticationName" => .valueDnsMatchesAuthenticationName,
        "UriMatchesAuthenticationName" => .valueUriMatchesAuthenticationName,
        "IpMatchesAuthenticationName" => .valueIpMatchesAuthenticationName,
        "EmailMatchesAuthenticationName" =>
          .valueEmailMatchesAuthenticationName,
        "ThumbprintMatch" => .valueThumbprintMatch,
        _ => throw ArgumentError(
          'Unknown ClientCertificateValidationScheme value: $value',
        ),
      };
}
