// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestation_evidence.dart';

/// {@template pulumi_policyinsights_attestation_at_resource_group_args_doc}
/// The set of arguments for AttestationAtResourceGroup.
/// {@endtemplate}
/// {@macro pulumi_policyinsights_attestation_at_resource_group_args_doc}
class const AttestationAtResourceGroupArgs({
  /// The time the evidence was assessed
  final pulumi.Input<String?>? assessmentDate,

  /// The name of the attestation.
  final pulumi.Input<String?>? attestationName,

  /// Comments describing why this attestation was created.
  final pulumi.Input<String?>? comments,

  /// The compliance state that should be set on the resource.
  final pulumi.Input<dynamic>? complianceState,

  /// The evidence supporting the compliance state set in this attestation.
  final pulumi.Input<List<AttestationEvidence>?>? evidence,

  /// The time the compliance state should expire.
  final pulumi.Input<String?>? expiresOn,

  /// Additional metadata for this attestation
  final pulumi.Input<dynamic>? metadata,

  /// The person responsible for setting the state of the resource. This value is typically an Azure Active Directory object ID.
  final pulumi.Input<String?>? owner,

  /// The resource ID of the policy assignment that the attestation is setting the state for.
  required final pulumi.Input<String> policyAssignmentId,

  /// The policy definition reference ID from a policy set definition that the attestation is setting the state for. If the policy assignment assigns a policy set definition the attestation can choose a definition within the set definition with this property or omit this and set the state for the entire set definition.
  final pulumi.Input<String?>? policyDefinitionReferenceId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentDate': ?assessmentDate,
      'attestationName': ?attestationName,
      'comments': ?comments,
      'complianceState': ?complianceState,
      'evidence':
          ?pulumi.Input.mapOptionalInputValue<
            List<AttestationEvidence>,
            List<Map<String, dynamic>>
          >(
            evidence,
            (value) =>
                pulumi.Input.encodeList<
                  AttestationEvidence,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'expiresOn': ?expiresOn,
      'metadata': ?metadata,
      'owner': ?owner,
      'policyAssignmentId': policyAssignmentId,
      'policyDefinitionReferenceId': ?policyDefinitionReferenceId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentDate: pulumi.decodeOptionalInput(
        map['assessmentDate'],
        pulumi.decodeString,
      ),
      attestationName: pulumi.decodeOptionalInput(
        map['attestationName'],
        pulumi.decodeString,
      ),
      comments: pulumi.decodeOptionalInput(
        map['comments'],
        pulumi.decodeString,
      ),
      complianceState: pulumi.decodeOptionalInput(
        map['complianceState'],
        (value) => value,
      ),
      evidence: pulumi.decodeOptionalInput(
        map['evidence'],
        (value) => pulumi.decodeObjectList(value, AttestationEvidence.fromMap),
      ),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      policyAssignmentId: pulumi.decodeInput(
        map['policyAssignmentId'],
        pulumi.decodeString,
      ),
      policyDefinitionReferenceId: pulumi.decodeOptionalInput(
        map['policyDefinitionReferenceId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
