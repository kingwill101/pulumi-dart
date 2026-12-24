// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridcontainerservice_cluster_instance_hybrid_identity_metadatum_args_doc}
/// The set of arguments for ClusterInstanceHybridIdentityMetadatum.
/// {@endtemplate}
/// {@macro pulumi_hybridcontainerservice_cluster_instance_hybrid_identity_metadatum_args_doc}
class const ClusterInstanceHybridIdentityMetadatumArgs({
  /// The fully qualified Azure Resource Manager identifier of the connected cluster resource.
  required final pulumi.Input<String> connectedClusterResourceUri,

  /// Onboarding public key for provisioning the Managed identity for the connected cluster.
  final pulumi.Input<String?>? publicKey,

  /// Unique id of the parent provisioned cluster resource.
  final pulumi.Input<String?>? resourceUid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedClusterResourceUri': connectedClusterResourceUri,
      'publicKey': ?publicKey,
      'resourceUid': ?resourceUid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedClusterResourceUri: pulumi.decodeInput(
        map['connectedClusterResourceUri'],
        pulumi.decodeString,
      ),
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
      resourceUid: pulumi.decodeOptionalInput(
        map['resourceUid'],
        pulumi.decodeString,
      ),
    );
  }
}
