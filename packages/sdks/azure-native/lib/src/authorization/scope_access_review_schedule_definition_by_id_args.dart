// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_review_instance.dart';
import 'access_review_recurrence_range.dart';
import 'access_review_reviewer.dart';

/// {@template pulumi_authorization_scope_access_review_schedule_definition_by_id_args_doc}
/// The set of arguments for ScopeAccessReviewScheduleDefinitionById.
/// {@endtemplate}
/// {@macro pulumi_authorization_scope_access_review_schedule_definition_by_id_args_doc}
class const ScopeAccessReviewScheduleDefinitionByIdArgs({
  /// Flag to indicate whether auto-apply capability, to automatically change the target object access resource, is enabled. If not enabled, a user must, after the review completes, apply the access review.
  final pulumi.Input<bool?>? autoApplyDecisionsEnabled,

  /// This is the collection of backup reviewers.
  final pulumi.Input<List<AccessReviewReviewer>?>? backupReviewers,

  /// This specifies the behavior for the autoReview feature when an access review completes.
  final pulumi.Input<dynamic>? defaultDecision,

  /// Flag to indicate whether reviewers are required to provide a justification when reviewing access.
  final pulumi.Input<bool?>? defaultDecisionEnabled,

  /// The description provided by the access review creator and visible to admins.
  final pulumi.Input<String?>? descriptionForAdmins,

  /// The description provided by the access review creator to be shown to reviewers.
  final pulumi.Input<String?>? descriptionForReviewers,

  /// The display name for the schedule definition.
  final pulumi.Input<String?>? displayName,

  /// This is used to indicate the resource id(s) to exclude
  final pulumi.Input<String?>? excludeResourceId,

  /// This is used to indicate the role definition id(s) to exclude
  final pulumi.Input<String?>? excludeRoleDefinitionId,

  /// Flag to indicate whether to expand nested memberships or not.
  final pulumi.Input<bool?>? expandNestedMemberships,

  /// Duration users are inactive for. The value should be in ISO  8601 format (http://en.wikipedia.org/wiki/ISO_8601#Durations).This code can be used to convert TimeSpan to a valid interval string: XmlConvert.ToString(new TimeSpan(hours, minutes, seconds))
  final pulumi.Input<String?>? inactiveDuration,

  /// Flag to indicate whether to expand nested memberships or not.
  final pulumi.Input<bool?>? includeAccessBelowResource,

  /// Flag to indicate whether to expand nested memberships or not.
  final pulumi.Input<bool?>? includeInheritedAccess,

  /// The duration in days for an instance.
  final pulumi.Input<int?>? instanceDurationInDays,

  /// This is the collection of instances returned when one does an expand on it.
  final pulumi.Input<List<AccessReviewInstance>?>? instances,

  /// The interval for recurrence. For a quarterly review, the interval is 3 for type : absoluteMonthly.
  final pulumi.Input<int?>? interval,

  /// Flag to indicate whether the reviewer is required to pass justification when recording a decision.
  final pulumi.Input<bool?>? justificationRequiredOnApproval,

  /// Flag to indicate whether sending mails to reviewers and the review creator is enabled.
  final pulumi.Input<bool?>? mailNotificationsEnabled,

  /// Access Review schedule definition recurrence range.
  final pulumi.Input<AccessReviewRecurrenceRange?>? range,

  /// Recommendations for access reviews are calculated by looking back at 30 days of data(w.r.t the start date of the review) by default. However, in some scenarios, customers want to change how far back to look at and want to configure 60 days, 90 days, etc. instead. This setting allows customers to configure this duration. The value should be in ISO  8601 format (http://en.wikipedia.org/wiki/ISO_8601#Durations).This code can be used to convert TimeSpan to a valid interval string: XmlConvert.ToString(new TimeSpan(hours, minutes, seconds))
  final pulumi.Input<String?>? recommendationLookBackDuration,

  /// Flag to indicate whether showing recommendations to reviewers is enabled.
  final pulumi.Input<bool?>? recommendationsEnabled,

  /// Flag to indicate whether sending reminder emails to reviewers are enabled.
  final pulumi.Input<bool?>? reminderNotificationsEnabled,

  /// This is the collection of reviewers.
  final pulumi.Input<List<AccessReviewReviewer>?>? reviewers,

  /// The id of the access review schedule definition.
  final pulumi.Input<String?>? scheduleDefinitionId,

  /// The scope of the resource.
  required final pulumi.Input<String> scope,

  /// The recurrence type : weekly, monthly, etc.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoApplyDecisionsEnabled': ?autoApplyDecisionsEnabled,
      'backupReviewers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessReviewReviewer>,
            List<Map<String, dynamic>>
          >(
            backupReviewers,
            (value) =>
                pulumi.Input.encodeList<
                  AccessReviewReviewer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultDecision': ?defaultDecision,
      'defaultDecisionEnabled': ?defaultDecisionEnabled,
      'descriptionForAdmins': ?descriptionForAdmins,
      'descriptionForReviewers': ?descriptionForReviewers,
      'displayName': ?displayName,
      'excludeResourceId': ?excludeResourceId,
      'excludeRoleDefinitionId': ?excludeRoleDefinitionId,
      'expandNestedMemberships': ?expandNestedMemberships,
      'inactiveDuration': ?inactiveDuration,
      'includeAccessBelowResource': ?includeAccessBelowResource,
      'includeInheritedAccess': ?includeInheritedAccess,
      'instanceDurationInDays': ?instanceDurationInDays,
      'instances':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessReviewInstance>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  AccessReviewInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'interval': ?interval,
      'justificationRequiredOnApproval': ?justificationRequiredOnApproval,
      'mailNotificationsEnabled': ?mailNotificationsEnabled,
      'range':
          ?pulumi.Input.mapOptionalInputValue<
            AccessReviewRecurrenceRange,
            Map<String, dynamic>
          >(range, (value) => value.toMap()),
      'recommendationLookBackDuration': ?recommendationLookBackDuration,
      'recommendationsEnabled': ?recommendationsEnabled,
      'reminderNotificationsEnabled': ?reminderNotificationsEnabled,
      'reviewers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessReviewReviewer>,
            List<Map<String, dynamic>>
          >(
            reviewers,
            (value) =>
                pulumi.Input.encodeList<
                  AccessReviewReviewer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scheduleDefinitionId': ?scheduleDefinitionId,
      'scope': scope,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoApplyDecisionsEnabled: pulumi.decodeOptionalInput(
        map['autoApplyDecisionsEnabled'],
        pulumi.decodeBool,
      ),
      backupReviewers: pulumi.decodeOptionalInput(
        map['backupReviewers'],
        (value) => pulumi.decodeObjectList(value, AccessReviewReviewer.fromMap),
      ),
      defaultDecision: pulumi.decodeOptionalInput(
        map['defaultDecision'],
        (value) => value,
      ),
      defaultDecisionEnabled: pulumi.decodeOptionalInput(
        map['defaultDecisionEnabled'],
        pulumi.decodeBool,
      ),
      descriptionForAdmins: pulumi.decodeOptionalInput(
        map['descriptionForAdmins'],
        pulumi.decodeString,
      ),
      descriptionForReviewers: pulumi.decodeOptionalInput(
        map['descriptionForReviewers'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      excludeResourceId: pulumi.decodeOptionalInput(
        map['excludeResourceId'],
        pulumi.decodeString,
      ),
      excludeRoleDefinitionId: pulumi.decodeOptionalInput(
        map['excludeRoleDefinitionId'],
        pulumi.decodeString,
      ),
      expandNestedMemberships: pulumi.decodeOptionalInput(
        map['expandNestedMemberships'],
        pulumi.decodeBool,
      ),
      inactiveDuration: pulumi.decodeOptionalInput(
        map['inactiveDuration'],
        pulumi.decodeString,
      ),
      includeAccessBelowResource: pulumi.decodeOptionalInput(
        map['includeAccessBelowResource'],
        pulumi.decodeBool,
      ),
      includeInheritedAccess: pulumi.decodeOptionalInput(
        map['includeInheritedAccess'],
        pulumi.decodeBool,
      ),
      instanceDurationInDays: pulumi.decodeOptionalInput(
        map['instanceDurationInDays'],
        pulumi.decodeInt,
      ),
      instances: pulumi.decodeOptionalInput(
        map['instances'],
        (value) => pulumi.decodeObjectList(value, AccessReviewInstance.fromMap),
      ),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      justificationRequiredOnApproval: pulumi.decodeOptionalInput(
        map['justificationRequiredOnApproval'],
        pulumi.decodeBool,
      ),
      mailNotificationsEnabled: pulumi.decodeOptionalInput(
        map['mailNotificationsEnabled'],
        pulumi.decodeBool,
      ),
      range: pulumi.decodeOptionalObjectInput(
        map['range'],
        AccessReviewRecurrenceRange.fromMap,
      ),
      recommendationLookBackDuration: pulumi.decodeOptionalInput(
        map['recommendationLookBackDuration'],
        pulumi.decodeString,
      ),
      recommendationsEnabled: pulumi.decodeOptionalInput(
        map['recommendationsEnabled'],
        pulumi.decodeBool,
      ),
      reminderNotificationsEnabled: pulumi.decodeOptionalInput(
        map['reminderNotificationsEnabled'],
        pulumi.decodeBool,
      ),
      reviewers: pulumi.decodeOptionalInput(
        map['reviewers'],
        (value) => pulumi.decodeObjectList(value, AccessReviewReviewer.fromMap),
      ),
      scheduleDefinitionId: pulumi.decodeOptionalInput(
        map['scheduleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
