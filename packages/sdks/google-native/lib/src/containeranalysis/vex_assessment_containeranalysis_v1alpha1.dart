// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'justification_containeranalysis_v1alpha1.dart';
import 'remediation_containeranalysis_v1alpha1.dart';
import 'uri.dart';
import 'vex_assessment_state_containeranalysis_v1alpha1.dart';

/// VexAssessment provides all publisher provided Vex information that is related to this vulnerability.
class const VexAssessmentContaineranalysisV1alpha1({
  /// Holds the MITRE standard Common Vulnerabilities and Exposures (CVE) tracking number for the vulnerability.
  final pulumi.Input<String?>? cve,

  /// Contains information about the impact of this vulnerability, this will change with time.
  final pulumi.Input<List<String>?>? impacts,

  /// Justification provides the justification when the state of the assessment if NOT_AFFECTED.
  final pulumi.Input<JustificationContaineranalysisV1alpha1?>? justification,

  /// The VulnerabilityAssessment note from which this VexAssessment was generated. This will be of the form: `projects/[PROJECT_ID]/notes/[NOTE_ID]`.
  final pulumi.Input<String?>? noteName,

  /// Holds a list of references associated with this vulnerability item and assessment. These uris have additional information about the vulnerability and the assessment itself. E.g. Link to a document which details how this assessment concluded the state of this vulnerability.
  final pulumi.Input<List<URI>?>? relatedUris,

  /// Specifies details on how to handle (and presumably, fix) a vulnerability.
  final pulumi.Input<List<RemediationContaineranalysisV1alpha1>?>? remediations,

  /// Provides the state of this Vulnerability assessment.
  final pulumi.Input<VexAssessmentStateContaineranalysisV1alpha1?>? state,

  /// The vulnerability identifier for this Assessment. Will hold one of common identifiers e.g. CVE, GHSA etc.
  final pulumi.Input<String?>? vulnerabilityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cve': ?cve,
      'impacts': ?impacts,
      'justification':
          ?pulumi.Input.mapOptionalInputValue<
            JustificationContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(justification, (value) => value.toMap()),
      'noteName': ?noteName,
      'relatedUris':
          ?pulumi.Input.mapOptionalInputValue<
            List<URI>,
            List<Map<String, dynamic>>
          >(
            relatedUris,
            (value) => pulumi.Input.encodeList<URI, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'remediations':
          ?pulumi.Input.mapOptionalInputValue<
            List<RemediationContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            remediations,
            (value) =>
                pulumi.Input.encodeList<
                  RemediationContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            VexAssessmentStateContaineranalysisV1alpha1,
            String
          >(state, (value) => value.wireValue),
      'vulnerabilityId': ?vulnerabilityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cve: pulumi.decodeOptionalInput(map['cve'], pulumi.decodeString),
      impacts: pulumi.decodeOptionalInput(
        map['impacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      justification: pulumi.decodeOptionalObjectInput(
        map['justification'],
        JustificationContaineranalysisV1alpha1.fromMap,
      ),
      noteName: pulumi.decodeOptionalInput(
        map['noteName'],
        pulumi.decodeString,
      ),
      relatedUris: pulumi.decodeOptionalInput(
        map['relatedUris'],
        (value) => pulumi.decodeObjectList(value, URI.fromMap),
      ),
      remediations: pulumi.decodeOptionalInput(
        map['remediations'],
        (value) => pulumi.decodeObjectList(
          value,
          RemediationContaineranalysisV1alpha1.fromMap,
        ),
      ),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        VexAssessmentStateContaineranalysisV1alpha1.fromValue,
      ),
      vulnerabilityId: pulumi.decodeOptionalInput(
        map['vulnerabilityId'],
        pulumi.decodeString,
      ),
    );
  }
}
