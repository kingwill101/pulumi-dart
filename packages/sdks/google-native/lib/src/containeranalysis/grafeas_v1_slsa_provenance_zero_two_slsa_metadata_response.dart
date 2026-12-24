// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grafeas_v1_slsa_provenance_zero_two_slsa_completeness_response.dart';

/// Other properties of the build.
class const GrafeasV1SlsaProvenanceZeroTwoSlsaMetadataResponse({
  required final pulumi.Input<String> buildFinishedOn,
  required final pulumi.Input<String> buildInvocationId,
  required final pulumi.Input<String> buildStartedOn,
  required final pulumi.Input<
    GrafeasV1SlsaProvenanceZeroTwoSlsaCompletenessResponse
  >
  completeness,
  required final pulumi.Input<bool> reproducible,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildFinishedOn': buildFinishedOn,
      'buildInvocationId': buildInvocationId,
      'buildStartedOn': buildStartedOn,
      'completeness':
          pulumi.Input.mapInputValue<
            GrafeasV1SlsaProvenanceZeroTwoSlsaCompletenessResponse,
            Map<String, dynamic>
          >(completeness, (value) => value.toMap()),
      'reproducible': reproducible,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildFinishedOn: pulumi.decodeInput(
        map['buildFinishedOn'],
        pulumi.decodeString,
      ),
      buildInvocationId: pulumi.decodeInput(
        map['buildInvocationId'],
        pulumi.decodeString,
      ),
      buildStartedOn: pulumi.decodeInput(
        map['buildStartedOn'],
        pulumi.decodeString,
      ),
      completeness: pulumi.decodeObjectInput(
        map['completeness'],
        GrafeasV1SlsaProvenanceZeroTwoSlsaCompletenessResponse.fromMap,
      ),
      reproducible: pulumi.decodeInput(map['reproducible'], pulumi.decodeBool),
    );
  }
}
