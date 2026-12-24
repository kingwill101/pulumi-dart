import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource({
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
