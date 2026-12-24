// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_destination.dart';
import 'notification_properties.dart';
import 'schedule_properties.dart';

/// {@template pulumi_costmanagement_scheduled_action_by_scope_args_doc}
/// The set of arguments for ScheduledActionByScope.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_scheduled_action_by_scope_args_doc}
class const ScheduledActionByScopeArgs({
  /// Scheduled action name.
  required final pulumi.Input<String> displayName,

  /// Destination format of the view data. This is optional.
  final pulumi.Input<FileDestination?>? fileDestination,

  /// Kind of the scheduled action.
  final pulumi.Input<dynamic>? kind,

  /// Scheduled action name.
  final pulumi.Input<String?>? name,

  /// Notification properties based on scheduled action kind.
  required final pulumi.Input<NotificationProperties> notification,

  /// Email address of the point of contact that should get the unsubscribe requests and notification emails.
  final pulumi.Input<String?>? notificationEmail,

  /// Schedule of the scheduled action.
  required final pulumi.Input<ScheduleProperties> schedule,

  /// For private scheduled action(Create or Update), scope will be empty.&lt;br /&gt; For shared scheduled action(Create or Update By Scope), Cost Management scope can be 'subscriptions/{subscriptionId}' for subscription scope, 'subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}' for resourceGroup scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}' for Billing Account scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/departments/{departmentId}' for Department scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/enrollmentAccounts/{enrollmentAccountId}' for EnrollmentAccount scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/billingProfiles/{billingProfileId}' for BillingProfile scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/invoiceSections/{invoiceSectionId}' for InvoiceSection scope, '/providers/Microsoft.CostManagement/externalBillingAccounts/{externalBillingAccountName}' for ExternalBillingAccount scope, and '/providers/Microsoft.CostManagement/externalSubscriptions/{externalSubscriptionName}' for ExternalSubscription scope.
  required final pulumi.Input<String> scope,

  /// Status of the scheduled action.
  required final pulumi.Input<dynamic> status,

  /// Cost analysis viewId used for scheduled action. For example, '/providers/Microsoft.CostManagement/views/swaggerExample'
  required final pulumi.Input<String> viewId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'fileDestination':
          ?pulumi.Input.mapOptionalInputValue<
            FileDestination,
            Map<String, dynamic>
          >(fileDestination, (value) => value.toMap()),
      'kind': ?kind,
      'name': ?name,
      'notification':
          pulumi.Input.mapInputValue<
            NotificationProperties,
            Map<String, dynamic>
          >(notification, (value) => value.toMap()),
      'notificationEmail': ?notificationEmail,
      'schedule':
          pulumi.Input.mapInputValue<ScheduleProperties, Map<String, dynamic>>(
            schedule,
            (value) => value.toMap(),
          ),
      'scope': scope,
      'status': status,
      'viewId': viewId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      fileDestination: pulumi.decodeOptionalObjectInput(
        map['fileDestination'],
        FileDestination.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notification: pulumi.decodeObjectInput(
        map['notification'],
        NotificationProperties.fromMap,
      ),
      notificationEmail: pulumi.decodeOptionalInput(
        map['notificationEmail'],
        pulumi.decodeString,
      ),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        ScheduleProperties.fromMap,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], (value) => value),
      viewId: pulumi.decodeInput(map['viewId'], pulumi.decodeString),
    );
  }
}
