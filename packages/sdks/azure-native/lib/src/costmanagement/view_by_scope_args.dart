// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kpi_properties.dart';
import 'pivot_properties.dart';
import 'report_config_dataset.dart';
import 'report_config_time_period.dart';

/// {@template pulumi_costmanagement_view_by_scope_args_doc}
/// The set of arguments for ViewByScope.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_view_by_scope_args_doc}
class const ViewByScopeArgs({
  /// Show costs accumulated over time.
  final pulumi.Input<dynamic>? accumulated,

  /// Chart type of the main view in Cost Analysis. Required.
  final pulumi.Input<dynamic>? chart,

  /// Has definition for data in this report config.
  final pulumi.Input<ReportConfigDataset?>? dataSet,

  /// Date range of the current view.
  final pulumi.Input<String?>? dateRange,

  /// User input name of the view. Required.
  final pulumi.Input<String?>? displayName,

  /// eTag of the resource. To handle concurrent update scenario, this field will be used to determine whether the user is updating the latest version or not.
  final pulumi.Input<String?>? eTag,

  /// If true, report includes monetary commitment.
  final pulumi.Input<bool?>? includeMonetaryCommitment,

  /// List of KPIs to show in Cost Analysis UI.
  final pulumi.Input<List<KpiProperties>?>? kpis,

  /// Metric to use when displaying costs.
  final pulumi.Input<dynamic>? metric,

  /// Date when the user last modified this view.
  final pulumi.Input<String?>? modifiedOn,

  /// Configuration of 3 sub-views in the Cost Analysis UI.
  final pulumi.Input<List<PivotProperties>?>? pivots,

  /// Cost Management scope to save the view on. This includes 'subscriptions/{subscriptionId}' for subscription scope, 'subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}' for resourceGroup scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}' for Billing Account scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/departments/{departmentId}' for Department scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/enrollmentAccounts/{enrollmentAccountId}' for EnrollmentAccount scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/billingProfiles/{billingProfileId}' for BillingProfile scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/invoiceSections/{invoiceSectionId}' for InvoiceSection scope, 'providers/Microsoft.Management/managementGroups/{managementGroupId}' for Management Group scope, '/providers/Microsoft.CostManagement/externalBillingAccounts/{externalBillingAccountName}' for ExternalBillingAccount scope, and '/providers/Microsoft.CostManagement/externalSubscriptions/{externalSubscriptionName}' for ExternalSubscription scope.
  required final pulumi.Input<String> scope,

  /// Has time period for pulling data for the report.
  final pulumi.Input<ReportConfigTimePeriod?>? timePeriod,

  /// The time frame for pulling data for the report. If custom, then a specific time period must be provided.
  required final pulumi.Input<dynamic> timeframe,

  /// The type of the report. Usage represents actual usage, forecast represents forecasted data and UsageAndForecast represents both usage and forecasted data. Actual usage and forecasted data can be differentiated based on dates.
  required final pulumi.Input<dynamic> type,

  /// View name
  final pulumi.Input<String?>? viewName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accumulated': ?accumulated,
      'chart': ?chart,
      'dataSet':
          ?pulumi.Input.mapOptionalInputValue<
            ReportConfigDataset,
            Map<String, dynamic>
          >(dataSet, (value) => value.toMap()),
      'dateRange': ?dateRange,
      'displayName': ?displayName,
      'eTag': ?eTag,
      'includeMonetaryCommitment': ?includeMonetaryCommitment,
      'kpis':
          ?pulumi.Input.mapOptionalInputValue<
            List<KpiProperties>,
            List<Map<String, dynamic>>
          >(
            kpis,
            (value) =>
                pulumi.Input.encodeList<KpiProperties, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'metric': ?metric,
      'modifiedOn': ?modifiedOn,
      'pivots':
          ?pulumi.Input.mapOptionalInputValue<
            List<PivotProperties>,
            List<Map<String, dynamic>>
          >(
            pivots,
            (value) =>
                pulumi.Input.encodeList<PivotProperties, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'scope': scope,
      'timePeriod':
          ?pulumi.Input.mapOptionalInputValue<
            ReportConfigTimePeriod,
            Map<String, dynamic>
          >(timePeriod, (value) => value.toMap()),
      'timeframe': timeframe,
      'type': type,
      'viewName': ?viewName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accumulated: pulumi.decodeOptionalInput(
        map['accumulated'],
        (value) => value,
      ),
      chart: pulumi.decodeOptionalInput(map['chart'], (value) => value),
      dataSet: pulumi.decodeOptionalObjectInput(
        map['dataSet'],
        ReportConfigDataset.fromMap,
      ),
      dateRange: pulumi.decodeOptionalInput(
        map['dateRange'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      includeMonetaryCommitment: pulumi.decodeOptionalInput(
        map['includeMonetaryCommitment'],
        pulumi.decodeBool,
      ),
      kpis: pulumi.decodeOptionalInput(
        map['kpis'],
        (value) => pulumi.decodeObjectList(value, KpiProperties.fromMap),
      ),
      metric: pulumi.decodeOptionalInput(map['metric'], (value) => value),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      pivots: pulumi.decodeOptionalInput(
        map['pivots'],
        (value) => pulumi.decodeObjectList(value, PivotProperties.fromMap),
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      timePeriod: pulumi.decodeOptionalObjectInput(
        map['timePeriod'],
        ReportConfigTimePeriod.fromMap,
      ),
      timeframe: pulumi.decodeInput(map['timeframe'], (value) => value),
      type: pulumi.decodeInput(map['type'], (value) => value),
      viewName: pulumi.decodeOptionalInput(
        map['viewName'],
        pulumi.decodeString,
      ),
    );
  }
}
