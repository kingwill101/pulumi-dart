// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'money_response_migrationcenter_v1alpha1.dart';
import 'report_summary_machine_finding_response.dart';
import 'report_summary_sole_tenant_finding_response_migrationcenter_v1alpha1.dart';
import 'report_summary_vmware_engine_finding_response.dart';
import 'virtual_machine_preferences_response_migrationcenter_v1alpha1.dart';

/// Summary Findings for a specific Group/PreferenceSet combination.
class const ReportSummaryGroupPreferenceSetFindingResponseMigrationcenterV1alpha1({
  /// Description for the Preference Set.
  required final pulumi.Input<String> description,

  /// Display Name of the Preference Set
  required final pulumi.Input<String> displayName,

  /// A set of findings that applies to all machines in the input.
  required final pulumi.Input<ReportSummaryMachineFindingResponse>
  machineFinding,

  /// A set of preferences that applies to all machines in the context.
  required final pulumi.Input<
    VirtualMachinePreferencesResponseMigrationcenterV1alpha1
  >
  machinePreferences,

  /// Compute monthly cost for this preference set.
  required final pulumi.Input<MoneyResponseMigrationcenterV1alpha1>
  monthlyCostCompute,

  /// Network Egress monthly cost for this preference set.
  required final pulumi.Input<MoneyResponseMigrationcenterV1alpha1>
  monthlyCostNetworkEgress,

  /// Licensing monthly cost for this preference set.
  required final pulumi.Input<MoneyResponseMigrationcenterV1alpha1>
  monthlyCostOsLicense,

  /// Miscellaneous monthly cost for this preference set.
  required final pulumi.Input<MoneyResponseMigrationcenterV1alpha1>
  monthlyCostOther,

  /// Storage monthly cost for this preference set.
  required final pulumi.Input<MoneyResponseMigrationcenterV1alpha1>
  monthlyCostStorage,

  /// Total monthly cost for this preference set.
  required final pulumi.Input<MoneyResponseMigrationcenterV1alpha1>
  monthlyCostTotal,

  /// Target region for this Preference Set
  required final pulumi.Input<String> preferredRegion,

  /// Text describing the pricing track specified for this Preference Set
  required final pulumi.Input<String> pricingTrack,

  /// A set of findings that applies to Stole-Tenant machines in the input.
  required final pulumi.Input<
    ReportSummarySoleTenantFindingResponseMigrationcenterV1alpha1
  >
  soleTenantFinding,

  /// Text describing the business priority specified for this Preference Set
  required final pulumi.Input<String> topPriority,

  /// A set of findings that applies to VMWare machines in the input.
  required final pulumi.Input<ReportSummaryVMWareEngineFindingResponse>
  vmwareEngineFinding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'displayName': displayName,
      'machineFinding':
          pulumi.Input.mapInputValue<
            ReportSummaryMachineFindingResponse,
            Map<String, dynamic>
          >(machineFinding, (value) => value.toMap()),
      'machinePreferences':
          pulumi.Input.mapInputValue<
            VirtualMachinePreferencesResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(machinePreferences, (value) => value.toMap()),
      'monthlyCostCompute':
          pulumi.Input.mapInputValue<
            MoneyResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(monthlyCostCompute, (value) => value.toMap()),
      'monthlyCostNetworkEgress':
          pulumi.Input.mapInputValue<
            MoneyResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(monthlyCostNetworkEgress, (value) => value.toMap()),
      'monthlyCostOsLicense':
          pulumi.Input.mapInputValue<
            MoneyResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(monthlyCostOsLicense, (value) => value.toMap()),
      'monthlyCostOther':
          pulumi.Input.mapInputValue<
            MoneyResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(monthlyCostOther, (value) => value.toMap()),
      'monthlyCostStorage':
          pulumi.Input.mapInputValue<
            MoneyResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(monthlyCostStorage, (value) => value.toMap()),
      'monthlyCostTotal':
          pulumi.Input.mapInputValue<
            MoneyResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(monthlyCostTotal, (value) => value.toMap()),
      'preferredRegion': preferredRegion,
      'pricingTrack': pricingTrack,
      'soleTenantFinding':
          pulumi.Input.mapInputValue<
            ReportSummarySoleTenantFindingResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(soleTenantFinding, (value) => value.toMap()),
      'topPriority': topPriority,
      'vmwareEngineFinding':
          pulumi.Input.mapInputValue<
            ReportSummaryVMWareEngineFindingResponse,
            Map<String, dynamic>
          >(vmwareEngineFinding, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      machineFinding: pulumi.decodeObjectInput(
        map['machineFinding'],
        ReportSummaryMachineFindingResponse.fromMap,
      ),
      machinePreferences: pulumi.decodeObjectInput(
        map['machinePreferences'],
        VirtualMachinePreferencesResponseMigrationcenterV1alpha1.fromMap,
      ),
      monthlyCostCompute: pulumi.decodeObjectInput(
        map['monthlyCostCompute'],
        MoneyResponseMigrationcenterV1alpha1.fromMap,
      ),
      monthlyCostNetworkEgress: pulumi.decodeObjectInput(
        map['monthlyCostNetworkEgress'],
        MoneyResponseMigrationcenterV1alpha1.fromMap,
      ),
      monthlyCostOsLicense: pulumi.decodeObjectInput(
        map['monthlyCostOsLicense'],
        MoneyResponseMigrationcenterV1alpha1.fromMap,
      ),
      monthlyCostOther: pulumi.decodeObjectInput(
        map['monthlyCostOther'],
        MoneyResponseMigrationcenterV1alpha1.fromMap,
      ),
      monthlyCostStorage: pulumi.decodeObjectInput(
        map['monthlyCostStorage'],
        MoneyResponseMigrationcenterV1alpha1.fromMap,
      ),
      monthlyCostTotal: pulumi.decodeObjectInput(
        map['monthlyCostTotal'],
        MoneyResponseMigrationcenterV1alpha1.fromMap,
      ),
      preferredRegion: pulumi.decodeInput(
        map['preferredRegion'],
        pulumi.decodeString,
      ),
      pricingTrack: pulumi.decodeInput(
        map['pricingTrack'],
        pulumi.decodeString,
      ),
      soleTenantFinding: pulumi.decodeObjectInput(
        map['soleTenantFinding'],
        ReportSummarySoleTenantFindingResponseMigrationcenterV1alpha1.fromMap,
      ),
      topPriority: pulumi.decodeInput(map['topPriority'], pulumi.decodeString),
      vmwareEngineFinding: pulumi.decodeObjectInput(
        map['vmwareEngineFinding'],
        ReportSummaryVMWareEngineFindingResponse.fromMap,
      ),
    );
  }
}
