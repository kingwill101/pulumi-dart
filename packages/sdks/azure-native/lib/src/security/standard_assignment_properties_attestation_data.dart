// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assigned_assessment_item.dart';
import 'attestation_evidence.dart';

/// Additional data about assignment that has Attest effect
class const StandardAssignmentPropertiesAttestationData({
  /// Component item with key as applied to this standard assignment over the given scope
  final pulumi.Input<AssignedAssessmentItem?>? assignedAssessment,

  /// Attest category of this assignment
  final pulumi.Input<dynamic>? complianceState,

  /// Array of links to attestation evidence
  final pulumi.Input<List<AttestationEvidence>?>? evidence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            AssignedAssessmentItem,
            Map<String, dynamic>
          >(assignedAssessment, (value) => value.toMap()),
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedAssessment: pulumi.decodeOptionalObjectInput(
        map['assignedAssessment'],
        AssignedAssessmentItem.fromMap,
      ),
      complianceState: pulumi.decodeOptionalInput(
        map['complianceState'],
        (value) => value,
      ),
      evidence: pulumi.decodeOptionalInput(
        map['evidence'],
        (value) => pulumi.decodeObjectList(value, AttestationEvidence.fromMap),
      ),
    );
  }
}
