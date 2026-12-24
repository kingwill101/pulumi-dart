// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cost_component_response.dart';
import 'system_data_response.dart';
import 'vm_uptime_assessments_operation_response.dart';

/// Result data returned by getAssessmentsOperation.
class const GetAssessmentsOperationResult({
  /// Gets or sets the assessment error summary.
  /// This is the number of
  /// machines affected by each type of error in this assessment.
  final Map<String, int>? assessmentErrorSummary,

  /// Assessment type of the assessment.
  final String? assessmentType,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the azure storage type. Premium, Standard etc.
  final List<String>? azureDiskTypes,

  /// Gets or sets the user configurable setting to display the azure hybrid use
  /// benefit.
  final String? azureHybridUseBenefit,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final String? azureLocation,

  /// Azure Offer Code.
  final String? azureOfferCode,

  /// Gets or sets Azure Pricing Tier - Free, Basic, etc.
  final String? azurePricingTier,

  /// Gets or sets the Azure Storage Redundancy. Example: Locally Redundant Storage.
  final String? azureStorageRedundancy,

  /// Gets or sets the Azure VM families.
  final List<String>? azureVmFamilies,

  /// Confidence Rating in Percentage.
  final double? confidenceRatingInPercentage,

  /// Gets the collection of cost components.
  final List<CostComponentResponse>? costComponents,

  /// Date and Time when assessment was created.
  final String? createdTimestamp,

  /// Currency in which prices should be reported.
  final String? currency,

  /// Custom discount percentage.
  final double? discountPercentage,

  /// Gets the distribution by os name.
  final Map<String, int>? distributionByOsName,

  /// Gets the distribution distribution of sqlInstances by service pack insight.
  final Map<String, int>? distributionByServicePackInsight,

  /// Gets the distribution of sqlInstances by support status.
  final Map<String, int>? distributionBySupportStatus,

  /// Gets or sets enterprise agreement subscription id.
  final String? eaSubscriptionId,

  /// Gets the group type for the assessment.
  final String? groupType,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Gets or sets the user configurable setting to display the linux azure hybrid use
  /// benefit.
  final String? linuxAzureHybridUseBenefit,

  /// Gets or sets the aggregate Bandwidth Cost for all machines in the assessment.
  final double? monthlyBandwidthCost,

  /// Gets or sets the aggregate Compute Cost for all machines in the assessment.
  final double? monthlyComputeCost,

  /// Gets or sets the aggregate premium storage cost for all machines in the
  /// assessment.
  final double? monthlyPremiumStorageCost,

  /// Gets or sets the aggregate standard SSD storage cost for all the machines in
  /// the assessment.
  final double? monthlyStandardSsdStorageCost,

  /// Gets or sets the aggregate Storage Cost for all machines in the assessment.
  final double? monthlyStorageCost,

  /// Gets or sets the aggregate ultra storage cost for all machines in the
  /// assessment.
  final double? monthlyUltraStorageCost,

  /// The name of the resource
  final String? name,

  /// Gets or sets the Number of machines part of the assessment.
  final int? numberOfMachines,

  /// Percentile of the utilization data values to be considered while assessing
  /// machines.
  final String? percentile,

  /// Gets or sets the end time to consider performance data for assessment.
  final String? perfDataEndTime,

  /// Gets or sets the start time to consider performance data for assessment.
  final String? perfDataStartTime,

  /// Last time when rates were queried.
  final String? pricesTimestamp,

  /// The status of the last operation.
  final String? provisioningState,

  /// Gets or sets the Azure Reserved Instance - 1-Year, 3-Year.
  final String? reservedInstance,

  /// Percentage of buffer that user wants on performance metrics when recommending
  /// Azure sizes.
  final double? scalingFactor,

  /// Schema version.
  final String? schemaVersion,

  /// Assessment sizing criterion.
  final String? sizingCriterion,

  /// User configurable setting to display the Stage of Assessment.
  final String? stage,

  /// Whether assessment is in valid state and all machines have been assessed.
  final String? status,

  /// Gets or sets the Cloud suitability summary for all the machines in the
  /// assessment.
  final Map<String, int>? suitabilitySummary,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Time Range for which the historic utilization data should be considered for
  /// assessment.
  final String? timeRange,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Date and Time when assessment was last updated.
  final String? updatedTimestamp,

  /// Gets or sets the duration for which the VMs are up in the on-premises
  /// environment.
  final VmUptimeAssessmentsOperationResponse? vmUptime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentErrorSummary': ?assessmentErrorSummary,
      'assessmentType': ?assessmentType,
      'azureApiVersion': ?azureApiVersion,
      'azureDiskTypes': ?azureDiskTypes,
      'azureHybridUseBenefit': ?azureHybridUseBenefit,
      'azureLocation': ?azureLocation,
      'azureOfferCode': ?azureOfferCode,
      'azurePricingTier': ?azurePricingTier,
      'azureStorageRedundancy': ?azureStorageRedundancy,
      'azureVmFamilies': ?azureVmFamilies,
      'confidenceRatingInPercentage': ?confidenceRatingInPercentage,
      'costComponents': ?switch (costComponents) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<CostComponentResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'createdTimestamp': ?createdTimestamp,
      'currency': ?currency,
      'discountPercentage': ?discountPercentage,
      'distributionByOsName': ?distributionByOsName,
      'distributionByServicePackInsight': ?distributionByServicePackInsight,
      'distributionBySupportStatus': ?distributionBySupportStatus,
      'eaSubscriptionId': ?eaSubscriptionId,
      'groupType': ?groupType,
      'id': ?id,
      'linuxAzureHybridUseBenefit': ?linuxAzureHybridUseBenefit,
      'monthlyBandwidthCost': ?monthlyBandwidthCost,
      'monthlyComputeCost': ?monthlyComputeCost,
      'monthlyPremiumStorageCost': ?monthlyPremiumStorageCost,
      'monthlyStandardSsdStorageCost': ?monthlyStandardSsdStorageCost,
      'monthlyStorageCost': ?monthlyStorageCost,
      'monthlyUltraStorageCost': ?monthlyUltraStorageCost,
      'name': ?name,
      'numberOfMachines': ?numberOfMachines,
      'percentile': ?percentile,
      'perfDataEndTime': ?perfDataEndTime,
      'perfDataStartTime': ?perfDataStartTime,
      'pricesTimestamp': ?pricesTimestamp,
      'provisioningState': ?provisioningState,
      'reservedInstance': ?reservedInstance,
      'scalingFactor': ?scalingFactor,
      'schemaVersion': ?schemaVersion,
      'sizingCriterion': ?sizingCriterion,
      'stage': ?stage,
      'status': ?status,
      'suitabilitySummary': ?suitabilitySummary,
      'systemData': ?systemData?.toMap(),
      'timeRange': ?timeRange,
      'type': ?type,
      'updatedTimestamp': ?updatedTimestamp,
      'vmUptime': ?vmUptime?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentErrorSummary: pulumi.decodeOptional(
        map['assessmentErrorSummary'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      assessmentType: pulumi.decodeOptional(
        map['assessmentType'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureDiskTypes: pulumi.decodeOptional(
        map['azureDiskTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureHybridUseBenefit: pulumi.decodeOptional(
        map['azureHybridUseBenefit'],
        pulumi.decodeString,
      ),
      azureLocation: pulumi.decodeOptional(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      azureOfferCode: pulumi.decodeOptional(
        map['azureOfferCode'],
        pulumi.decodeString,
      ),
      azurePricingTier: pulumi.decodeOptional(
        map['azurePricingTier'],
        pulumi.decodeString,
      ),
      azureStorageRedundancy: pulumi.decodeOptional(
        map['azureStorageRedundancy'],
        pulumi.decodeString,
      ),
      azureVmFamilies: pulumi.decodeOptional(
        map['azureVmFamilies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      confidenceRatingInPercentage: pulumi.decodeOptional(
        map['confidenceRatingInPercentage'],
        pulumi.decodeNumber,
      ),
      costComponents: pulumi.decodeOptional(
        map['costComponents'],
        (value) =>
            pulumi.decodeObjectList(value, CostComponentResponse.fromMap),
      ),
      createdTimestamp: pulumi.decodeOptional(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      currency: pulumi.decodeOptional(map['currency'], pulumi.decodeString),
      discountPercentage: pulumi.decodeOptional(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      distributionByOsName: pulumi.decodeOptional(
        map['distributionByOsName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      distributionByServicePackInsight: pulumi.decodeOptional(
        map['distributionByServicePackInsight'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      distributionBySupportStatus: pulumi.decodeOptional(
        map['distributionBySupportStatus'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      eaSubscriptionId: pulumi.decodeOptional(
        map['eaSubscriptionId'],
        pulumi.decodeString,
      ),
      groupType: pulumi.decodeOptional(map['groupType'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      linuxAzureHybridUseBenefit: pulumi.decodeOptional(
        map['linuxAzureHybridUseBenefit'],
        pulumi.decodeString,
      ),
      monthlyBandwidthCost: pulumi.decodeOptional(
        map['monthlyBandwidthCost'],
        pulumi.decodeNumber,
      ),
      monthlyComputeCost: pulumi.decodeOptional(
        map['monthlyComputeCost'],
        pulumi.decodeNumber,
      ),
      monthlyPremiumStorageCost: pulumi.decodeOptional(
        map['monthlyPremiumStorageCost'],
        pulumi.decodeNumber,
      ),
      monthlyStandardSsdStorageCost: pulumi.decodeOptional(
        map['monthlyStandardSsdStorageCost'],
        pulumi.decodeNumber,
      ),
      monthlyStorageCost: pulumi.decodeOptional(
        map['monthlyStorageCost'],
        pulumi.decodeNumber,
      ),
      monthlyUltraStorageCost: pulumi.decodeOptional(
        map['monthlyUltraStorageCost'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      numberOfMachines: pulumi.decodeOptional(
        map['numberOfMachines'],
        pulumi.decodeInt,
      ),
      percentile: pulumi.decodeOptional(map['percentile'], pulumi.decodeString),
      perfDataEndTime: pulumi.decodeOptional(
        map['perfDataEndTime'],
        pulumi.decodeString,
      ),
      perfDataStartTime: pulumi.decodeOptional(
        map['perfDataStartTime'],
        pulumi.decodeString,
      ),
      pricesTimestamp: pulumi.decodeOptional(
        map['pricesTimestamp'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reservedInstance: pulumi.decodeOptional(
        map['reservedInstance'],
        pulumi.decodeString,
      ),
      scalingFactor: pulumi.decodeOptional(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
      schemaVersion: pulumi.decodeOptional(
        map['schemaVersion'],
        pulumi.decodeString,
      ),
      sizingCriterion: pulumi.decodeOptional(
        map['sizingCriterion'],
        pulumi.decodeString,
      ),
      stage: pulumi.decodeOptional(map['stage'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      suitabilitySummary: pulumi.decodeOptional(
        map['suitabilitySummary'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      timeRange: pulumi.decodeOptional(map['timeRange'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedTimestamp: pulumi.decodeOptional(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
      vmUptime: pulumi.decodeNullableObject(
        map['vmUptime'],
        VmUptimeAssessmentsOperationResponse.fromMap,
      ),
    );
  }
}
