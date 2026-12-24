// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayPoliciesResultRuleSettingsBlockPage({
  /// Specify whether to pass the context information as query parameters.
  required final pulumi.Input<bool> includeContext,

  /// Specify the URI to which the user is redirected.
  required final pulumi.Input<String> targetUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeContext': includeContext,
      'targetUri': targetUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeContext: pulumi.decodeInput(
        map['includeContext'],
        pulumi.decodeBool,
      ),
      targetUri: pulumi.decodeInput(map['targetUri'], pulumi.decodeString),
    );
  }
}
