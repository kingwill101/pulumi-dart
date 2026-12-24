// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'justification_response.dart';
import 'related_url_response.dart';
import 'remediation_response.dart';

/// Assessment provides all information that is related to a single vulnerability for this product.
class const AssessmentResponse({
  /// Holds the MITRE standard Common Vulnerabilities and Exposures (CVE) tracking number for the vulnerability. Deprecated: Use vulnerability_id instead to denote CVEs.
  required final pulumi.Input<String> cve,

  /// Contains information about the impact of this vulnerability, this will change with time.
  required final pulumi.Input<List<String>> impacts,

  /// Justification provides the justification when the state of the assessment if NOT_AFFECTED.
  required final pulumi.Input<JustificationResponse> justification,

  /// A detailed description of this Vex.
  required final pulumi.Input<String> longDescription,

  /// Holds a list of references associated with this vulnerability item and assessment. These uris have additional information about the vulnerability and the assessment itself. E.g. Link to a document which details how this assessment concluded the state of this vulnerability.
  required final pulumi.Input<List<RelatedUrlResponse>> relatedUris,

  /// Specifies details on how to handle (and presumably, fix) a vulnerability.
  required final pulumi.Input<List<RemediationResponse>> remediations,

  /// A one sentence description of this Vex.
  required final pulumi.Input<String> shortDescription,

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
            JustificationResponse,
            Map<String, dynamic>
          >(justification, (value) => value.toMap()),
      'longDescription': longDescription,
      'relatedUris':
          pulumi.Input.mapInputValue<
            List<RelatedUrlResponse>,
            List<Map<String, dynamic>>
          >(
            relatedUris,
            (value) =>
                pulumi.Input.encodeList<
                  RelatedUrlResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'remediations':
          pulumi.Input.mapInputValue<
            List<RemediationResponse>,
            List<Map<String, dynamic>>
          >(
            remediations,
            (value) =>
                pulumi.Input.encodeList<
                  RemediationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'shortDescription': shortDescription,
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
        JustificationResponse.fromMap,
      ),
      longDescription: pulumi.decodeInput(
        map['longDescription'],
        pulumi.decodeString,
      ),
      relatedUris: pulumi.decodeInput(
        map['relatedUris'],
        (value) => pulumi.decodeObjectList(value, RelatedUrlResponse.fromMap),
      ),
      remediations: pulumi.decodeInput(
        map['remediations'],
        (value) => pulumi.decodeObjectList(value, RemediationResponse.fromMap),
      ),
      shortDescription: pulumi.decodeInput(
        map['shortDescription'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      vulnerabilityId: pulumi.decodeInput(
        map['vulnerabilityId'],
        pulumi.decodeString,
      ),
    );
  }
}
