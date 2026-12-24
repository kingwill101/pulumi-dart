// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_cost_management_export_export_data_options.dart';
import 'subscription_cost_management_export_export_data_storage_location.dart';

/// {@template pulumi_core_subscription_cost_management_export_subscription_cost_management_export_args_doc}
/// The set of arguments for SubscriptionCostManagementExport.
/// {@endtemplate}
/// {@macro pulumi_core_subscription_cost_management_export_subscription_cost_management_export_args_doc}
class const SubscriptionCostManagementExportArgs({
  /// Is the cost management export active? Default is `true`.
  final pulumi.Input<bool?>? active,

  /// A `exportDataOptions` block as defined below.
  required final pulumi.Input<SubscriptionCostManagementExportExportDataOptions>
  exportDataOptions,

  /// A `exportDataStorageLocation` block as defined below.
  required final pulumi.Input<
    SubscriptionCostManagementExportExportDataStorageLocation
  >
  exportDataStorageLocation,

  /// Format for export. Valid values are `Csv` only. Default is `Csv`.
  final pulumi.Input<String?>? fileFormat,

  /// Specifies the name of the Cost Management Export. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The date the export will stop capturing information.
  required final pulumi.Input<String> recurrencePeriodEndDate,

  /// The date the export will start capturing information.
  required final pulumi.Input<String> recurrencePeriodStartDate,

  /// How often the requested information will be exported. Valid values include `Annually`, `Daily`, `Monthly`, `Weekly`.
  required final pulumi.Input<String> recurrenceType,

  /// The id of the subscription on which to create an export. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'exportDataOptions':
          pulumi.Input.mapInputValue<
            SubscriptionCostManagementExportExportDataOptions,
            Map<String, dynamic>
          >(exportDataOptions, (value) => value.toMap()),
      'exportDataStorageLocation':
          pulumi.Input.mapInputValue<
            SubscriptionCostManagementExportExportDataStorageLocation,
            Map<String, dynamic>
          >(exportDataStorageLocation, (value) => value.toMap()),
      'fileFormat': ?fileFormat,
      'name': ?name,
      'recurrencePeriodEndDate': recurrencePeriodEndDate,
      'recurrencePeriodStartDate': recurrencePeriodStartDate,
      'recurrenceType': recurrenceType,
      'subscriptionId': subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      exportDataOptions: pulumi.decodeObjectInput(
        map['exportDataOptions'],
        SubscriptionCostManagementExportExportDataOptions.fromMap,
      ),
      exportDataStorageLocation: pulumi.decodeObjectInput(
        map['exportDataStorageLocation'],
        SubscriptionCostManagementExportExportDataStorageLocation.fromMap,
      ),
      fileFormat: pulumi.decodeOptionalInput(
        map['fileFormat'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recurrencePeriodEndDate: pulumi.decodeInput(
        map['recurrencePeriodEndDate'],
        pulumi.decodeString,
      ),
      recurrencePeriodStartDate: pulumi.decodeInput(
        map['recurrencePeriodStartDate'],
        pulumi.decodeString,
      ),
      recurrenceType: pulumi.decodeInput(
        map['recurrenceType'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
