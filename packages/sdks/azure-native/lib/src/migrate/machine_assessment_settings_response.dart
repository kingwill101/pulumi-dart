// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_settings_response.dart';
import 'performance_data_response.dart';
import 'savings_settings_response.dart';
import 'vm_uptime_machine_assessments_v2_operation_response.dart';

/// Properties of an assessment.
class const MachineAssessmentSettingsResponse({
  /// The disk type for the assessment.
  final pulumi.Input<List<String>?>? azureDiskTypes,

  /// Gets or sets the user configurable setting to display the azure hybrid use
  /// benefit.
  final pulumi.Input<String?>? azureHybridUseBenefit,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final pulumi.Input<String?>? azureLocation,

  /// Gets or sets Azure Pricing Tier - Free, Basic, etc.
  final pulumi.Input<String?>? azurePricingTier,

  /// The azure security offering type.
  final pulumi.Input<String?>? azureSecurityOfferingType,

  /// Gets or sets the Azure Storage Redundancy. Example: Locally Redundant Storage.
  final pulumi.Input<String?>? azureStorageRedundancy,

  /// Gets or sets the Azure VM families.
  final pulumi.Input<List<String>?>? azureVmFamilies,

  /// Gets or sets the Azure VM security options.
  final pulumi.Input<List<String>?>? azureVmSecurityOptions,

  /// Gets or sets the billing settings.
  final pulumi.Input<BillingSettingsResponse?>? billingSettings,

  /// Currency in which prices should be reported.
  final pulumi.Input<String?>? currency,

  /// Custom discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// Gets or sets user configurable setting to display the environment type.
  final pulumi.Input<String?>? environmentType,

  /// Gets or sets the user configurable setting to display the linux azure hybrid use
  /// benefit.
  final pulumi.Input<String?>? linuxAzureHybridUseBenefit,

  /// Gets or sets the performance data.
  final pulumi.Input<PerformanceDataResponse?>? performanceData,

  /// Gets or sets the savings settings.
  final pulumi.Input<SavingsSettingsResponse?>? savingsSettings,

  /// Percentage of buffer that user wants on performance metrics when recommending
  /// Azure sizes.
  final pulumi.Input<double?>? scalingFactor,

  /// Assessment sizing criterion.
  final pulumi.Input<String?>? sizingCriterion,

  /// Gets or sets the duration for which the VMs are up in the on-premises
  /// environment.
  final pulumi.Input<VmUptimeMachineAssessmentsV2OperationResponse?>? vmUptime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureDiskTypes': ?azureDiskTypes,
      'azureHybridUseBenefit': ?azureHybridUseBenefit,
      'azureLocation': ?azureLocation,
      'azurePricingTier': ?azurePricingTier,
      'azureSecurityOfferingType': ?azureSecurityOfferingType,
      'azureStorageRedundancy': ?azureStorageRedundancy,
      'azureVmFamilies': ?azureVmFamilies,
      'azureVmSecurityOptions': ?azureVmSecurityOptions,
      'billingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BillingSettingsResponse,
            Map<String, dynamic>
          >(billingSettings, (value) => value.toMap()),
      'currency': ?currency,
      'discountPercentage': ?discountPercentage,
      'environmentType': ?environmentType,
      'linuxAzureHybridUseBenefit': ?linuxAzureHybridUseBenefit,
      'performanceData':
          ?pulumi.Input.mapOptionalInputValue<
            PerformanceDataResponse,
            Map<String, dynamic>
          >(performanceData, (value) => value.toMap()),
      'savingsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SavingsSettingsResponse,
            Map<String, dynamic>
          >(savingsSettings, (value) => value.toMap()),
      'scalingFactor': ?scalingFactor,
      'sizingCriterion': ?sizingCriterion,
      'vmUptime':
          ?pulumi.Input.mapOptionalInputValue<
            VmUptimeMachineAssessmentsV2OperationResponse,
            Map<String, dynamic>
          >(vmUptime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureDiskTypes: pulumi.decodeOptionalInput(
        map['azureDiskTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureHybridUseBenefit: pulumi.decodeOptionalInput(
        map['azureHybridUseBenefit'],
        pulumi.decodeString,
      ),
      azureLocation: pulumi.decodeOptionalInput(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      azurePricingTier: pulumi.decodeOptionalInput(
        map['azurePricingTier'],
        pulumi.decodeString,
      ),
      azureSecurityOfferingType: pulumi.decodeOptionalInput(
        map['azureSecurityOfferingType'],
        pulumi.decodeString,
      ),
      azureStorageRedundancy: pulumi.decodeOptionalInput(
        map['azureStorageRedundancy'],
        pulumi.decodeString,
      ),
      azureVmFamilies: pulumi.decodeOptionalInput(
        map['azureVmFamilies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureVmSecurityOptions: pulumi.decodeOptionalInput(
        map['azureVmSecurityOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      billingSettings: pulumi.decodeOptionalObjectInput(
        map['billingSettings'],
        BillingSettingsResponse.fromMap,
      ),
      currency: pulumi.decodeOptionalInput(
        map['currency'],
        pulumi.decodeString,
      ),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      environmentType: pulumi.decodeOptionalInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      linuxAzureHybridUseBenefit: pulumi.decodeOptionalInput(
        map['linuxAzureHybridUseBenefit'],
        pulumi.decodeString,
      ),
      performanceData: pulumi.decodeOptionalObjectInput(
        map['performanceData'],
        PerformanceDataResponse.fromMap,
      ),
      savingsSettings: pulumi.decodeOptionalObjectInput(
        map['savingsSettings'],
        SavingsSettingsResponse.fromMap,
      ),
      scalingFactor: pulumi.decodeOptionalInput(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
      sizingCriterion: pulumi.decodeOptionalInput(
        map['sizingCriterion'],
        pulumi.decodeString,
      ),
      vmUptime: pulumi.decodeOptionalObjectInput(
        map['vmUptime'],
        VmUptimeMachineAssessmentsV2OperationResponse.fromMap,
      ),
    );
  }
}
