// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource({
  /// Identifier of the VPC Lattice resource configuration.
  final pulumi.Input<String?>? resourceConfigurationIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceConfigurationIdentifier': ?resourceConfigurationIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceConfigurationIdentifier: pulumi.decodeOptionalInput(
        map['resourceConfigurationIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
