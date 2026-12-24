// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyClusterAdmissionRule({
  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> cluster,

  /// The action when a pod creation is denied by the admission rule.
  /// Possible values are: `ENFORCED_BLOCK_AND_AUDIT_LOG`, `DRYRUN_AUDIT_LOG_ONLY`.
  required final pulumi.Input<String> enforcementMode,

  /// How this admission rule will be evaluated.
  /// Possible values are: `ALWAYS_ALLOW`, `REQUIRE_ATTESTATION`, `ALWAYS_DENY`.
  required final pulumi.Input<String> evaluationMode,

  /// The resource names of the attestors that must attest to a
  /// container image. If the attestor is in a different project from the
  /// policy, it should be specified in the format `projects/*/attestors/*`.
  /// Each attestor must exist before a policy can reference it. To add an
  /// attestor to a policy the principal issuing the policy change
  /// request must be able to read the attestor resource.
  /// Note: this field must be non-empty when the evaluationMode field
  /// specifies REQUIRE_ATTESTATION, otherwise it must be empty.
  final pulumi.Input<List<String>?>? requireAttestationsBies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cluster': cluster,
      'enforcementMode': enforcementMode,
      'evaluationMode': evaluationMode,
      'requireAttestationsBies': ?requireAttestationsBies,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      enforcementMode: pulumi.decodeInput(
        map['enforcementMode'],
        pulumi.decodeString,
      ),
      evaluationMode: pulumi.decodeInput(
        map['evaluationMode'],
        pulumi.decodeString,
      ),
      requireAttestationsBies: pulumi.decodeOptionalInput(
        map['requireAttestationsBies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
