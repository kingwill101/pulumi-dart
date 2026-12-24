// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_svc_container_settings_response.dart';
import 'app_svc_native_settings_response.dart';
import 'discovered_entity_light_summary_response.dart';
import 'entity_uptime_response.dart';
import 'system_data_response.dart';

/// Result data returned by getWebAppAssessmentV2Operation.
class const GetWebAppAssessmentV2OperationResult({
  /// Gets or sets user configurable app service container database settings.
  final AppSvcContainerSettingsResponse? appSvcContainerSettings,

  /// Gets or sets user configurable app service native settings.
  final AppSvcNativeSettingsResponse? appSvcNativeSettings,

  /// Assessment type of the assessment.
  final String? assessmentType,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final String? azureLocation,

  /// Azure Offer Code.
  final String? azureOfferCode,

  /// Gets or sets a value indicating azure security offering type.
  final String? azureSecurityOfferingType,

  /// Confidence Rating in Percentage.
  final double? confidenceRatingInPercentage,

  /// Date and Time when assessment was created.
  final String? createdTimestamp,

  /// Currency in which prices should be reported.
  final String? currency,

  /// Custom discount percentage.
  final double? discountPercentage,

  /// Gets or sets user configurable discovered entity settings.
  final DiscoveredEntityLightSummaryResponse? discoveredEntityLightSummary,

  /// Gets or sets the Enterprise agreement subscription id.
  final String? eaSubscriptionId,

  /// Gets or sets the duration for which the entity (Web app, VMs) are up in the
  /// on-premises environment.
  final EntityUptimeResponse? entityUptime,

  /// Gets or sets user configurable setting to display the environment type.
  final String? environmentType,

  /// Gets the group type for the assessment.
  final String? groupType,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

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

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Time Range for which the historic utilization data should be considered for
  /// assessment.
  final String? timeRange,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Date and Time when assessment was last updated.
  final String? updatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSvcContainerSettings': ?appSvcContainerSettings?.toMap(),
      'appSvcNativeSettings': ?appSvcNativeSettings?.toMap(),
      'assessmentType': ?assessmentType,
      'azureApiVersion': ?azureApiVersion,
      'azureLocation': ?azureLocation,
      'azureOfferCode': ?azureOfferCode,
      'azureSecurityOfferingType': ?azureSecurityOfferingType,
      'confidenceRatingInPercentage': ?confidenceRatingInPercentage,
      'createdTimestamp': ?createdTimestamp,
      'currency': ?currency,
      'discountPercentage': ?discountPercentage,
      'discoveredEntityLightSummary': ?discoveredEntityLightSummary?.toMap(),
      'eaSubscriptionId': ?eaSubscriptionId,
      'entityUptime': ?entityUptime?.toMap(),
      'environmentType': ?environmentType,
      'groupType': ?groupType,
      'id': ?id,
      'name': ?name,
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
      'systemData': ?systemData?.toMap(),
      'timeRange': ?timeRange,
      'type': ?type,
      'updatedTimestamp': ?updatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSvcContainerSettings: pulumi.decodeNullableObject(
        map['appSvcContainerSettings'],
        AppSvcContainerSettingsResponse.fromMap,
      ),
      appSvcNativeSettings: pulumi.decodeNullableObject(
        map['appSvcNativeSettings'],
        AppSvcNativeSettingsResponse.fromMap,
      ),
      assessmentType: pulumi.decodeOptional(
        map['assessmentType'],
        pulumi.decodeString,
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
      azureSecurityOfferingType: pulumi.decodeOptional(
        map['azureSecurityOfferingType'],
        pulumi.decodeString,
      ),
      confidenceRatingInPercentage: pulumi.decodeOptional(
        map['confidenceRatingInPercentage'],
        pulumi.decodeNumber,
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
      discoveredEntityLightSummary: pulumi.decodeNullableObject(
        map['discoveredEntityLightSummary'],
        DiscoveredEntityLightSummaryResponse.fromMap,
      ),
      eaSubscriptionId: pulumi.decodeOptional(
        map['eaSubscriptionId'],
        pulumi.decodeString,
      ),
      entityUptime: pulumi.decodeNullableObject(
        map['entityUptime'],
        EntityUptimeResponse.fromMap,
      ),
      environmentType: pulumi.decodeOptional(
        map['environmentType'],
        pulumi.decodeString,
      ),
      groupType: pulumi.decodeOptional(map['groupType'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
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
    );
  }
}
