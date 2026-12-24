// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessAiControlsMcpPortalsResultServerAuthConfigSummaryConfig({
  required final pulumi.Input<String> authorizationEndpoint,
  required final pulumi.Input<String> issuer,
  required final pulumi.Input<String> resource,
  required final pulumi.Input<String> revocationEndpoint,
  required final pulumi.Input<String> tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationEndpoint': authorizationEndpoint,
      'issuer': issuer,
      'resource': resource,
      'revocationEndpoint': revocationEndpoint,
      'tokenEndpoint': tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationEndpoint: pulumi.decodeInput(
        map['authorizationEndpoint'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
      revocationEndpoint: pulumi.decodeInput(
        map['revocationEndpoint'],
        pulumi.decodeString,
      ),
      tokenEndpoint: pulumi.decodeInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
