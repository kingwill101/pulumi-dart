// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details that are applicable when `sso_mode` == `SAML_SSO`.
class const SamlSsoInfoResponseCloudidentityV1beta1({
  /// Name of the `InboundSamlSsoProfile` to use. Must be of the form `inboundSamlSsoProfiles/{inbound_saml_sso_profile}`.
  required final pulumi.Input<String> inboundSamlSsoProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'inboundSamlSsoProfile': inboundSamlSsoProfile};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inboundSamlSsoProfile: pulumi.decodeInput(
        map['inboundSamlSsoProfile'],
        pulumi.decodeString,
      ),
    );
  }
}
