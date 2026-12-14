// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetDirectorySamlProperty {
  /// Relay state parameter name supported by the SAML 2.0 identity provider (IdP).
  final pulumi.Input<String> relayStateParameterName;
  /// Status of SAML 2.0 authentication.
  final pulumi.Input<String> status;
  /// SAML 2.0 identity provider (IdP) user access URL.
  final pulumi.Input<String> userAccessUrl;

  /// Creates a new [GetDirectorySamlProperty].
  /// [relayStateParameterName] Relay state parameter name supported by the SAML 2.0 identity provider (IdP).
  /// [status] Status of SAML 2.0 authentication.
  /// [userAccessUrl] SAML 2.0 identity provider (IdP) user access URL.
  const GetDirectorySamlProperty({
    required this.relayStateParameterName,
    required this.status,
    required this.userAccessUrl,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'relayStateParameterName': relayStateParameterName,
      'status': status,
      'userAccessUrl': userAccessUrl,
    };
  }

  factory GetDirectorySamlProperty.fromMap(Map<String, dynamic> map) {
    return GetDirectorySamlProperty(
      relayStateParameterName: pulumi.Input.fromValue(map['relayStateParameterName'] as String),
      status: pulumi.Input.fromValue(map['status'] as String),
      userAccessUrl: pulumi.Input.fromValue(map['userAccessUrl'] as String),
    );
  }
}
