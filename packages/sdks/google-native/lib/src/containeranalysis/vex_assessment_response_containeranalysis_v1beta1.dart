// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'justification_response_containeranalysis_v1beta1.dart';
import 'related_url_response_containeranalysis_v1beta1.dart';
import 'remediation_response_containeranalysis_v1beta1.dart';

/// VexAssessment provides all publisher provided Vex information that is related to this vulnerability.
class const VexAssessmentResponseContaineranalysisV1beta1({
  /// Holds the MITRE standard Common Vulnerabilities and Exposures (CVE) tracking number for the vulnerability. Deprecated: Use vulnerability_id instead to denote CVEs.
  required final pulumi.Input<String> cve,

  /// Contains information about the impact of this vulnerability, this will change with time.
  required final pulumi.Input<List<String>> impacts,

  /// Justification provides the justification when the state of the assessment if NOT_AFFECTED.
  required final pulumi.Input<JustificationResponseContaineranalysisV1beta1>
  justification,

  /// The VulnerabilityAssessment note from which this VexAssessment was generated. This will be of the form: `projects/[PROJECT_ID]/notes/[NOTE_ID]`.
  required final pulumi.Input<String> noteName,

  /// Holds a list of references associated with this vulnerability item and assessment.
  required final pulumi.Input<List<RelatedUrlResponseContaineranalysisV1beta1>>
  relatedUris,

  /// Specifies details on how to handle (and presumably, fix) a vulnerability.
  required final pulumi.Input<List<RemediationResponseContaineranalysisV1beta1>>
  remediations,

  /// Provides the state of this Vulnerability assessment.
  required final pulumi.Input<String> state,

  /// The vulnerability identifier for this Assessment. Will hold one of common identifiers e.g. CVE, GHSA etc.
  required final pulumi.Input<String> vulnerabilityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cve': cve,
      'impacts': impacts,
      'justification':
          pulumi.Input.mapInputValue<
            JustificationResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(justification, (value) => value.toMap()),
      'noteName': noteName,
      'relatedUris':
          pulumi.Input.mapInputValue<
            List<RelatedUrlResponseContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            relatedUris,
            (value) =>
                pulumi.Input.encodeList<
                  RelatedUrlResponseContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'remediations':
          pulumi.Input.mapInputValue<
            List<RemediationResponseContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            remediations,
            (value) =>
                pulumi.Input.encodeList<
                  RemediationResponseContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': state,
      'vulnerabilityId': vulnerabilityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cve: pulumi.decodeInput(map['cve'], pulumi.decodeString),
      impacts: pulumi.decodeInput(
        map['impacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      justification: pulumi.decodeObjectInput(
        map['justification'],
        JustificationResponseContaineranalysisV1beta1.fromMap,
      ),
      noteName: pulumi.decodeInput(map['noteName'], pulumi.decodeString),
      relatedUris: pulumi.decodeInput(
        map['relatedUris'],
        (value) => pulumi.decodeObjectList(
          value,
          RelatedUrlResponseContaineranalysisV1beta1.fromMap,
        ),
      ),
      remediations: pulumi.decodeInput(
        map['remediations'],
        (value) => pulumi.decodeObjectList(
          value,
          RemediationResponseContaineranalysisV1beta1.fromMap,
        ),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      vulnerabilityId: pulumi.decodeInput(
        map['vulnerabilityId'],
        pulumi.decodeString,
      ),
    );
  }
}
