// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connectedvmwarevsphere_hybrid_identity_metadatum_args_doc}
/// The set of arguments for HybridIdentityMetadatum.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_hybrid_identity_metadatum_args_doc}
class const HybridIdentityMetadatumArgs({
  /// Name of the hybridIdentityMetadata.
  final pulumi.Input<String?>? metadataName,

  /// Gets or sets the Public Key.
  final pulumi.Input<String?>? publicKey,

  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the vm.
  required final pulumi.Input<String> virtualMachineName,

  /// Gets or sets the Vm Id.
  final pulumi.Input<String?>? vmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataName': ?metadataName,
      'publicKey': ?publicKey,
      'resourceGroupName': resourceGroupName,
      'virtualMachineName': virtualMachineName,
      'vmId': ?vmId,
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
      virtualMachineName: pulumi.decodeInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
      vmId: pulumi.decodeOptionalInput(map['vmId'], pulumi.decodeString),
    );
  }
}
