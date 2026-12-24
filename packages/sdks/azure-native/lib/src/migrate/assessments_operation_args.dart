// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vm_uptime.dart';

/// {@template pulumi_migrate_assessments_operation_args_doc}
/// The set of arguments for AssessmentsOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_assessments_operation_args_doc}
class const AssessmentsOperationArgs({
  /// Machine Assessment ARM name
  final pulumi.Input<String?>? assessmentName,

  /// Gets or sets the azure storage type. Premium, Standard etc.
  final pulumi.Input<List<dynamic>?>? azureDiskTypes,

  /// Gets or sets the user configurable setting to display the azure hybrid use
  /// benefit.
  final pulumi.Input<dynamic>? azureHybridUseBenefit,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final pulumi.Input<String?>? azureLocation,

  /// Azure Offer Code.
  final pulumi.Input<dynamic>? azureOfferCode,

  /// Gets or sets Azure Pricing Tier - Free, Basic, etc.
  final pulumi.Input<dynamic>? azurePricingTier,

  /// Gets or sets the Azure Storage Redundancy. Example: Locally Redundant Storage.
  final pulumi.Input<dynamic>? azureStorageRedundancy,

  /// Gets or sets the Azure VM families.
  final pulumi.Input<List<dynamic>?>? azureVmFamilies,

  /// Currency in which prices should be reported.
  final pulumi.Input<dynamic>? currency,

  /// Custom discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// Gets or sets enterprise agreement subscription id.
  final pulumi.Input<String?>? eaSubscriptionId,

  /// Group ARM name
  required final pulumi.Input<String> groupName,

  /// Gets or sets the user configurable setting to display the linux azure hybrid use
  /// benefit.
  final pulumi.Input<dynamic>? linuxAzureHybridUseBenefit,

  /// Percentile of the utilization data values to be considered while assessing
  /// machines.
  final pulumi.Input<dynamic>? percentile,

  /// Gets or sets the end time to consider performance data for assessment.
  final pulumi.Input<String?>? perfDataEndTime,

  /// Gets or sets the start time to consider performance data for assessment.
  final pulumi.Input<String?>? perfDataStartTime,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The status of the last operation.
  final pulumi.Input<dynamic>? provisioningState,

  /// Gets or sets the Azure Reserved Instance - 1-Year, 3-Year.
  final pulumi.Input<dynamic>? reservedInstance,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Percentage of buffer that user wants on performance metrics when recommending
  /// Azure sizes.
  final pulumi.Input<double?>? scalingFactor,

  /// Assessment sizing criterion.
  final pulumi.Input<dynamic>? sizingCriterion,

  /// Time Range for which the historic utilization data should be considered for
  /// assessment.
  final pulumi.Input<dynamic>? timeRange,

  /// Gets or sets the duration for which the VMs are up in the on-premises
  /// environment.
  final pulumi.Input<VmUptime?>? vmUptime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentName': ?assessmentName,
      'azureDiskTypes': ?azureDiskTypes,
      'azureHybridUseBenefit': ?azureHybridUseBenefit,
      'azureLocation': ?azureLocation,
      'azureOfferCode': ?azureOfferCode,
      'azurePricingTier': ?azurePricingTier,
      'azureStorageRedundancy': ?azureStorageRedundancy,
      'azureVmFamilies': ?azureVmFamilies,
      'currency': ?currency,
      'discountPercentage': ?discountPercentage,
      'eaSubscriptionId': ?eaSubscriptionId,
      'groupName': groupName,
      'linuxAzureHybridUseBenefit': ?linuxAzureHybridUseBenefit,
      'percentile': ?percentile,
      'perfDataEndTime': ?perfDataEndTime,
      'perfDataStartTime': ?perfDataStartTime,
      'projectName': projectName,
      'provisioningState': ?provisioningState,
      'reservedInstance': ?reservedInstance,
      'resourceGroupName': resourceGroupName,
      'scalingFactor': ?scalingFactor,
      'sizingCriterion': ?sizingCriterion,
      'timeRange': ?timeRange,
      'vmUptime':
          ?pulumi.Input.mapOptionalInputValue<VmUptime, Map<String, dynamic>>(
            vmUptime,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentName: pulumi.decodeOptionalInput(
        map['assessmentName'],
        pulumi.decodeString,
      ),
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
      azureOfferCode: pulumi.decodeOptionalInput(
        map['azureOfferCode'],
        (value) => value,
      ),
      azurePricingTier: pulumi.decodeOptionalInput(
        map['azurePricingTier'],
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
      currency: pulumi.decodeOptionalInput(map['currency'], (value) => value),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      eaSubscriptionId: pulumi.decodeOptionalInput(
        map['eaSubscriptionId'],
        pulumi.decodeString,
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      linuxAzureHybridUseBenefit: pulumi.decodeOptionalInput(
        map['linuxAzureHybridUseBenefit'],
        (value) => value,
      ),
      percentile: pulumi.decodeOptionalInput(
        map['percentile'],
        (value) => value,
      ),
      perfDataEndTime: pulumi.decodeOptionalInput(
        map['perfDataEndTime'],
        pulumi.decodeString,
      ),
      perfDataStartTime: pulumi.decodeOptionalInput(
        map['perfDataStartTime'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      reservedInstance: pulumi.decodeOptionalInput(
        map['reservedInstance'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scalingFactor: pulumi.decodeOptionalInput(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
      sizingCriterion: pulumi.decodeOptionalInput(
        map['sizingCriterion'],
        (value) => value,
      ),
      timeRange: pulumi.decodeOptionalInput(map['timeRange'], (value) => value),
      vmUptime: pulumi.decodeOptionalObjectInput(
        map['vmUptime'],
        VmUptime.fromMap,
      ),
    );
  }
}
