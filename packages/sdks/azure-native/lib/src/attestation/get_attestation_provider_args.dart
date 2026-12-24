// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_attestation_get_attestation_provider_args_doc}
/// Arguments for getAttestationProvider.
/// {@endtemplate}
/// {@macro pulumi_attestation_get_attestation_provider_args_doc}
class const GetAttestationProviderArgs({
  /// Name of the attestation provider.
  required final pulumi.Input<String> providerName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'providerName': providerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      providerName: pulumi.decodeInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
