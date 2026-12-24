// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_package_assignment_policy_approval_settings.dart';
import 'access_package_assignment_policy_assignment_review_settings.dart';
import 'access_package_assignment_policy_question.dart';
import 'access_package_assignment_policy_requestor_settings.dart';

/// {@template pulumi_index_access_package_assignment_policy_access_package_assignment_policy_args_doc}
/// The set of arguments for AccessPackageAssignmentPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_access_package_assignment_policy_access_package_assignment_policy_args_doc}
class const AccessPackageAssignmentPolicyArgs({
  /// The ID of the access package that will contain the policy.
  required final pulumi.Input<String> accessPackageId,

  /// An `approvalSettings` block to specify whether approvals are required and how they are obtained, as documented below.
  final pulumi.Input<AccessPackageAssignmentPolicyApprovalSettings?>?
  approvalSettings,

  /// An `assignmentReviewSettings` block, to specify whether assignment review is needed and how it is conducted, as documented below.
  final pulumi.Input<AccessPackageAssignmentPolicyAssignmentReviewSettings?>?
  assignmentReviewSettings,

  /// The description of the policy.
  required final pulumi.Input<String> description,

  /// The display name of the policy.
  required final pulumi.Input<String> displayName,

  /// How many days this assignment is valid for.
  final pulumi.Input<int?>? durationInDays,

  /// The date that this assignment expires, formatted as an RFC3339 date string in UTC(e.g. 2018-01-01T01:02:03Z).
  final pulumi.Input<String?>? expirationDate,

  /// Whether users will be able to request extension of their access to this package before their access expires.
  final pulumi.Input<bool?>? extensionEnabled,

  /// One or more `question` blocks for the requestor, as documented below.
  final pulumi.Input<List<AccessPackageAssignmentPolicyQuestion>?>? questions,

  /// A `requestorSettings` block to configure the users who can request access, as documented below.
  final pulumi.Input<AccessPackageAssignmentPolicyRequestorSettings?>?
  requestorSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPackageId': accessPackageId,
      'approvalSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPackageAssignmentPolicyApprovalSettings,
            Map<String, dynamic>
          >(approvalSettings, (value) => value.toMap()),
      'assignmentReviewSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPackageAssignmentPolicyAssignmentReviewSettings,
            Map<String, dynamic>
          >(assignmentReviewSettings, (value) => value.toMap()),
      'description': description,
      'displayName': displayName,
      'durationInDays': ?durationInDays,
      'expirationDate': ?expirationDate,
      'extensionEnabled': ?extensionEnabled,
      'questions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessPackageAssignmentPolicyQuestion>,
            List<Map<String, dynamic>>
          >(
            questions,
            (value) =>
                pulumi.Input.encodeList<
                  AccessPackageAssignmentPolicyQuestion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestorSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPackageAssignmentPolicyRequestorSettings,
            Map<String, dynamic>
          >(requestorSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPackageId: pulumi.decodeInput(
        map['accessPackageId'],
        pulumi.decodeString,
      ),
      approvalSettings: pulumi.decodeOptionalObjectInput(
        map['approvalSettings'],
        AccessPackageAssignmentPolicyApprovalSettings.fromMap,
      ),
      assignmentReviewSettings: pulumi.decodeOptionalObjectInput(
        map['assignmentReviewSettings'],
        AccessPackageAssignmentPolicyAssignmentReviewSettings.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      durationInDays: pulumi.decodeOptionalInput(
        map['durationInDays'],
        pulumi.decodeInt,
      ),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      extensionEnabled: pulumi.decodeOptionalInput(
        map['extensionEnabled'],
        pulumi.decodeBool,
      ),
      questions: pulumi.decodeOptionalInput(
        map['questions'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessPackageAssignmentPolicyQuestion.fromMap,
        ),
      ),
      requestorSettings: pulumi.decodeOptionalObjectInput(
        map['requestorSettings'],
        AccessPackageAssignmentPolicyRequestorSettings.fromMap,
      ),
    );
  }
}
