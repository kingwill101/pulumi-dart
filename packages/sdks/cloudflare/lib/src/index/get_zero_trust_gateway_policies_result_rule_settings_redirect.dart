// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayPoliciesResultRuleSettingsRedirect({
  /// Specify whether to pass the context information as query parameters.
  required final pulumi.Input<bool> includeContext,

  /// Specify whether to append the path and query parameters from the original request to target_uri.
  required final pulumi.Input<bool> preservePathAndQuery,

  /// Specify the URI to which the user is redirected.
  required final pulumi.Input<String> targetUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeContext': includeContext,
      'preservePathAndQuery': preservePathAndQuery,
      'targetUri': targetUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeContext: pulumi.decodeInput(
        map['includeContext'],
        pulumi.decodeBool,
      ),
      preservePathAndQuery: pulumi.decodeInput(
        map['preservePathAndQuery'],
        pulumi.decodeBool,
      ),
      targetUri: pulumi.decodeInput(map['targetUri'], pulumi.decodeString),
    );
  }
}
