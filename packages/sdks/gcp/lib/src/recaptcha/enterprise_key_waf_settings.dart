// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseKeyWafSettings({
  /// Supported WAF features. For more information, see https://cloud.google.com/recaptcha-enterprise/docs/usecase#comparison_of_features. Possible values: CHALLENGE_PAGE, SESSION_TOKEN, ACTION_TOKEN, EXPRESS
  required final pulumi.Input<String> wafFeature,

  /// The WAF service that uses this key. Possible values: CA, FASTLY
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
