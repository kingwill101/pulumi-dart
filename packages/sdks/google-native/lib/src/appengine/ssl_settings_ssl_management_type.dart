import 'package:pulumi/pulumi.dart' as pulumi;

/// SSL management type for this domain. If AUTOMATIC, a managed certificate is automatically provisioned. If MANUAL, certificate_id must be manually specified in order to configure SSL for this domain.
enum SslSettingsSslManagementType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sslManagementTypeUnspecified("SSL_MANAGEMENT_TYPE_UNSPECIFIED"),
  automatic("AUTOMATIC"),
  manual("MANUAL");

  static SslSettingsSslManagementType fromValue(String value) =>
      switch (value) {
        "SSL_MANAGEMENT_TYPE_UNSPECIFIED" => .sslManagementTypeUnspecified,
        "AUTOMATIC" => .automatic,
        "MANUAL" => .manual,
        _ => throw ArgumentError(
          'Unknown SslSettingsSslManagementType value: $value',
        ),
      };
}
