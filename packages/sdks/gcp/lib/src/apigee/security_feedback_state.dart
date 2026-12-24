// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_feedback_feedback_context.dart';

/// Input properties used for looking up and filtering SecurityFeedback resources.
class const SecurityFeedbackState({
  /// Optional text the user can provide for additional, unstructured context.
  final pulumi.Input<String?>? comment,

  /// The time when this specific feedback id was created.
  final pulumi.Input<String?>? createTime,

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
  final pulumi.Input<List<SecurityFeedbackFeedbackContext>?>? feedbackContexts,

  /// Resource ID of the security feedback.
  final pulumi.Input<String?>? feedbackId,

  /// The type of feedback being submitted.
  /// Possible values are: `EXCLUDED_DETECTION`.
  final pulumi.Input<String?>? feedbackType,

  /// Name of the security feedback resource,
  /// in the format `organizations/{{org_name}}/securityFeedback/{{feedback_id}}`.
  final pulumi.Input<String?>? name,

  /// The Apigee Organization associated with the Apigee Security Feedback,
  /// in the format `organizations/{{org_name}}`.
  final pulumi.Input<String?>? orgId,

  /// The reason for the feedback.
  /// Possible values are: `INTERNAL_SYSTEM`, `NON_RISK_CLIENT`, `NAT`, `PENETRATION_TEST`, `OTHER`.
  final pulumi.Input<String?>? reason,

  /// The time when this specific feedback id was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'feedbackContexts':
          ?pulumi.Input.mapOptionalInputValue<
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
      'feedbackId': ?feedbackId,
      'feedbackType': ?feedbackType,
      'name': ?name,
      'orgId': ?orgId,
      'reason': ?reason,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      feedbackContexts: pulumi.decodeOptionalInput(
        map['feedbackContexts'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityFeedbackFeedbackContext.fromMap,
        ),
      ),
      feedbackId: pulumi.decodeOptionalInput(
        map['feedbackId'],
        pulumi.decodeString,
      ),
      feedbackType: pulumi.decodeOptionalInput(
        map['feedbackType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeOptionalInput(map['orgId'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
