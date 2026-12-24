// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings specific to keys that can be used by websites.
class const GoogleCloudRecaptchaenterpriseV1WebKeySettingsResponse({
  /// Optional. If set to true, it means allowed_domains will not be enforced.
  required final pulumi.Input<bool> allowAllDomains,

  /// Optional. If set to true, the key can be used on AMP (Accelerated Mobile Pages) websites. This is supported only for the SCORE integration type.
  required final pulumi.Input<bool> allowAmpTraffic,

  /// Optional. Domains or subdomains of websites allowed to use the key. All subdomains of an allowed domain are automatically allowed. A valid domain requires a host and must not include any path, port, query or fragment. Examples: 'example.com' or 'subdomain.example.com'
  required final pulumi.Input<List<String>> allowedDomains,

  /// Optional. Settings for the frequency and difficulty at which this key triggers captcha challenges. This should only be specified for IntegrationTypes CHECKBOX and INVISIBLE.
  required final pulumi.Input<String> challengeSecurityPreference,

  /// Describes how this key is integrated with the website.
  required final pulumi.Input<String> integrationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAllDomains': allowAllDomains,
      'allowAmpTraffic': allowAmpTraffic,
      'allowedDomains': allowedDomains,
      'challengeSecurityPreference': challengeSecurityPreference,
      'integrationType': integrationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAllDomains: pulumi.decodeInput(
        map['allowAllDomains'],
        pulumi.decodeBool,
      ),
      allowAmpTraffic: pulumi.decodeInput(
        map['allowAmpTraffic'],
        pulumi.decodeBool,
      ),
      allowedDomains: pulumi.decodeInput(
        map['allowedDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      challengeSecurityPreference: pulumi.decodeInput(
        map['challengeSecurityPreference'],
        pulumi.decodeString,
      ),
      integrationType: pulumi.decodeInput(
        map['integrationType'],
        pulumi.decodeString,
      ),
    );
  }
}
