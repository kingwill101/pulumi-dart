// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_scvmm_hybrid_identity_metadata_args_doc}
/// The set of arguments for HybridIdentityMetadata.
/// {@endtemplate}
/// {@macro pulumi_scvmm_hybrid_identity_metadata_args_doc}
class const HybridIdentityMetadataArgs({
  /// Name of the hybridIdentityMetadata.
  final pulumi.Input<String?>? metadataName,

  /// Gets or sets the Public Key.
  final pulumi.Input<String?>? publicKey,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the Vm Id.
  final pulumi.Input<String?>? resourceUid,

  /// Name of the vm.
  required final pulumi.Input<String> virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataName': ?metadataName,
      'publicKey': ?publicKey,
      'resourceGroupName': resourceGroupName,
      'resourceUid': ?resourceUid,
      'virtualMachineName': virtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataName: pulumi.decodeOptionalInput(
        map['metadataName'],
        pulumi.decodeString,
      ),
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceUid: pulumi.decodeOptionalInput(
        map['resourceUid'],
        pulumi.decodeString,
      ),
      virtualMachineName: pulumi.decodeInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
