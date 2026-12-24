// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_recaptchaenterprise_v1_web_key_settings_challenge_security_preference.dart';
import 'google_cloud_recaptchaenterprise_v1_web_key_settings_integration_type.dart';

/// Settings specific to keys that can be used by websites.
class const GoogleCloudRecaptchaenterpriseV1WebKeySettings({
  /// Optional. If set to true, it means allowed_domains will not be enforced.
  final pulumi.Input<bool?>? allowAllDomains,

  /// Optional. If set to true, the key can be used on AMP (Accelerated Mobile Pages) websites. This is supported only for the SCORE integration type.
  final pulumi.Input<bool?>? allowAmpTraffic,

  /// Optional. Domains or subdomains of websites allowed to use the key. All subdomains of an allowed domain are automatically allowed. A valid domain requires a host and must not include any path, port, query or fragment. Examples: 'example.com' or 'subdomain.example.com'
  final pulumi.Input<List<String>?>? allowedDomains,

  /// Optional. Settings for the frequency and difficulty at which this key triggers captcha challenges. This should only be specified for IntegrationTypes CHECKBOX and INVISIBLE.
  final pulumi.Input<
    GoogleCloudRecaptchaenterpriseV1WebKeySettingsChallengeSecurityPreference?
  >?
  challengeSecurityPreference,

  /// Describes how this key is integrated with the website.
  required final pulumi.Input<
    GoogleCloudRecaptchaenterpriseV1WebKeySettingsIntegrationType
  >
  integrationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAllDomains': ?allowAllDomains,
      'allowAmpTraffic': ?allowAmpTraffic,
      'allowedDomains': ?allowedDomains,
      'challengeSecurityPreference':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRecaptchaenterpriseV1WebKeySettingsChallengeSecurityPreference,
            String
          >(challengeSecurityPreference, (value) => value.wireValue),
      'integrationType':
          pulumi.Input.mapInputValue<
            GoogleCloudRecaptchaenterpriseV1WebKeySettingsIntegrationType,
            String
          >(integrationType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAllDomains: pulumi.decodeOptionalInput(
        map['allowAllDomains'],
        pulumi.decodeBool,
      ),
      allowAmpTraffic: pulumi.decodeOptionalInput(
        map['allowAmpTraffic'],
        pulumi.decodeBool,
      ),
      allowedDomains: pulumi.decodeOptionalInput(
        map['allowedDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      challengeSecurityPreference: pulumi.decodeEnumOptionalInput(
        map['challengeSecurityPreference'],
        GoogleCloudRecaptchaenterpriseV1WebKeySettingsChallengeSecurityPreference
            .fromValue,
      ),
      integrationType: pulumi.decodeEnumInput(
        map['integrationType'],
        GoogleCloudRecaptchaenterpriseV1WebKeySettingsIntegrationType.fromValue,
      ),
    );
  }
}
