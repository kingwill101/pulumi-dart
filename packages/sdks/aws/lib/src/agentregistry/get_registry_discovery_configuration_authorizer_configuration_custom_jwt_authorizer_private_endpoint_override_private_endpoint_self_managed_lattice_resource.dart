// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointSelfManagedLatticeResource({
  /// Identifier of the VPC Lattice resource configuration, specified as a resource configuration ID or ARN.
  required final pulumi.Input<String> resourceConfigurationIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceConfigurationIdentifier': resourceConfigurationIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceConfigurationIdentifier: pulumi.decodeInput(
        map['resourceConfigurationIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
