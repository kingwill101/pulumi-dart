// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessToolConfigAgentcoreGatewayOutboundAuthOauth({
  /// Map of custom parameters.
  final pulumi.Input<Map<String, String>?>? customParameters,

  /// Default return URL for OAuth flow.
  final pulumi.Input<String?>? defaultReturnUrl,

  /// OAuth grant type.
  final pulumi.Input<String?>? grantType,

  /// ARN of the OAuth credential provider.
  required final pulumi.Input<String> providerArn,

  /// List of OAuth scopes.
  required final pulumi.Input<List<String>> scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customParameters': ?customParameters,
      'defaultReturnUrl': ?defaultReturnUrl,
      'grantType': ?grantType,
      'providerArn': providerArn,
      'scopes': scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customParameters: pulumi.decodeOptionalInput(
        map['customParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      defaultReturnUrl: pulumi.decodeOptionalInput(
        map['defaultReturnUrl'],
        pulumi.decodeString,
      ),
      grantType: pulumi.decodeOptionalInput(
        map['grantType'],
        pulumi.decodeString,
      ),
      providerArn: pulumi.decodeInput(map['providerArn'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
