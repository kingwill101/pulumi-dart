// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_cspm_jfrog_offering_mdc_containers_image_assessment_response.dart';

/// The CSPM P1 for JFrog Artifactory offering
class const DefenderCspmJFrogOfferingResponse({
  /// The offering description.
  required final pulumi.Input<String> description,

  /// The Microsoft Defender Container image assessment configuration
  final pulumi.Input<
    DefenderCspmJFrogOfferingMdcContainersImageAssessmentResponse?
  >?
  mdcContainersImageAssessment,

  /// The type of the security offering.
  /// Expected value is 'DefenderCspmJFrog'.
  required final pulumi.Input<String> offeringType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'mdcContainersImageAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmJFrogOfferingMdcContainersImageAssessmentResponse,
            Map<String, dynamic>
          >(mdcContainersImageAssessment, (value) => value.toMap()),
      'offeringType': offeringType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      mdcContainersImageAssessment: pulumi.decodeOptionalObjectInput(
        map['mdcContainersImageAssessment'],
        DefenderCspmJFrogOfferingMdcContainersImageAssessmentResponse.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
    );
  }
}
