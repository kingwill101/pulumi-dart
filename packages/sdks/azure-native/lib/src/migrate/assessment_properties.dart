// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vm_uptime.dart';

/// Properties of an assessment.
class const AssessmentProperties({
  /// Storage type selected for this disk.
  required final pulumi.Input<dynamic> azureDiskType,

  /// AHUB discount on windows virtual machines.
  required final pulumi.Input<dynamic> azureHybridUseBenefit,

  /// Target Azure location for which the machines should be assessed. These enums are the same as used by Compute API.
  required final pulumi.Input<dynamic> azureLocation,

  /// Offer code according to which cost estimation is done.
  required final pulumi.Input<dynamic> azureOfferCode,

  /// Pricing tier for Size evaluation.
  required final pulumi.Input<dynamic> azurePricingTier,

  /// Storage Redundancy type offered by Azure.
  required final pulumi.Input<dynamic> azureStorageRedundancy,

  /// List of azure VM families.
  required final pulumi.Input<List<dynamic>> azureVmFamilies,

  /// Currency to report prices in.
  required final pulumi.Input<dynamic> currency,

  /// Custom discount percentage to be applied on final costs. Can be in the range [0, 100].
  required final pulumi.Input<double> discountPercentage,

  /// Percentile of performance data used to recommend Azure size.
  required final pulumi.Input<dynamic> percentile,

  /// Azure reserved instance.
  required final pulumi.Input<dynamic> reservedInstance,

  /// Scaling factor used over utilization data to add a performance buffer for new machines to be created in Azure. Min Value = 1.0, Max value = 1.9, Default = 1.3.
  required final pulumi.Input<double> scalingFactor,

  /// Assessment sizing criterion.
  required final pulumi.Input<dynamic> sizingCriterion,

  /// User configurable setting that describes the status of the assessment.
  required final pulumi.Input<dynamic> stage,

  /// Time range of performance data used to recommend a size.
  required final pulumi.Input<dynamic> timeRange,

  /// Specify the duration for which the VMs are up in the on-premises environment.
  required final pulumi.Input<VmUptime> vmUptime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureDiskType': azureDiskType,
      'azureHybridUseBenefit': azureHybridUseBenefit,
      'azureLocation': azureLocation,
      'azureOfferCode': azureOfferCode,
      'azurePricingTier': azurePricingTier,
      'azureStorageRedundancy': azureStorageRedundancy,
      'azureVmFamilies': azureVmFamilies,
      'currency': currency,
      'discountPercentage': discountPercentage,
      'percentile': percentile,
      'reservedInstance': reservedInstance,
      'scalingFactor': scalingFactor,
      'sizingCriterion': sizingCriterion,
      'stage': stage,
      'timeRange': timeRange,
      'vmUptime': pulumi.Input.mapInputValue<VmUptime, Map<String, dynamic>>(
        vmUptime,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureDiskType: pulumi.decodeInput(map['azureDiskType'], (value) => value),
      azureHybridUseBenefit: pulumi.decodeInput(
        map['azureHybridUseBenefit'],
        (value) => value,
      ),
      azureLocation: pulumi.decodeInput(map['azureLocation'], (value) => value),
      azureOfferCode: pulumi.decodeInput(
        map['azureOfferCode'],
        (value) => value,
      ),
      azurePricingTier: pulumi.decodeInput(
        map['azurePricingTier'],
        (value) => value,
      ),
      azureStorageRedundancy: pulumi.decodeInput(
        map['azureStorageRedundancy'],
        (value) => value,
      ),
      azureVmFamilies: pulumi.decodeInput(
        map['azureVmFamilies'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      currency: pulumi.decodeInput(map['currency'], (value) => value),
      discountPercentage: pulumi.decodeInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      percentile: pulumi.decodeInput(map['percentile'], (value) => value),
      reservedInstance: pulumi.decodeInput(
        map['reservedInstance'],
        (value) => value,
      ),
      scalingFactor: pulumi.decodeInput(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
      sizingCriterion: pulumi.decodeInput(
        map['sizingCriterion'],
        (value) => value,
      ),
      stage: pulumi.decodeInput(map['stage'], (value) => value),
      timeRange: pulumi.decodeInput(map['timeRange'], (value) => value),
      vmUptime: pulumi.decodeObjectInput(map['vmUptime'], VmUptime.fromMap),
    );
  }
}
