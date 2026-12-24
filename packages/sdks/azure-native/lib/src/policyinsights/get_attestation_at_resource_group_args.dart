// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_policyinsights_get_attestation_at_resource_group_args_doc}
/// Arguments for getAttestationAtResourceGroup.
/// {@endtemplate}
/// {@macro pulumi_policyinsights_get_attestation_at_resource_group_args_doc}
class const GetAttestationAtResourceGroupArgs({
  /// The name of the attestation.
  required final pulumi.Input<String> attestationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestationName': attestationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestationName: pulumi.decodeInput(
        map['attestationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
