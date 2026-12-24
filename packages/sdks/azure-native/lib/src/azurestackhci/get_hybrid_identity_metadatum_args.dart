// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_hybrid_identity_metadatum_args_doc}
/// Arguments for getHybridIdentityMetadatum.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_hybrid_identity_metadatum_args_doc}
class const GetHybridIdentityMetadatumArgs({
  /// Name of the HybridIdentityMetadata.
  required final pulumi.Input<String> metadataName,

  /// The name of the resource group. The name is case insensitive.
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
