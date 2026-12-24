// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityPolicyRecaptchaOptionsConfigResponseComputeBeta({
  /// An optional field to supply a reCAPTCHA site key to be used for all the rules using the redirect action with the type of GOOGLE_RECAPTCHA under the security policy. The specified site key needs to be created from the reCAPTCHA API. The user is responsible for the validity of the specified site key. If not specified, a Google-managed site key is used. This field is only supported in Global Security Policies of type CLOUD_ARMOR.
  required final pulumi.Input<String> redirectSiteKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'redirectSiteKey': redirectSiteKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      redirectSiteKey: pulumi.decodeInput(
        map['redirectSiteKey'],
        pulumi.decodeString,
      ),
    );
  }
}
