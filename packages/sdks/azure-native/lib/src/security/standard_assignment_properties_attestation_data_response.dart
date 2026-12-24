// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assigned_assessment_item_response.dart';
import 'attestation_evidence_response.dart';

/// Additional data about assignment that has Attest effect
class const StandardAssignmentPropertiesAttestationDataResponse({
  /// Component item with key as applied to this standard assignment over the given scope
  final pulumi.Input<AssignedAssessmentItemResponse?>? assignedAssessment,

  /// Attestation compliance date
  required final pulumi.Input<String> complianceDate,

  /// Attest category of this assignment
  final pulumi.Input<String?>? complianceState,

  /// Array of links to attestation evidence
  final pulumi.Input<List<AttestationEvidenceResponse>?>? evidence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            AssignedAssessmentItemResponse,
            Map<String, dynamic>
          >(assignedAssessment, (value) => value.toMap()),
      'complianceDate': complianceDate,
      'complianceState': ?complianceState,
      'evidence':
          ?pulumi.Input.mapOptionalInputValue<
            List<AttestationEvidenceResponse>,
            List<Map<String, dynamic>>
          >(
            evidence,
            (value) =>
                pulumi.Input.encodeList<
                  AttestationEvidenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedAssessment: pulumi.decodeOptionalObjectInput(
        map['assignedAssessment'],
        AssignedAssessmentItemResponse.fromMap,
      ),
      complianceDate: pulumi.decodeInput(
        map['complianceDate'],
        pulumi.decodeString,
      ),
      complianceState: pulumi.decodeOptionalInput(
        map['complianceState'],
        pulumi.decodeString,
      ),
      evidence: pulumi.decodeOptionalInput(
        map['evidence'],
        (value) =>
            pulumi.decodeObjectList(value, AttestationEvidenceResponse.fromMap),
      ),
    );
  }
}
