// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings specific to keys that can be used for WAF (Web Application Firewall).
class const GoogleCloudRecaptchaenterpriseV1WafSettingsResponse({
  /// The WAF feature for which this key is enabled.
  required final pulumi.Input<String> wafFeature,

  /// The WAF service that uses this key.
  required final pulumi.Input<String> wafService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'wafFeature': wafFeature,
      'wafService': wafService,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      wafFeature: pulumi.decodeInput(map['wafFeature'], pulumi.decodeString),
      wafService: pulumi.decodeInput(map['wafService'], pulumi.decodeString),
    );
  }
}
