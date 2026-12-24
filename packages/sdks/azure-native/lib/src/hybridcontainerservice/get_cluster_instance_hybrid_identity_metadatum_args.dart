// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridcontainerservice_get_cluster_instance_hybrid_identity_metadatum_args_doc}
/// Arguments for getClusterInstanceHybridIdentityMetadatum.
/// {@endtemplate}
/// {@macro pulumi_hybridcontainerservice_get_cluster_instance_hybrid_identity_metadatum_args_doc}
class const GetClusterInstanceHybridIdentityMetadatumArgs({
  /// The fully qualified Azure Resource Manager identifier of the connected cluster resource.
  required final pulumi.Input<String> connectedClusterResourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedClusterResourceUri': connectedClusterResourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedClusterResourceUri: pulumi.decodeInput(
        map['connectedClusterResourceUri'],
        pulumi.decodeString,
      ),
    );
  }
}
