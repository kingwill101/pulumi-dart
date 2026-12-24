// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_recaptchaenterprise_v1_waf_settings_waf_feature.dart';
import 'google_cloud_recaptchaenterprise_v1_waf_settings_waf_service.dart';

/// Settings specific to keys that can be used for WAF (Web Application Firewall).
class const GoogleCloudRecaptchaenterpriseV1WafSettings({
  /// The WAF feature for which this key is enabled.
  required final pulumi.Input<
    GoogleCloudRecaptchaenterpriseV1WafSettingsWafFeature
  >
  wafFeature,

  /// The WAF service that uses this key.
  required final pulumi.Input<
    GoogleCloudRecaptchaenterpriseV1WafSettingsWafService
  >
  wafService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'wafFeature':
          pulumi.Input.mapInputValue<
            GoogleCloudRecaptchaenterpriseV1WafSettingsWafFeature,
            String
          >(wafFeature, (value) => value.wireValue),
      'wafService':
          pulumi.Input.mapInputValue<
            GoogleCloudRecaptchaenterpriseV1WafSettingsWafService,
            String
          >(wafService, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      wafFeature: pulumi.decodeEnumInput(
        map['wafFeature'],
        GoogleCloudRecaptchaenterpriseV1WafSettingsWafFeature.fromValue,
      ),
      wafService: pulumi.decodeEnumInput(
        map['wafService'],
        GoogleCloudRecaptchaenterpriseV1WafSettingsWafService.fromValue,
      ),
    );
  }
}
