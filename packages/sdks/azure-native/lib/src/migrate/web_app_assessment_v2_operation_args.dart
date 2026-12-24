// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_svc_container_settings.dart';
import 'app_svc_native_settings.dart';
import 'discovered_entity_light_summary.dart';
import 'entity_uptime.dart';

/// {@template pulumi_migrate_web_app_assessment_v2_operation_args_doc}
/// The set of arguments for WebAppAssessmentV2Operation.
/// {@endtemplate}
/// {@macro pulumi_migrate_web_app_assessment_v2_operation_args_doc}
class const WebAppAssessmentV2OperationArgs({
  /// Gets or sets user configurable app service container database settings.
  final pulumi.Input<AppSvcContainerSettings?>? appSvcContainerSettings,

  /// Gets or sets user configurable app service native settings.
  final pulumi.Input<AppSvcNativeSettings?>? appSvcNativeSettings,

  /// Web app Assessment arm name.
  final pulumi.Input<String?>? assessmentName,

  /// Assessment type of the assessment.
  final pulumi.Input<dynamic>? assessmentType,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final pulumi.Input<String?>? azureLocation,

  /// Azure Offer Code.
  final pulumi.Input<dynamic>? azureOfferCode,

  /// Gets or sets a value indicating azure security offering type.
  final pulumi.Input<dynamic>? azureSecurityOfferingType,

  /// Confidence Rating in Percentage.
  final pulumi.Input<double?>? confidenceRatingInPercentage,

  /// Currency in which prices should be reported.
  final pulumi.Input<dynamic>? currency,

  /// Custom discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// Gets or sets user configurable discovered entity settings.
  final pulumi.Input<DiscoveredEntityLightSummary?>?
  discoveredEntityLightSummary,

  /// Gets or sets the Enterprise agreement subscription id.
  final pulumi.Input<String?>? eaSubscriptionId,

  /// Gets or sets the duration for which the entity (Web app, VMs) are up in the
  /// on-premises environment.
  final pulumi.Input<EntityUptime?>? entityUptime,

  /// Gets or sets user configurable setting to display the environment type.
  final pulumi.Input<dynamic>? environmentType,

  /// Group ARM name
  required final pulumi.Input<String> groupName,

  /// Gets the group type for the assessment.
  final pulumi.Input<dynamic>? groupType,

  /// Percentile of the utilization data values to be considered while assessing
  /// machines.
  final pulumi.Input<dynamic>? percentile,

  /// Gets or sets the end time to consider performance data for assessment.
  final pulumi.Input<String?>? perfDataEndTime,

  /// Gets or sets the start time to consider performance data for assessment.
  final pulumi.Input<String?>? perfDataStartTime,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSvcContainerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppSvcContainerSettings,
            Map<String, dynamic>
          >(appSvcContainerSettings, (value) => value.toMap()),
      'appSvcNativeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppSvcNativeSettings,
            Map<String, dynamic>
          >(appSvcNativeSettings, (value) => value.toMap()),
      'assessmentName': ?assessmentName,
      'assessmentType': ?assessmentType,
      'azureLocation': ?azureLocation,
      'azureOfferCode': ?azureOfferCode,
      'azureSecurityOfferingType': ?azureSecurityOfferingType,
      'confidenceRatingInPercentage': ?confidenceRatingInPercentage,
      'currency': ?currency,
      'discountPercentage': ?discountPercentage,
      'discoveredEntityLightSummary':
          ?pulumi.Input.mapOptionalInputValue<
            DiscoveredEntityLightSummary,
            Map<String, dynamic>
          >(discoveredEntityLightSummary, (value) => value.toMap()),
      'eaSubscriptionId': ?eaSubscriptionId,
      'entityUptime':
          ?pulumi.Input.mapOptionalInputValue<
            EntityUptime,
            Map<String, dynamic>
          >(entityUptime, (value) => value.toMap()),
      'environmentType': ?environmentType,
      'groupName': groupName,
      'groupType': ?groupType,
      'percentile': ?percentile,
      'perfDataEndTime': ?perfDataEndTime,
      'perfDataStartTime': ?perfDataStartTime,
      'projectName': projectName,
      'reservedInstance': ?reservedInstance,
      'resourceGroupName': resourceGroupName,
      'scalingFactor': ?scalingFactor,
      'sizingCriterion': ?sizingCriterion,
      'timeRange': ?timeRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSvcContainerSettings: pulumi.decodeOptionalObjectInput(
        map['appSvcContainerSettings'],
        AppSvcContainerSettings.fromMap,
      ),
      appSvcNativeSettings: pulumi.decodeOptionalObjectInput(
        map['appSvcNativeSettings'],
        AppSvcNativeSettings.fromMap,
      ),
      assessmentName: pulumi.decodeOptionalInput(
        map['assessmentName'],
        pulumi.decodeString,
      ),
      assessmentType: pulumi.decodeOptionalInput(
        map['assessmentType'],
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
      azureSecurityOfferingType: pulumi.decodeOptionalInput(
        map['azureSecurityOfferingType'],
        (value) => value,
      ),
      confidenceRatingInPercentage: pulumi.decodeOptionalInput(
        map['confidenceRatingInPercentage'],
        pulumi.decodeNumber,
      ),
      currency: pulumi.decodeOptionalInput(map['currency'], (value) => value),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      discoveredEntityLightSummary: pulumi.decodeOptionalObjectInput(
        map['discoveredEntityLightSummary'],
        DiscoveredEntityLightSummary.fromMap,
      ),
      eaSubscriptionId: pulumi.decodeOptionalInput(
        map['eaSubscriptionId'],
        pulumi.decodeString,
      ),
      entityUptime: pulumi.decodeOptionalObjectInput(
        map['entityUptime'],
        EntityUptime.fromMap,
      ),
      environmentType: pulumi.decodeOptionalInput(
        map['environmentType'],
        (value) => value,
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      groupType: pulumi.decodeOptionalInput(map['groupType'], (value) => value),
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
    );
  }
}
