// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestation_evidence_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAttestationAtResourceGroup.
class const GetAttestationAtResourceGroupResult({
  /// The time the evidence was assessed
  final String? assessmentDate,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Comments describing why this attestation was created.
  final String? comments,

  /// The compliance state that should be set on the resource.
  final String? complianceState,

  /// The evidence supporting the compliance state set in this attestation.
  final List<AttestationEvidenceResponse>? evidence,

  /// The time the compliance state should expire.
  final String? expiresOn,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The time the compliance state was last changed in this attestation.
  final String? lastComplianceStateChangeAt,

  /// Additional metadata for this attestation
  final dynamic metadata,

  /// The name of the resource
  final String? name,

  /// The person responsible for setting the state of the resource. This value is typically an Azure Active Directory object ID.
  final String? owner,

  /// The resource ID of the policy assignment that the attestation is setting the state for.
  final String? policyAssignmentId,

  /// The policy definition reference ID from a policy set definition that the attestation is setting the state for. If the policy assignment assigns a policy set definition the attestation can choose a definition within the set definition with this property or omit this and set the state for the entire set definition.
  final String? policyDefinitionReferenceId,

  /// The status of the attestation.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentDate': ?assessmentDate,
      'azureApiVersion': ?azureApiVersion,
      'comments': ?comments,
      'complianceState': ?complianceState,
      'evidence': ?switch (evidence) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AttestationEvidenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'expiresOn': ?expiresOn,
      'id': ?id,
      'lastComplianceStateChangeAt': ?lastComplianceStateChangeAt,
      'metadata': ?metadata,
      'name': ?name,
      'owner': ?owner,
      'policyAssignmentId': ?policyAssignmentId,
      'policyDefinitionReferenceId': ?policyDefinitionReferenceId,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentDate: pulumi.decodeOptional(
        map['assessmentDate'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      comments: pulumi.decodeOptional(map['comments'], pulumi.decodeString),
      complianceState: pulumi.decodeOptional(
        map['complianceState'],
        pulumi.decodeString,
      ),
      evidence: pulumi.decodeOptional(
        map['evidence'],
        (value) =>
            pulumi.decodeObjectList(value, AttestationEvidenceResponse.fromMap),
      ),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastComplianceStateChangeAt: pulumi.decodeOptional(
        map['lastComplianceStateChangeAt'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptional(map['metadata'], (value) => value),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      policyAssignmentId: pulumi.decodeOptional(
        map['policyAssignmentId'],
        pulumi.decodeString,
      ),
      policyDefinitionReferenceId: pulumi.decodeOptional(
        map['policyDefinitionReferenceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
