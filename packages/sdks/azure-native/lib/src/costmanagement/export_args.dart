// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_definition.dart';
import 'export_delivery_info.dart';
import 'export_schedule.dart';
import 'system_assigned_service_identity.dart';

/// {@template pulumi_costmanagement_export_args_doc}
/// The set of arguments for Export.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_export_args_doc}
class const ExportArgs({
  /// Has the definition for the export.
  required final pulumi.Input<ExportDefinition> definition,

  /// Has delivery information for the export.
  required final pulumi.Input<ExportDeliveryInfo> deliveryInfo,

  /// eTag of the resource. To handle concurrent update scenario, this field will be used to determine whether the user is updating the latest version or not.
  final pulumi.Input<String?>? eTag,

  /// Export Name.
  final pulumi.Input<String?>? exportName,

  /// The format of the export being delivered. Currently only 'Csv' is supported.
  final pulumi.Input<dynamic>? format,

  /// The managed identity associated with Export
  final pulumi.Input<SystemAssignedServiceIdentity?>? identity,

  /// The location of the Export's managed identity. Only required when utilizing managed identity.
  final pulumi.Input<String?>? location,

  /// If set to true, exported data will be partitioned by size and placed in a blob directory together with a manifest file. Note: this option is currently available only for Microsoft Customer Agreement commerce scopes.
  final pulumi.Input<bool?>? partitionData,

  /// Has schedule information for the export.
  final pulumi.Input<ExportSchedule?>? schedule,

  /// The scope associated with export operations. This includes '/subscriptions/{subscriptionId}/' for subscription scope, '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}' for resourceGroup scope, '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}' for Billing Account scope and '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}/departments/{departmentId}' for Department scope, '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}/enrollmentAccounts/{enrollmentAccountId}' for EnrollmentAccount scope, '/providers/Microsoft.Management/managementGroups/{managementGroupId} for Management Group scope, '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}/billingProfiles/{billingProfileId}' for billingProfile scope, '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}/billingProfiles/{billingProfileId}/invoiceSections/{invoiceSectionId}' for invoiceSection scope, and '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}/customers/{customerId}' specific for partners.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition':
          pulumi.Input.mapInputValue<ExportDefinition, Map<String, dynamic>>(
            definition,
            (value) => value.toMap(),
          ),
      'deliveryInfo':
          pulumi.Input.mapInputValue<ExportDeliveryInfo, Map<String, dynamic>>(
            deliveryInfo,
            (value) => value.toMap(),
          ),
      'eTag': ?eTag,
      'exportName': ?exportName,
      'format': ?format,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            SystemAssignedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'partitionData': ?partitionData,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            ExportSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeObjectInput(
        map['definition'],
        ExportDefinition.fromMap,
      ),
      deliveryInfo: pulumi.decodeObjectInput(
        map['deliveryInfo'],
        ExportDeliveryInfo.fromMap,
      ),
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      exportName: pulumi.decodeOptionalInput(
        map['exportName'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], (value) => value),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        SystemAssignedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      partitionData: pulumi.decodeOptionalInput(
        map['partitionData'],
        pulumi.decodeBool,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        ExportSchedule.fromMap,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
