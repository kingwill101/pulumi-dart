// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'money_response.dart';
import 'report_summary_compute_engine_finding_response.dart';
import 'report_summary_sole_tenant_finding_response.dart';
import 'report_summary_vmware_engine_finding_response_2.dart';
import 'virtual_machine_preferences_response.dart';

/// Summary Findings for a specific Group/PreferenceSet combination.
class const ReportSummaryGroupPreferenceSetFindingResponse({
  /// A set of findings that applies to Compute Engine machines in the input.
  required final pulumi.Input<ReportSummaryComputeEngineFindingResponse>
  computeEngineFinding,

  /// Description for the Preference Set.
  required final pulumi.Input<String> description,

  /// Display Name of the Preference Set
  required final pulumi.Input<String> displayName,

  /// A set of preferences that applies to all machines in the context.
  required final pulumi.Input<VirtualMachinePreferencesResponse>
  machinePreferences,

  /// Compute monthly cost for this preference set.
  required final pulumi.Input<MoneyResponse> monthlyCostCompute,

  /// Network Egress monthly cost for this preference set.
  required final pulumi.Input<MoneyResponse> monthlyCostNetworkEgress,

  /// Licensing monthly cost for this preference set.
  required final pulumi.Input<MoneyResponse> monthlyCostOsLicense,

  /// Miscellaneous monthly cost for this preference set.
  required final pulumi.Input<MoneyResponse> monthlyCostOther,

  /// Storage monthly cost for this preference set.
  required final pulumi.Input<MoneyResponse> monthlyCostStorage,

  /// Total monthly cost for this preference set.
  required final pulumi.Input<MoneyResponse> monthlyCostTotal,

  /// A set of findings that applies to Sole-Tenant machines in the input.
  required final pulumi.Input<ReportSummarySoleTenantFindingResponse>
  soleTenantFinding,

  /// A set of findings that applies to VMWare machines in the input.
  required final pulumi.Input<ReportSummaryVmwareEngineFindingResponse>
  vmwareEngineFinding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeEngineFinding':
          pulumi.Input.mapInputValue<
            ReportSummaryComputeEngineFindingResponse,
            Map<String, dynamic>
          >(computeEngineFinding, (value) => value.toMap()),
      'description': description,
      'displayName': displayName,
      'machinePreferences':
          pulumi.Input.mapInputValue<
            VirtualMachinePreferencesResponse,
            Map<String, dynamic>
          >(machinePreferences, (value) => value.toMap()),
      'monthlyCostCompute':
          pulumi.Input.mapInputValue<MoneyResponse, Map<String, dynamic>>(
            monthlyCostCompute,
            (value) => value.toMap(),
          ),
      'monthlyCostNetworkEgress':
          pulumi.Input.mapInputValue<MoneyResponse, Map<String, dynamic>>(
            monthlyCostNetworkEgress,
            (value) => value.toMap(),
          ),
      'monthlyCostOsLicense':
          pulumi.Input.mapInputValue<MoneyResponse, Map<String, dynamic>>(
            monthlyCostOsLicense,
            (value) => value.toMap(),
          ),
      'monthlyCostOther':
          pulumi.Input.mapInputValue<MoneyResponse, Map<String, dynamic>>(
            monthlyCostOther,
            (value) => value.toMap(),
          ),
      'monthlyCostStorage':
          pulumi.Input.mapInputValue<MoneyResponse, Map<String, dynamic>>(
            monthlyCostStorage,
            (value) => value.toMap(),
          ),
      'monthlyCostTotal':
          pulumi.Input.mapInputValue<MoneyResponse, Map<String, dynamic>>(
            monthlyCostTotal,
            (value) => value.toMap(),
          ),
      'soleTenantFinding':
          pulumi.Input.mapInputValue<
            ReportSummarySoleTenantFindingResponse,
            Map<String, dynamic>
          >(soleTenantFinding, (value) => value.toMap()),
      'vmwareEngineFinding':
          pulumi.Input.mapInputValue<
            ReportSummaryVmwareEngineFindingResponse,
            Map<String, dynamic>
          >(vmwareEngineFinding, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeEngineFinding: pulumi.decodeObjectInput(
        map['computeEngineFinding'],
        ReportSummaryComputeEngineFindingResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      machinePreferences: pulumi.decodeObjectInput(
        map['machinePreferences'],
        VirtualMachinePreferencesResponse.fromMap,
      ),
      monthlyCostCompute: pulumi.decodeObjectInput(
        map['monthlyCostCompute'],
        MoneyResponse.fromMap,
      ),
      monthlyCostNetworkEgress: pulumi.decodeObjectInput(
        map['monthlyCostNetworkEgress'],
        MoneyResponse.fromMap,
      ),
      monthlyCostOsLicense: pulumi.decodeObjectInput(
        map['monthlyCostOsLicense'],
        MoneyResponse.fromMap,
      ),
      monthlyCostOther: pulumi.decodeObjectInput(
        map['monthlyCostOther'],
        MoneyResponse.fromMap,
      ),
      monthlyCostStorage: pulumi.decodeObjectInput(
        map['monthlyCostStorage'],
        MoneyResponse.fromMap,
      ),
      monthlyCostTotal: pulumi.decodeObjectInput(
        map['monthlyCostTotal'],
        MoneyResponse.fromMap,
      ),
      soleTenantFinding: pulumi.decodeObjectInput(
        map['soleTenantFinding'],
        ReportSummarySoleTenantFindingResponse.fromMap,
      ),
      vmwareEngineFinding: pulumi.decodeObjectInput(
        map['vmwareEngineFinding'],
        ReportSummaryVmwareEngineFindingResponse.fromMap,
      ),
    );
  }
}
