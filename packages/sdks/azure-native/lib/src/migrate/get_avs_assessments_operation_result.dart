// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'avs_estimated_external_storage_response.dart';
import 'avs_estimated_network_response.dart';
import 'avs_estimated_node_response.dart';
import 'cost_component_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAvsAssessmentsOperation.
class const GetAvsAssessmentsOperationResult({
  /// Gets the assessment error summary.
  /// This is the number of machines
  /// affected by each type of error in this assessment.
  final Map<String, int>? assessmentErrorSummary,

  /// Assessment type of the assessment.
  final String? assessmentType,

  /// AVS Assessment Scenario.
  final String? avsAssessmentScenario,

  /// Estimated External Storage for Assessment.
  final List<AvsEstimatedExternalStorageResponse>? avsEstimatedExternalStorages,

  /// Estimated External Storage for Assessment.
  final List<AvsEstimatedNetworkResponse>? avsEstimatedNetworks,

  /// Estimated AVS SKU for Assessment.
  final List<AvsEstimatedNodeResponse>? avsEstimatedNodes,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final String? azureLocation,

  /// Azure Offer code according to which cost estimation is done.
  final String? azureOfferCode,

  /// Confidence Rating in Percentage.
  final double? confidenceRatingInPercentage,

  /// collection of cost components.
  final List<CostComponentResponse>? costComponents,

  /// Percentage of CPU capacity reserved for processing additional workloads.
  final double? cpuHeadroom,

  /// Predicted CPU utilization.
  final double? cpuUtilization,

  /// Date and Time when assessment was created.
  final String? createdTimestamp,

  /// Currency in which prices should be reported.
  final String? currency,

  /// De-duplication compression.
  final double? dedupeCompression,

  /// Custom discount percentage.
  final double? discountPercentage,

  /// List of AVS external storage types.
  final List<String>? externalStorageTypes,

  /// Failures to tolerate and RAID level in a common property.
  final String? failuresToTolerateAndRaidLevel,

  /// List of Failures to tolerate and RAID levels in a common property.
  final List<String>? failuresToTolerateAndRaidLevelList,

  /// Gets the group type for the assessment.
  final String? groupType,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Is Stretch Cluster Enabled.
  final bool? isStretchClusterEnabled,

  /// Is VCF license applied
  final bool? isVcfByolEnabled,

  /// Limiting factor.
  final String? limitingFactor,

  /// Memory overcommit.
  final double? memOvercommit,

  /// The name of the resource
  final String? name,

  /// AVS node type.
  final String? nodeType,

  /// AVS node types.
  final List<String>? nodeTypes,

  /// Number of machines part of the assessment.
  final int? numberOfMachines,

  /// Recommended number of nodes.
  final int? numberOfNodes,

  /// Percentile of the utilization data values to be considered while assessing
  /// machines.
  final String? percentile,

  /// Gets or sets the end time to consider performance data for assessment.
  final String? perfDataEndTime,

  /// Gets or sets the start time to consider performance data for assessment.
  final String? perfDataStartTime,

  /// Time when the Azure Prices were queried. Date-Time represented in ISO-8601
  /// format.
  final String? pricesTimestamp,

  /// The status of the last operation.
  final String? provisioningState,

  /// Predicted RAM utilization.
  final double? ramUtilization,

  /// Reserved instance.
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

  /// Predicted storage utilization.
  final double? storageUtilization,

  /// Gets or sets the Assessment cloud suitability.
  final String? suitability,

  /// Gets or sets the Assessment suitability explanation.
  final String? suitabilityExplanation,

  /// Cloud suitability summary for all the machines in the assessment.
  final Map<String, int>? suitabilitySummary,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Time Range for which the historic utilization data should be considered for
  /// assessment.
  final String? timeRange,

  /// Predicted total CPU cores used.
  final double? totalCpuCores,

  /// Total monthly cost.
  final double? totalMonthlyCost,

  /// Predicted total RAM used in GB.
  final double? totalRamInGB,

  /// Predicted total Storage used in GB.
  final double? totalStorageInGB,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Date and Time when assessment was last updated.
  final String? updatedTimestamp,

  /// VCPU over subscription.
  final double? vcpuOversubscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentErrorSummary': ?assessmentErrorSummary,
      'assessmentType': ?assessmentType,
      'avsAssessmentScenario': ?avsAssessmentScenario,
      'avsEstimatedExternalStorages': ?switch (avsEstimatedExternalStorages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AvsEstimatedExternalStorageResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'avsEstimatedNetworks': ?switch (avsEstimatedNetworks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AvsEstimatedNetworkResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'avsEstimatedNodes': ?switch (avsEstimatedNodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AvsEstimatedNodeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'azureLocation': ?azureLocation,
      'azureOfferCode': ?azureOfferCode,
      'confidenceRatingInPercentage': ?confidenceRatingInPercentage,
      'costComponents': ?switch (costComponents) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<CostComponentResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'cpuHeadroom': ?cpuHeadroom,
      'cpuUtilization': ?cpuUtilization,
      'createdTimestamp': ?createdTimestamp,
      'currency': ?currency,
      'dedupeCompression': ?dedupeCompression,
      'discountPercentage': ?discountPercentage,
      'externalStorageTypes': ?externalStorageTypes,
      'failuresToTolerateAndRaidLevel': ?failuresToTolerateAndRaidLevel,
      'failuresToTolerateAndRaidLevelList': ?failuresToTolerateAndRaidLevelList,
      'groupType': ?groupType,
      'id': ?id,
      'isStretchClusterEnabled': ?isStretchClusterEnabled,
      'isVcfByolEnabled': ?isVcfByolEnabled,
      'limitingFactor': ?limitingFactor,
      'memOvercommit': ?memOvercommit,
      'name': ?name,
      'nodeType': ?nodeType,
      'nodeTypes': ?nodeTypes,
      'numberOfMachines': ?numberOfMachines,
      'numberOfNodes': ?numberOfNodes,
      'percentile': ?percentile,
      'perfDataEndTime': ?perfDataEndTime,
      'perfDataStartTime': ?perfDataStartTime,
      'pricesTimestamp': ?pricesTimestamp,
      'provisioningState': ?provisioningState,
      'ramUtilization': ?ramUtilization,
      'reservedInstance': ?reservedInstance,
      'scalingFactor': ?scalingFactor,
      'schemaVersion': ?schemaVersion,
      'sizingCriterion': ?sizingCriterion,
      'stage': ?stage,
      'status': ?status,
      'storageUtilization': ?storageUtilization,
      'suitability': ?suitability,
      'suitabilityExplanation': ?suitabilityExplanation,
      'suitabilitySummary': ?suitabilitySummary,
      'systemData': ?systemData?.toMap(),
      'timeRange': ?timeRange,
      'totalCpuCores': ?totalCpuCores,
      'totalMonthlyCost': ?totalMonthlyCost,
      'totalRamInGB': ?totalRamInGB,
      'totalStorageInGB': ?totalStorageInGB,
      'type': ?type,
      'updatedTimestamp': ?updatedTimestamp,
      'vcpuOversubscription': ?vcpuOversubscription,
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
      avsAssessmentScenario: pulumi.decodeOptional(
        map['avsAssessmentScenario'],
        pulumi.decodeString,
      ),
      avsEstimatedExternalStorages: pulumi.decodeOptional(
        map['avsEstimatedExternalStorages'],
        (value) => pulumi.decodeObjectList(
          value,
          AvsEstimatedExternalStorageResponse.fromMap,
        ),
      ),
      avsEstimatedNetworks: pulumi.decodeOptional(
        map['avsEstimatedNetworks'],
        (value) =>
            pulumi.decodeObjectList(value, AvsEstimatedNetworkResponse.fromMap),
      ),
      avsEstimatedNodes: pulumi.decodeOptional(
        map['avsEstimatedNodes'],
        (value) =>
            pulumi.decodeObjectList(value, AvsEstimatedNodeResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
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
      confidenceRatingInPercentage: pulumi.decodeOptional(
        map['confidenceRatingInPercentage'],
        pulumi.decodeNumber,
      ),
      costComponents: pulumi.decodeOptional(
        map['costComponents'],
        (value) =>
            pulumi.decodeObjectList(value, CostComponentResponse.fromMap),
      ),
      cpuHeadroom: pulumi.decodeOptional(
        map['cpuHeadroom'],
        pulumi.decodeNumber,
      ),
      cpuUtilization: pulumi.decodeOptional(
        map['cpuUtilization'],
        pulumi.decodeNumber,
      ),
      createdTimestamp: pulumi.decodeOptional(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      currency: pulumi.decodeOptional(map['currency'], pulumi.decodeString),
      dedupeCompression: pulumi.decodeOptional(
        map['dedupeCompression'],
        pulumi.decodeNumber,
      ),
      discountPercentage: pulumi.decodeOptional(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      externalStorageTypes: pulumi.decodeOptional(
        map['externalStorageTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      failuresToTolerateAndRaidLevel: pulumi.decodeOptional(
        map['failuresToTolerateAndRaidLevel'],
        pulumi.decodeString,
      ),
      failuresToTolerateAndRaidLevelList: pulumi.decodeOptional(
        map['failuresToTolerateAndRaidLevelList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupType: pulumi.decodeOptional(map['groupType'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isStretchClusterEnabled: pulumi.decodeOptional(
        map['isStretchClusterEnabled'],
        pulumi.decodeBool,
      ),
      isVcfByolEnabled: pulumi.decodeOptional(
        map['isVcfByolEnabled'],
        pulumi.decodeBool,
      ),
      limitingFactor: pulumi.decodeOptional(
        map['limitingFactor'],
        pulumi.decodeString,
      ),
      memOvercommit: pulumi.decodeOptional(
        map['memOvercommit'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeType: pulumi.decodeOptional(map['nodeType'], pulumi.decodeString),
      nodeTypes: pulumi.decodeOptional(
        map['nodeTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      numberOfMachines: pulumi.decodeOptional(
        map['numberOfMachines'],
        pulumi.decodeInt,
      ),
      numberOfNodes: pulumi.decodeOptional(
        map['numberOfNodes'],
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
      ramUtilization: pulumi.decodeOptional(
        map['ramUtilization'],
        pulumi.decodeNumber,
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
      storageUtilization: pulumi.decodeOptional(
        map['storageUtilization'],
        pulumi.decodeNumber,
      ),
      suitability: pulumi.decodeOptional(
        map['suitability'],
        pulumi.decodeString,
      ),
      suitabilityExplanation: pulumi.decodeOptional(
        map['suitabilityExplanation'],
        pulumi.decodeString,
      ),
      suitabilitySummary: pulumi.decodeOptional(
        map['suitabilitySummary'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      timeRange: pulumi.decodeOptional(map['timeRange'], pulumi.decodeString),
      totalCpuCores: pulumi.decodeOptional(
        map['totalCpuCores'],
        pulumi.decodeNumber,
      ),
      totalMonthlyCost: pulumi.decodeOptional(
        map['totalMonthlyCost'],
        pulumi.decodeNumber,
      ),
      totalRamInGB: pulumi.decodeOptional(
        map['totalRamInGB'],
        pulumi.decodeNumber,
      ),
      totalStorageInGB: pulumi.decodeOptional(
        map['totalStorageInGB'],
        pulumi.decodeNumber,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedTimestamp: pulumi.decodeOptional(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
      vcpuOversubscription: pulumi.decodeOptional(
        map['vcpuOversubscription'],
        pulumi.decodeNumber,
      ),
    );
  }
}
