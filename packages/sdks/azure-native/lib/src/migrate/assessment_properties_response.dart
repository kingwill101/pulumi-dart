// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vm_uptime_response.dart';

/// Properties of an assessment.
class const AssessmentPropertiesResponse({
  /// Storage type selected for this disk.
  required final pulumi.Input<String> azureDiskType,

  /// AHUB discount on windows virtual machines.
  required final pulumi.Input<String> azureHybridUseBenefit,

  /// Target Azure location for which the machines should be assessed. These enums are the same as used by Compute API.
  required final pulumi.Input<String> azureLocation,

  /// Offer code according to which cost estimation is done.
  required final pulumi.Input<String> azureOfferCode,

  /// Pricing tier for Size evaluation.
  required final pulumi.Input<String> azurePricingTier,

  /// Storage Redundancy type offered by Azure.
  required final pulumi.Input<String> azureStorageRedundancy,

  /// List of azure VM families.
  required final pulumi.Input<List<String>> azureVmFamilies,

  /// Confidence rating percentage for assessment. Can be in the range [0, 100].
  required final pulumi.Input<double> confidenceRatingInPercentage,

  /// Time when this project was created. Date-Time represented in ISO-8601 format.
  required final pulumi.Input<String> createdTimestamp,

  /// Currency to report prices in.
  required final pulumi.Input<String> currency,

  /// Custom discount percentage to be applied on final costs. Can be in the range [0, 100].
  required final pulumi.Input<double> discountPercentage,

  /// Enterprise agreement subscription arm id.
  required final pulumi.Input<String> eaSubscriptionId,

  /// Monthly network cost estimate for the machines that are part of this assessment as a group, for a 31-day month.
  required final pulumi.Input<double> monthlyBandwidthCost,

  /// Monthly compute cost estimate for the machines that are part of this assessment as a group, for a 31-day month.
  required final pulumi.Input<double> monthlyComputeCost,

  /// Monthly premium storage cost estimate for the machines that are part of this assessment as a group, for a 31-day month.
  required final pulumi.Input<double> monthlyPremiumStorageCost,

  /// Monthly standard SSD storage cost estimate for the machines that are part of this assessment as a group, for a 31-day month.
  required final pulumi.Input<double> monthlyStandardSSDStorageCost,

  /// Monthly storage cost estimate for the machines that are part of this assessment as a group, for a 31-day month.
  required final pulumi.Input<double> monthlyStorageCost,

  /// Number of assessed machines part of this assessment.
  required final pulumi.Input<int> numberOfMachines,

  /// Percentile of performance data used to recommend Azure size.
  required final pulumi.Input<String> percentile,

  /// End time to consider performance data for assessment
  required final pulumi.Input<String> perfDataEndTime,

  /// Start time to consider performance data for assessment
  required final pulumi.Input<String> perfDataStartTime,

  /// Time when the Azure Prices were queried. Date-Time represented in ISO-8601 format.
  required final pulumi.Input<String> pricesTimestamp,

  /// Azure reserved instance.
  required final pulumi.Input<String> reservedInstance,

  /// Scaling factor used over utilization data to add a performance buffer for new machines to be created in Azure. Min Value = 1.0, Max value = 1.9, Default = 1.3.
  required final pulumi.Input<double> scalingFactor,

  /// Assessment sizing criterion.
  required final pulumi.Input<String> sizingCriterion,

  /// User configurable setting that describes the status of the assessment.
  required final pulumi.Input<String> stage,

  /// Whether the assessment has been created and is valid.
  required final pulumi.Input<String> status,

  /// Time range of performance data used to recommend a size.
  required final pulumi.Input<String> timeRange,

  /// Time when this project was last updated. Date-Time represented in ISO-8601 format.
  required final pulumi.Input<String> updatedTimestamp,

  /// Specify the duration for which the VMs are up in the on-premises environment.
  required final pulumi.Input<VmUptimeResponse> vmUptime,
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
      'confidenceRatingInPercentage': confidenceRatingInPercentage,
      'createdTimestamp': createdTimestamp,
      'currency': currency,
      'discountPercentage': discountPercentage,
      'eaSubscriptionId': eaSubscriptionId,
      'monthlyBandwidthCost': monthlyBandwidthCost,
      'monthlyComputeCost': monthlyComputeCost,
      'monthlyPremiumStorageCost': monthlyPremiumStorageCost,
      'monthlyStandardSSDStorageCost': monthlyStandardSSDStorageCost,
      'monthlyStorageCost': monthlyStorageCost,
      'numberOfMachines': numberOfMachines,
      'percentile': percentile,
      'perfDataEndTime': perfDataEndTime,
      'perfDataStartTime': perfDataStartTime,
      'pricesTimestamp': pricesTimestamp,
      'reservedInstance': reservedInstance,
      'scalingFactor': scalingFactor,
      'sizingCriterion': sizingCriterion,
      'stage': stage,
      'status': status,
      'timeRange': timeRange,
      'updatedTimestamp': updatedTimestamp,
      'vmUptime':
          pulumi.Input.mapInputValue<VmUptimeResponse, Map<String, dynamic>>(
            vmUptime,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureDiskType: pulumi.decodeInput(
        map['azureDiskType'],
        pulumi.decodeString,
      ),
      azureHybridUseBenefit: pulumi.decodeInput(
        map['azureHybridUseBenefit'],
        pulumi.decodeString,
      ),
      azureLocation: pulumi.decodeInput(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      azureOfferCode: pulumi.decodeInput(
        map['azureOfferCode'],
        pulumi.decodeString,
      ),
      azurePricingTier: pulumi.decodeInput(
        map['azurePricingTier'],
        pulumi.decodeString,
      ),
      azureStorageRedundancy: pulumi.decodeInput(
        map['azureStorageRedundancy'],
        pulumi.decodeString,
      ),
      azureVmFamilies: pulumi.decodeInput(
        map['azureVmFamilies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      confidenceRatingInPercentage: pulumi.decodeInput(
        map['confidenceRatingInPercentage'],
        pulumi.decodeNumber,
      ),
      createdTimestamp: pulumi.decodeInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      currency: pulumi.decodeInput(map['currency'], pulumi.decodeString),
      discountPercentage: pulumi.decodeInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      eaSubscriptionId: pulumi.decodeInput(
        map['eaSubscriptionId'],
        pulumi.decodeString,
      ),
      monthlyBandwidthCost: pulumi.decodeInput(
        map['monthlyBandwidthCost'],
        pulumi.decodeNumber,
      ),
      monthlyComputeCost: pulumi.decodeInput(
        map['monthlyComputeCost'],
        pulumi.decodeNumber,
      ),
      monthlyPremiumStorageCost: pulumi.decodeInput(
        map['monthlyPremiumStorageCost'],
        pulumi.decodeNumber,
      ),
      monthlyStandardSSDStorageCost: pulumi.decodeInput(
        map['monthlyStandardSSDStorageCost'],
        pulumi.decodeNumber,
      ),
      monthlyStorageCost: pulumi.decodeInput(
        map['monthlyStorageCost'],
        pulumi.decodeNumber,
      ),
      numberOfMachines: pulumi.decodeInput(
        map['numberOfMachines'],
        pulumi.decodeInt,
      ),
      percentile: pulumi.decodeInput(map['percentile'], pulumi.decodeString),
      perfDataEndTime: pulumi.decodeInput(
        map['perfDataEndTime'],
        pulumi.decodeString,
      ),
      perfDataStartTime: pulumi.decodeInput(
        map['perfDataStartTime'],
        pulumi.decodeString,
      ),
      pricesTimestamp: pulumi.decodeInput(
        map['pricesTimestamp'],
        pulumi.decodeString,
      ),
      reservedInstance: pulumi.decodeInput(
        map['reservedInstance'],
        pulumi.decodeString,
      ),
      scalingFactor: pulumi.decodeInput(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
      sizingCriterion: pulumi.decodeInput(
        map['sizingCriterion'],
        pulumi.decodeString,
      ),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      timeRange: pulumi.decodeInput(map['timeRange'], pulumi.decodeString),
      updatedTimestamp: pulumi.decodeInput(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
      vmUptime: pulumi.decodeObjectInput(
        map['vmUptime'],
        VmUptimeResponse.fromMap,
      ),
    );
  }
}
