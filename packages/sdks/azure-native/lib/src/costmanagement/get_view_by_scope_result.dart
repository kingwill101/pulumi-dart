// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kpi_properties_response.dart';
import 'pivot_properties_response.dart';
import 'report_config_dataset_response.dart';
import 'report_config_time_period_response.dart';

/// Result data returned by getViewByScope.
class const GetViewByScopeResult({
  /// Show costs accumulated over time.
  final String? accumulated,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Chart type of the main view in Cost Analysis. Required.
  final String? chart,

  /// Date the user created this view.
  final String? createdOn,

  /// Currency of the current view.
  final String? currency,

  /// Has definition for data in this report config.
  final ReportConfigDatasetResponse? dataSet,

  /// Date range of the current view.
  final String? dateRange,

  /// User input name of the view. Required.
  final String? displayName,

  /// eTag of the resource. To handle concurrent update scenario, this field will be used to determine whether the user is updating the latest version or not.
  final String? eTag,

  /// Resource Id.
  final String? id,

  /// If true, report includes monetary commitment.
  final bool? includeMonetaryCommitment,

  /// List of KPIs to show in Cost Analysis UI.
  final List<KpiPropertiesResponse>? kpis,

  /// Metric to use when displaying costs.
  final String? metric,

  /// Date when the user last modified this view.
  final String? modifiedOn,

  /// Resource name.
  final String? name,

  /// Configuration of 3 sub-views in the Cost Analysis UI.
  final List<PivotPropertiesResponse>? pivots,

  /// Cost Management scope to save the view on. This includes 'subscriptions/{subscriptionId}' for subscription scope, 'subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}' for resourceGroup scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}' for Billing Account scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/departments/{departmentId}' for Department scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/enrollmentAccounts/{enrollmentAccountId}' for EnrollmentAccount scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/billingProfiles/{billingProfileId}' for BillingProfile scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/invoiceSections/{invoiceSectionId}' for InvoiceSection scope, 'providers/Microsoft.Management/managementGroups/{managementGroupId}' for Management Group scope, '/providers/Microsoft.CostManagement/externalBillingAccounts/{externalBillingAccountName}' for ExternalBillingAccount scope, and '/providers/Microsoft.CostManagement/externalSubscriptions/{externalSubscriptionName}' for ExternalSubscription scope.
  final String? scope,

  /// Has time period for pulling data for the report.
  final ReportConfigTimePeriodResponse? timePeriod,

  /// The time frame for pulling data for the report. If custom, then a specific time period must be provided.
  final String? timeframe,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accumulated': ?accumulated,
      'azureApiVersion': ?azureApiVersion,
      'chart': ?chart,
      'createdOn': ?createdOn,
      'currency': ?currency,
      'dataSet': ?dataSet?.toMap(),
      'dateRange': ?dateRange,
      'displayName': ?displayName,
      'eTag': ?eTag,
      'id': ?id,
      'includeMonetaryCommitment': ?includeMonetaryCommitment,
      'kpis': ?switch (kpis) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<KpiPropertiesResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'metric': ?metric,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'pivots': ?switch (pivots) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PivotPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scope': ?scope,
      'timePeriod': ?timePeriod?.toMap(),
      'timeframe': ?timeframe,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accumulated: pulumi.decodeOptional(
        map['accumulated'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      chart: pulumi.decodeOptional(map['chart'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      currency: pulumi.decodeOptional(map['currency'], pulumi.decodeString),
      dataSet: pulumi.decodeNullableObject(
        map['dataSet'],
        ReportConfigDatasetResponse.fromMap,
      ),
      dateRange: pulumi.decodeOptional(map['dateRange'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeMonetaryCommitment: pulumi.decodeOptional(
        map['includeMonetaryCommitment'],
        pulumi.decodeBool,
      ),
      kpis: pulumi.decodeOptional(
        map['kpis'],
        (value) =>
            pulumi.decodeObjectList(value, KpiPropertiesResponse.fromMap),
      ),
      metric: pulumi.decodeOptional(map['metric'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pivots: pulumi.decodeOptional(
        map['pivots'],
        (value) =>
            pulumi.decodeObjectList(value, PivotPropertiesResponse.fromMap),
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      timePeriod: pulumi.decodeNullableObject(
        map['timePeriod'],
        ReportConfigTimePeriodResponse.fromMap,
      ),
      timeframe: pulumi.decodeOptional(map['timeframe'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
