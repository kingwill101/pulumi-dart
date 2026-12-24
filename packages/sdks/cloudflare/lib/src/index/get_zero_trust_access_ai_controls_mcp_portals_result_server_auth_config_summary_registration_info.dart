// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessAiControlsMcpPortalsResultServerAuthConfigSummaryRegistrationInfo({
  required final pulumi.Input<String> clientId,
  required final pulumi.Input<List<String>> redirectUris,
  required final pulumi.Input<String> scope,
  required final pulumi.Input<String> tokenEndpointAuthMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'redirectUris': redirectUris,
      'scope': scope,
      'tokenEndpointAuthMethod': tokenEndpointAuthMethod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      redirectUris: pulumi.decodeInput(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      tokenEndpointAuthMethod: pulumi.decodeInput(
        map['tokenEndpointAuthMethod'],
        pulumi.decodeString,
      ),
    );
  }
}
