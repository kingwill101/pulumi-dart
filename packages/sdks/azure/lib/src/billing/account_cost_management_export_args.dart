// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_cost_management_export_export_data_options.dart';
import 'account_cost_management_export_export_data_storage_location.dart';

/// {@template pulumi_billing_account_cost_management_export_account_cost_management_export_args_doc}
/// The set of arguments for AccountCostManagementExport.
/// {@endtemplate}
/// {@macro pulumi_billing_account_cost_management_export_account_cost_management_export_args_doc}
class const AccountCostManagementExportArgs({
  /// Is the cost management export active? Default is `true`.
  final pulumi.Input<bool?>? active,

  /// The id of the billing account on which to create an export. Changing this forces a new resource to be created.
  required final pulumi.Input<String> billingAccountId,

  /// A `exportDataOptions` block as defined below.
  required final pulumi.Input<AccountCostManagementExportExportDataOptions>
  exportDataOptions,

  /// A `exportDataStorageLocation` block as defined below.
  required final pulumi.Input<
    AccountCostManagementExportExportDataStorageLocation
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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'billingAccountId': billingAccountId,
      'exportDataOptions':
          pulumi.Input.mapInputValue<
            AccountCostManagementExportExportDataOptions,
            Map<String, dynamic>
          >(exportDataOptions, (value) => value.toMap()),
      'exportDataStorageLocation':
          pulumi.Input.mapInputValue<
            AccountCostManagementExportExportDataStorageLocation,
            Map<String, dynamic>
          >(exportDataStorageLocation, (value) => value.toMap()),
      'fileFormat': ?fileFormat,
      'name': ?name,
      'recurrencePeriodEndDate': recurrencePeriodEndDate,
      'recurrencePeriodStartDate': recurrencePeriodStartDate,
      'recurrenceType': recurrenceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      exportDataOptions: pulumi.decodeObjectInput(
        map['exportDataOptions'],
        AccountCostManagementExportExportDataOptions.fromMap,
      ),
      exportDataStorageLocation: pulumi.decodeObjectInput(
        map['exportDataStorageLocation'],
        AccountCostManagementExportExportDataStorageLocation.fromMap,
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
    );
  }
}
