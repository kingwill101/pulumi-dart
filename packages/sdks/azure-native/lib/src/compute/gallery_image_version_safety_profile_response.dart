// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_violation_response.dart';

/// This is the safety profile of the Gallery Image Version.
class const GalleryImageVersionSafetyProfileResponse({
  /// Indicates whether or not removing this Gallery Image Version from replicated regions is allowed.
  final pulumi.Input<bool?>? allowDeletionOfReplicatedLocations,

  /// Indicates whether or not the deletion is blocked for this Gallery Image Version if its End Of Life has not expired.
  final pulumi.Input<bool?>? blockDeletionBeforeEndOfLife,

  /// A list of Policy Violations that have been reported for this Gallery Image Version.
  required final pulumi.Input<List<PolicyViolationResponse>> policyViolations,

  /// Indicates whether this image has been reported as violating Microsoft's policies.
  required final pulumi.Input<bool> reportedForPolicyViolation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowDeletionOfReplicatedLocations': ?allowDeletionOfReplicatedLocations,
      'blockDeletionBeforeEndOfLife': ?blockDeletionBeforeEndOfLife,
      'policyViolations':
          pulumi.Input.mapInputValue<
            List<PolicyViolationResponse>,
            List<Map<String, dynamic>>
          >(
            policyViolations,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyViolationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reportedForPolicyViolation': reportedForPolicyViolation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowDeletionOfReplicatedLocations: pulumi.decodeOptionalInput(
        map['allowDeletionOfReplicatedLocations'],
        pulumi.decodeBool,
      ),
      blockDeletionBeforeEndOfLife: pulumi.decodeOptionalInput(
        map['blockDeletionBeforeEndOfLife'],
        pulumi.decodeBool,
      ),
      policyViolations: pulumi.decodeInput(
        map['policyViolations'],
        (value) =>
            pulumi.decodeObjectList(value, PolicyViolationResponse.fromMap),
      ),
      reportedForPolicyViolation: pulumi.decodeInput(
        map['reportedForPolicyViolation'],
        pulumi.decodeBool,
      ),
    );
  }
}
