// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayTargetCredentialProviderConfigurationApiKey({
  /// Location where the API key credential is provided. Valid values: `HEADER`, `QUERY_PARAMETER`.
  final pulumi.Input<String?>? credentialLocation,

  /// Name of the parameter containing the API key credential.
  final pulumi.Input<String?>? credentialParameterName,

  /// Prefix to add to the API key credential value.
  final pulumi.Input<String?>? credentialPrefix,

  /// ARN of the API key credential provider.
  required final pulumi.Input<String> providerArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialLocation': ?credentialLocation,
      'credentialParameterName': ?credentialParameterName,
      'credentialPrefix': ?credentialPrefix,
      'providerArn': providerArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialLocation: pulumi.decodeOptionalInput(
        map['credentialLocation'],
        pulumi.decodeString,
      ),
      credentialParameterName: pulumi.decodeOptionalInput(
        map['credentialParameterName'],
        pulumi.decodeString,
      ),
      credentialPrefix: pulumi.decodeOptionalInput(
        map['credentialPrefix'],
        pulumi.decodeString,
      ),
      providerArn: pulumi.decodeInput(map['providerArn'], pulumi.decodeString),
    );
  }
}
