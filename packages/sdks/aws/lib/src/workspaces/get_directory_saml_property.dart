// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDirectorySamlProperty({
  /// Relay state parameter name supported by the SAML 2.0 identity provider (IdP).
  required final pulumi.Input<String> relayStateParameterName,

  /// Status of SAML 2.0 authentication.
  required final pulumi.Input<String> status,

  /// SAML 2.0 identity provider (IdP) user access URL.
  required final pulumi.Input<String> userAccessUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'relayStateParameterName': relayStateParameterName,
      'status': status,
      'userAccessUrl': userAccessUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      relayStateParameterName: pulumi.decodeInput(
        map['relayStateParameterName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      userAccessUrl: pulumi.decodeInput(
        map['userAccessUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
