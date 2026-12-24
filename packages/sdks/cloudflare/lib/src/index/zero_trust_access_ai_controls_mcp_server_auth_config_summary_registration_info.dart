// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessAiControlsMcpServerAuthConfigSummaryRegistrationInfo({
  final pulumi.Input<String?>? clientId,
  final pulumi.Input<List<String>?>? redirectUris,
  final pulumi.Input<String?>? scope,
  final pulumi.Input<String?>? tokenEndpointAuthMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'redirectUris': ?redirectUris,
      'scope': ?scope,
      'tokenEndpointAuthMethod': ?tokenEndpointAuthMethod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      redirectUris: pulumi.decodeOptionalInput(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      tokenEndpointAuthMethod: pulumi.decodeOptionalInput(
        map['tokenEndpointAuthMethod'],
        pulumi.decodeString,
      ),
    );
  }
}
