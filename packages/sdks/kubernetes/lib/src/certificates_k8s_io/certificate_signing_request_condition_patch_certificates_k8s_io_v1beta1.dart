// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateSigningRequestConditionPatchCertificatesK8sIoV1beta1({
  /// lastTransitionTime is the time the condition last transitioned from one status to another. If unset, when a new condition type is added or an existing condition's status is changed, the server defaults this to the current time.
  final pulumi.Input<String?>? lastTransitionTime,

  /// timestamp for the last update to this condition
  final pulumi.Input<String?>? lastUpdateTime,

  /// human readable message with details about the request state
  final pulumi.Input<String?>? message,

  /// brief reason for the request state
  final pulumi.Input<String?>? reason,

  /// Status of the condition, one of True, False, Unknown. Approved, Denied, and Failed conditions may not be "False" or "Unknown". Defaults to "True". If unset, should be treated as "True".
  final pulumi.Input<String?>? status,

  /// request approval state, currently Approved or Denied.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastTransitionTime': ?lastTransitionTime,
      'lastUpdateTime': ?lastUpdateTime,
      'message': ?message,
      'reason': ?reason,
      'status': ?status,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastTransitionTime: pulumi.decodeOptionalInput(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      lastUpdateTime: pulumi.decodeOptionalInput(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
