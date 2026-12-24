// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// API OAuth2 Authentication settings details.
class const OpenIdAuthenticationSettingsContractResponse({
  /// How to send token to the server.
  final pulumi.Input<List<String>?>? bearerTokenSendingMethods,

  /// OAuth authorization server identifier.
  final pulumi.Input<String?>? openidProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bearerTokenSendingMethods': ?bearerTokenSendingMethods,
      'openidProviderId': ?openidProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bearerTokenSendingMethods: pulumi.decodeOptionalInput(
        map['bearerTokenSendingMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      openidProviderId: pulumi.decodeOptionalInput(
        map['openidProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}
