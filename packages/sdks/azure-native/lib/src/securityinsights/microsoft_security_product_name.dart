import 'package:pulumi/pulumi.dart' as pulumi;

/// The alerts' productName on which the cases will be generated
enum MicrosoftSecurityProductName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftCloudAppSecurity("Microsoft Cloud App Security"),
  valueAzureSecurityCenter("Azure Security Center"),
  valueAzureAdvancedThreatProtection("Azure Advanced Threat Protection"),
  valueAzureActiveDirectoryIdentityProtection(
    "Azure Active Directory Identity Protection",
  ),
  valueAzureSecurityCenterForIoT("Azure Security Center for IoT");

  static MicrosoftSecurityProductName fromValue(String value) =>
      switch (value) {
        "Microsoft Cloud App Security" => .valueMicrosoftCloudAppSecurity,
        "Azure Security Center" => .valueAzureSecurityCenter,
        "Azure Advanced Threat Protection" =>
          .valueAzureAdvancedThreatProtection,
        "Azure Active Directory Identity Protection" =>
          .valueAzureActiveDirectoryIdentityProtection,
        "Azure Security Center for IoT" => .valueAzureSecurityCenterForIoT,
        _ => throw ArgumentError(
          'Unknown MicrosoftSecurityProductName value: $value',
        ),
      };
}
