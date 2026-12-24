// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SAML SP (service provider) configuration.
class const SamlSpConfigResponseCloudidentityV1beta1({
  /// The SAML **Assertion Consumer Service (ACS) URL** to be used for the IDP-initiated login. Assumed to accept response messages via the `HTTP-POST` binding.
  required final pulumi.Input<String> assertionConsumerServiceUri,

  /// The SAML **Entity ID** for this service provider.
  required final pulumi.Input<String> entityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assertionConsumerServiceUri': assertionConsumerServiceUri,
      'entityId': entityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assertionConsumerServiceUri: pulumi.decodeInput(
        map['assertionConsumerServiceUri'],
        pulumi.decodeString,
      ),
      entityId: pulumi.decodeInput(map['entityId'], pulumi.decodeString),
    );
  }
}
