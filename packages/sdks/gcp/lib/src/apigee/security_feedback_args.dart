// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_feedback_feedback_context.dart';

/// {@template pulumi_apigee_security_feedback_security_feedback_args_doc}
/// The set of arguments for SecurityFeedback.
/// {@endtemplate}
/// {@macro pulumi_apigee_security_feedback_security_feedback_args_doc}
class const SecurityFeedbackArgs({
  /// Optional text the user can provide for additional, unstructured context.
  final pulumi.Input<String?>? comment,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name of the feedback.
  final pulumi.Input<String?>? displayName,

  /// One or more attribute/value pairs for constraining the feedback.
  /// Structure is documented below.
  required final pulumi.Input<List<SecurityFeedbackFeedbackContext>>
  feedbackContexts,

  /// Resource ID of the security feedback.
  required final pulumi.Input<String> feedbackId,

  /// The type of feedback being submitted.
  /// Possible values are: `EXCLUDED_DETECTION`.
  required final pulumi.Input<String> feedbackType,

  /// The Apigee Organization associated with the Apigee Security Feedback,
  /// in the format `organizations/{{org_name}}`.
  required final pulumi.Input<String> orgId,

  /// The reason for the feedback.
  /// Possible values are: `INTERNAL_SYSTEM`, `NON_RISK_CLIENT`, `NAT`, `PENETRATION_TEST`, `OTHER`.
  final pulumi.Input<String?>? reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'feedbackContexts':
          pulumi.Input.mapInputValue<
            List<SecurityFeedbackFeedbackContext>,
            List<Map<String, dynamic>>
          >(
            feedbackContexts,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityFeedbackFeedbackContext,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'feedbackId': feedbackId,
      'feedbackType': feedbackType,
      'orgId': orgId,
      'reason': ?reason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      feedbackContexts: pulumi.decodeInput(
        map['feedbackContexts'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityFeedbackFeedbackContext.fromMap,
        ),
      ),
      feedbackId: pulumi.decodeInput(map['feedbackId'], pulumi.decodeString),
      feedbackType: pulumi.decodeInput(
        map['feedbackType'],
        pulumi.decodeString,
      ),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
    );
  }
}
