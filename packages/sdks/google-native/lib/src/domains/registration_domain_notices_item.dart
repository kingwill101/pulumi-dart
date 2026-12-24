import 'package:pulumi/pulumi.dart' as pulumi;

enum RegistrationDomainNoticesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  domainNoticeUnspecified("DOMAIN_NOTICE_UNSPECIFIED"),
  hstsPreloaded("HSTS_PRELOADED");

  static RegistrationDomainNoticesItem fromValue(String value) =>
      switch (value) {
        "DOMAIN_NOTICE_UNSPECIFIED" => .domainNoticeUnspecified,
        "HSTS_PRELOADED" => .hstsPreloaded,
        _ => throw ArgumentError(
          'Unknown RegistrationDomainNoticesItem value: $value',
        ),
      };
}
