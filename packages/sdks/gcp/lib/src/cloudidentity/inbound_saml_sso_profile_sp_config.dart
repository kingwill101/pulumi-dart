// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InboundSamlSsoProfileSpConfig({
  /// (Output)
  /// The SAML **Assertion Consumer Service (ACS) URL** to be used for the IDP-initiated
  /// login. Assumed to accept response messages via the `HTTP-POST` binding.
  final pulumi.Input<String?>? assertionConsumerServiceUri,

  /// (Output)
  /// The SAML **Entity ID** for this service provider.
  final pulumi.Input<String?>? entityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assertionConsumerServiceUri': ?assertionConsumerServiceUri,
      'entityId': ?entityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assertionConsumerServiceUri: pulumi.decodeOptionalInput(
        map['assertionConsumerServiceUri'],
        pulumi.decodeString,
      ),
      entityId: pulumi.decodeOptionalInput(
        map['entityId'],
        pulumi.decodeString,
      ),
    );
  }
}
