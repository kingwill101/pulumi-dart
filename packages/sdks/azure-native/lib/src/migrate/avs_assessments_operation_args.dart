// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_avs_assessments_operation_args_doc}
/// The set of arguments for AvsAssessmentsOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_avs_assessments_operation_args_doc}
class const AvsAssessmentsOperationArgs({
  /// AVS Assessment ARM name
  final pulumi.Input<String?>? assessmentName,

  /// AVS Assessment Scenario.
  final pulumi.Input<dynamic>? avsAssessmentScenario,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final pulumi.Input<dynamic>? azureLocation,

  /// Azure Offer code according to which cost estimation is done.
  final pulumi.Input<dynamic>? azureOfferCode,

  /// Percentage of CPU capacity reserved for processing additional workloads.
  final pulumi.Input<double?>? cpuHeadroom,

  /// Currency in which prices should be reported.
  final pulumi.Input<dynamic>? currency,

  /// De-duplication compression.
  final pulumi.Input<double?>? dedupeCompression,

  /// Custom discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// List of AVS external storage types.
  final pulumi.Input<List<dynamic>?>? externalStorageTypes,

  /// Failures to tolerate and RAID level in a common property.
  final pulumi.Input<dynamic>? failuresToTolerateAndRaidLevel,

  /// List of Failures to tolerate and RAID levels in a common property.
  final pulumi.Input<List<dynamic>?>? failuresToTolerateAndRaidLevelList,

  /// Group ARM name
  required final pulumi.Input<String> groupName,

  /// Is Stretch Cluster Enabled.
  final pulumi.Input<bool?>? isStretchClusterEnabled,

  /// Is VCF license applied
  final pulumi.Input<bool?>? isVcfByolEnabled,

  /// Memory overcommit.
  final pulumi.Input<double?>? memOvercommit,

  /// AVS node type.
  final pulumi.Input<dynamic>? nodeType,

  /// AVS node types.
  final pulumi.Input<List<dynamic>?>? nodeTypes,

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

  /// Reserved instance.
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

  /// VCPU over subscription.
  final pulumi.Input<double?>? vcpuOversubscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentName': ?assessmentName,
      'avsAssessmentScenario': ?avsAssessmentScenario,
      'azureLocation': ?azureLocation,
      'azureOfferCode': ?azureOfferCode,
      'cpuHeadroom': ?cpuHeadroom,
      'currency': ?currency,
      'dedupeCompression': ?dedupeCompression,
      'discountPercentage': ?discountPercentage,
      'externalStorageTypes': ?externalStorageTypes,
      'failuresToTolerateAndRaidLevel': ?failuresToTolerateAndRaidLevel,
      'failuresToTolerateAndRaidLevelList': ?failuresToTolerateAndRaidLevelList,
      'groupName': groupName,
      'isStretchClusterEnabled': ?isStretchClusterEnabled,
      'isVcfByolEnabled': ?isVcfByolEnabled,
      'memOvercommit': ?memOvercommit,
      'nodeType': ?nodeType,
      'nodeTypes': ?nodeTypes,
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
      'vcpuOversubscription': ?vcpuOversubscription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentName: pulumi.decodeOptionalInput(
        map['assessmentName'],
        pulumi.decodeString,
      ),
      avsAssessmentScenario: pulumi.decodeOptionalInput(
        map['avsAssessmentScenario'],
        (value) => value,
      ),
      azureLocation: pulumi.decodeOptionalInput(
        map['azureLocation'],
        (value) => value,
      ),
      azureOfferCode: pulumi.decodeOptionalInput(
        map['azureOfferCode'],
        (value) => value,
      ),
      cpuHeadroom: pulumi.decodeOptionalInput(
        map['cpuHeadroom'],
        pulumi.decodeNumber,
      ),
      currency: pulumi.decodeOptionalInput(map['currency'], (value) => value),
      dedupeCompression: pulumi.decodeOptionalInput(
        map['dedupeCompression'],
        pulumi.decodeNumber,
      ),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      externalStorageTypes: pulumi.decodeOptionalInput(
        map['externalStorageTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      failuresToTolerateAndRaidLevel: pulumi.decodeOptionalInput(
        map['failuresToTolerateAndRaidLevel'],
        (value) => value,
      ),
      failuresToTolerateAndRaidLevelList: pulumi.decodeOptionalInput(
        map['failuresToTolerateAndRaidLevelList'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      isStretchClusterEnabled: pulumi.decodeOptionalInput(
        map['isStretchClusterEnabled'],
        pulumi.decodeBool,
      ),
      isVcfByolEnabled: pulumi.decodeOptionalInput(
        map['isVcfByolEnabled'],
        pulumi.decodeBool,
      ),
      memOvercommit: pulumi.decodeOptionalInput(
        map['memOvercommit'],
        pulumi.decodeNumber,
      ),
      nodeType: pulumi.decodeOptionalInput(map['nodeType'], (value) => value),
      nodeTypes: pulumi.decodeOptionalInput(
        map['nodeTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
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
      vcpuOversubscription: pulumi.decodeOptionalInput(
        map['vcpuOversubscription'],
        pulumi.decodeNumber,
      ),
    );
  }
}
