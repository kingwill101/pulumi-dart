// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_node_identity_reference_response.dart';

/// A private container registry.
class const ContainerRegistryResponse({
  /// The reference to a user assigned identity associated with the Batch pool which a compute node will use.
  final pulumi.Input<ComputeNodeIdentityReferenceResponse?>? identityReference,

  /// The password to log into the registry server.
  final pulumi.Input<String?>? password,

  /// If omitted, the default is "docker.io".
  final pulumi.Input<String?>? registryServer,

  /// The user name to log into the registry server.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityReference':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeNodeIdentityReferenceResponse,
            Map<String, dynamic>
          >(identityReference, (value) => value.toMap()),
      'password': ?password,
      'registryServer': ?registryServer,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityReference: pulumi.decodeOptionalObjectInput(
        map['identityReference'],
        ComputeNodeIdentityReferenceResponse.fromMap,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      registryServer: pulumi.decodeOptionalInput(
        map['registryServer'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
