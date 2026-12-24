// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_settings.dart';
import 'performance_data.dart';
import 'savings_settings.dart';
import 'vm_uptime.dart';

/// Properties of an assessment.
class const MachineAssessmentSettings({
  /// The disk type for the assessment.
  final pulumi.Input<List<dynamic>?>? azureDiskTypes,

  /// Gets or sets the user configurable setting to display the azure hybrid use
  /// benefit.
  final pulumi.Input<dynamic>? azureHybridUseBenefit,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final pulumi.Input<String?>? azureLocation,

  /// Gets or sets Azure Pricing Tier - Free, Basic, etc.
  final pulumi.Input<dynamic>? azurePricingTier,

  /// The azure security offering type.
  final pulumi.Input<dynamic>? azureSecurityOfferingType,

  /// Gets or sets the Azure Storage Redundancy. Example: Locally Redundant Storage.
  final pulumi.Input<dynamic>? azureStorageRedundancy,

  /// Gets or sets the Azure VM families.
  final pulumi.Input<List<dynamic>?>? azureVmFamilies,

  /// Gets or sets the Azure VM security options.
  final pulumi.Input<List<dynamic>?>? azureVmSecurityOptions,

  /// Gets or sets the billing settings.
  final pulumi.Input<BillingSettings?>? billingSettings,

  /// Currency in which prices should be reported.
  final pulumi.Input<dynamic>? currency,

  /// Custom discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// Gets or sets user configurable setting to display the environment type.
  final pulumi.Input<dynamic>? environmentType,

  /// Gets or sets the user configurable setting to display the linux azure hybrid use
  /// benefit.
  final pulumi.Input<dynamic>? linuxAzureHybridUseBenefit,

  /// Gets or sets the performance data.
  final pulumi.Input<PerformanceData?>? performanceData,

  /// Gets or sets the savings settings.
  final pulumi.Input<SavingsSettings?>? savingsSettings,

  /// Percentage of buffer that user wants on performance metrics when recommending
  /// Azure sizes.
  final pulumi.Input<double?>? scalingFactor,

  /// Assessment sizing criterion.
  final pulumi.Input<dynamic>? sizingCriterion,

  /// Gets or sets the duration for which the VMs are up in the on-premises
  /// environment.
  final pulumi.Input<VmUptime?>? vmUptime,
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
            BillingSettings,
            Map<String, dynamic>
          >(billingSettings, (value) => value.toMap()),
      'currency': ?currency,
      'discountPercentage': ?discountPercentage,
      'environmentType': ?environmentType,
      'linuxAzureHybridUseBenefit': ?linuxAzureHybridUseBenefit,
      'performanceData':
          ?pulumi.Input.mapOptionalInputValue<
            PerformanceData,
            Map<String, dynamic>
          >(performanceData, (value) => value.toMap()),
      'savingsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SavingsSettings,
            Map<String, dynamic>
          >(savingsSettings, (value) => value.toMap()),
      'scalingFactor': ?scalingFactor,
      'sizingCriterion': ?sizingCriterion,
      'vmUptime':
          ?pulumi.Input.mapOptionalInputValue<VmUptime, Map<String, dynamic>>(
            vmUptime,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureDiskTypes: pulumi.decodeOptionalInput(
        map['azureDiskTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      azureHybridUseBenefit: pulumi.decodeOptionalInput(
        map['azureHybridUseBenefit'],
        (value) => value,
      ),
      azureLocation: pulumi.decodeOptionalInput(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      azurePricingTier: pulumi.decodeOptionalInput(
        map['azurePricingTier'],
        (value) => value,
      ),
      azureSecurityOfferingType: pulumi.decodeOptionalInput(
        map['azureSecurityOfferingType'],
        (value) => value,
      ),
      azureStorageRedundancy: pulumi.decodeOptionalInput(
        map['azureStorageRedundancy'],
        (value) => value,
      ),
      azureVmFamilies: pulumi.decodeOptionalInput(
        map['azureVmFamilies'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      azureVmSecurityOptions: pulumi.decodeOptionalInput(
        map['azureVmSecurityOptions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      billingSettings: pulumi.decodeOptionalObjectInput(
        map['billingSettings'],
        BillingSettings.fromMap,
      ),
      currency: pulumi.decodeOptionalInput(map['currency'], (value) => value),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      environmentType: pulumi.decodeOptionalInput(
        map['environmentType'],
        (value) => value,
      ),
      linuxAzureHybridUseBenefit: pulumi.decodeOptionalInput(
        map['linuxAzureHybridUseBenefit'],
        (value) => value,
      ),
      performanceData: pulumi.decodeOptionalObjectInput(
        map['performanceData'],
        PerformanceData.fromMap,
      ),
      savingsSettings: pulumi.decodeOptionalObjectInput(
        map['savingsSettings'],
        SavingsSettings.fromMap,
      ),
      scalingFactor: pulumi.decodeOptionalInput(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
      sizingCriterion: pulumi.decodeOptionalInput(
        map['sizingCriterion'],
        (value) => value,
      ),
      vmUptime: pulumi.decodeOptionalObjectInput(
        map['vmUptime'],
        VmUptime.fromMap,
      ),
    );
  }
}
