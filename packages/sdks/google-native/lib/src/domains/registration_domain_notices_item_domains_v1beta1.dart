import 'package:pulumi/pulumi.dart' as pulumi;

enum RegistrationDomainNoticesItemDomainsV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  domainNoticeUnspecified("DOMAIN_NOTICE_UNSPECIFIED"),
  hstsPreloaded("HSTS_PRELOADED");

  static RegistrationDomainNoticesItemDomainsV1beta1 fromValue(String value) =>
      switch (value) {
        "DOMAIN_NOTICE_UNSPECIFIED" => .domainNoticeUnspecified,
        "HSTS_PRELOADED" => .hstsPreloaded,
        _ => throw ArgumentError(
          'Unknown RegistrationDomainNoticesItemDomainsV1beta1 value: $value',
        ),
      };
}
