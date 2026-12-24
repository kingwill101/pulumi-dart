// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessAiControlsMcpServerAuthConfigSummaryConfig({
  final pulumi.Input<String?>? authorizationEndpoint,
  final pulumi.Input<String?>? issuer,
  final pulumi.Input<String?>? resource,
  final pulumi.Input<String?>? revocationEndpoint,
  final pulumi.Input<String?>? tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationEndpoint': ?authorizationEndpoint,
      'issuer': ?issuer,
      'resource': ?resource,
      'revocationEndpoint': ?revocationEndpoint,
      'tokenEndpoint': ?tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationEndpoint: pulumi.decodeOptionalInput(
        map['authorizationEndpoint'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
      revocationEndpoint: pulumi.decodeOptionalInput(
        map['revocationEndpoint'],
        pulumi.decodeString,
      ),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
