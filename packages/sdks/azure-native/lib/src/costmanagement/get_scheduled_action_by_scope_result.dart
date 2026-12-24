// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_destination_response.dart';
import 'notification_properties_response.dart';
import 'schedule_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getScheduledActionByScope.
class const GetScheduledActionByScopeResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Scheduled action name.
  final String? displayName,

  /// Resource Etag. For update calls, eTag is optional and can be specified to achieve optimistic concurrency. Fetch the resource's eTag by doing a 'GET' call first and then including the latest eTag as part of the request body or 'If-Match' header while performing the update. For create calls, eTag is not required.
  final String? eTag,

  /// Destination format of the view data. This is optional.
  final FileDestinationResponse? fileDestination,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Kind of the scheduled action.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// Notification properties based on scheduled action kind.
  final NotificationPropertiesResponse? notification,

  /// Email address of the point of contact that should get the unsubscribe requests and notification emails.
  final String? notificationEmail,

  /// Schedule of the scheduled action.
  final SchedulePropertiesResponse? schedule,

  /// For private scheduled action(Create or Update), scope will be empty.&lt;br /&gt; For shared scheduled action(Create or Update By Scope), Cost Management scope can be 'subscriptions/{subscriptionId}' for subscription scope, 'subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}' for resourceGroup scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}' for Billing Account scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/departments/{departmentId}' for Department scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/enrollmentAccounts/{enrollmentAccountId}' for EnrollmentAccount scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/billingProfiles/{billingProfileId}' for BillingProfile scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/invoiceSections/{invoiceSectionId}' for InvoiceSection scope, '/providers/Microsoft.CostManagement/externalBillingAccounts/{externalBillingAccountName}' for ExternalBillingAccount scope, and '/providers/Microsoft.CostManagement/externalSubscriptions/{externalSubscriptionName}' for ExternalSubscription scope.
  final String? scope,

  /// Status of the scheduled action.
  final String? status,

  /// Kind of the scheduled action.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Cost analysis viewId used for scheduled action. For example, '/providers/Microsoft.CostManagement/views/swaggerExample'
  final String? viewId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'displayName': ?displayName,
      'eTag': ?eTag,
      'fileDestination': ?fileDestination?.toMap(),
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'notification': ?notification?.toMap(),
      'notificationEmail': ?notificationEmail,
      'schedule': ?schedule?.toMap(),
      'scope': ?scope,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'viewId': ?viewId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      fileDestination: pulumi.decodeNullableObject(
        map['fileDestination'],
        FileDestinationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notification: pulumi.decodeNullableObject(
        map['notification'],
        NotificationPropertiesResponse.fromMap,
      ),
      notificationEmail: pulumi.decodeOptional(
        map['notificationEmail'],
        pulumi.decodeString,
      ),
      schedule: pulumi.decodeNullableObject(
        map['schedule'],
        SchedulePropertiesResponse.fromMap,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      viewId: pulumi.decodeOptional(map['viewId'], pulumi.decodeString),
    );
  }
}
