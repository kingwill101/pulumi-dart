import 'package:pulumi/pulumi.dart' as pulumi;

/// SSL management type for this domain. If AUTOMATIC, a managed certificate is automatically provisioned. If MANUAL, certificate_id must be manually specified in order to configure SSL for this domain.
enum SslSettingsSslManagementTypeAppengineV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  automatic("AUTOMATIC"),
  manual("MANUAL");

  static SslSettingsSslManagementTypeAppengineV1beta fromValue(String value) =>
      switch (value) {
        "AUTOMATIC" => .automatic,
        "MANUAL" => .manual,
        _ => throw ArgumentError(
          'Unknown SslSettingsSslManagementTypeAppengineV1beta value: $value',
        ),
      };
}
