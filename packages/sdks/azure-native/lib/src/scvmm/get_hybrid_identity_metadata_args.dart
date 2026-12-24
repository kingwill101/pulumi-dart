// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_scvmm_get_hybrid_identity_metadata_args_doc}
/// Arguments for getHybridIdentityMetadata.
/// {@endtemplate}
/// {@macro pulumi_scvmm_get_hybrid_identity_metadata_args_doc}
class const GetHybridIdentityMetadataArgs({
  /// Name of the HybridIdentityMetadata.
  required final pulumi.Input<String> metadataName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the vm.
  required final pulumi.Input<String> virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataName': metadataName,
      'resourceGroupName': resourceGroupName,
      'virtualMachineName': virtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataName: pulumi.decodeInput(
        map['metadataName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualMachineName: pulumi.decodeInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
