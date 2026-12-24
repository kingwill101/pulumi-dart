// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_policyinsights_get_attestation_at_resource_args_doc}
/// Arguments for getAttestationAtResource.
/// {@endtemplate}
/// {@macro pulumi_policyinsights_get_attestation_at_resource_args_doc}
class const GetAttestationAtResourceArgs({
  /// The name of the attestation.
  required final pulumi.Input<String> attestationName,

  /// Resource ID.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestationName': attestationName,
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestationName: pulumi.decodeInput(
        map['attestationName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
