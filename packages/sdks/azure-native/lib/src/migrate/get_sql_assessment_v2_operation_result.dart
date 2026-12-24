// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_uptime_response.dart';
import 'sql_db_settings_response.dart';
import 'sql_mi_settings_response.dart';
import 'sql_vm_settings_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSqlAssessmentV2Operation.
class const GetSqlAssessmentV2OperationResult({
  /// Assessment type of the assessment.
  final String? assessmentType,

  /// Gets or sets user preference indicating intent of async commit mode.
  final String? asyncCommitModeIntent,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final String? azureLocation,

  /// Azure Offer Code.
  final String? azureOfferCode,

  /// Gets or sets Azure Offer Code for VM.
  final String? azureOfferCodeForVm,

  /// Gets or sets a value indicating azure security offering type.
  final String? azureSecurityOfferingType,

  /// Gets or sets user configurable SQL database settings.
  final SqlDbSettingsResponse? azureSqlDatabaseSettings,

  /// Gets or sets user configurable SQL managed instance settings.
  final SqlMiSettingsResponse? azureSqlManagedInstanceSettings,

  /// Gets or sets user configurable SQL VM settings.
  final SqlVmSettingsResponse? azureSqlVmSettings,

  /// Confidence Rating in Percentage.
  final double? confidenceRatingInPercentage,

  /// Date and Time when assessment was created.
  final String? createdTimestamp,

  /// Currency in which prices should be reported.
  final String? currency,

  /// Gets or sets the Azure Location or Azure region where to which the machines
  /// will be migrated.
  final String? disasterRecoveryLocation,

  /// Custom discount percentage.
  final double? discountPercentage,

  /// Gets or sets the Enterprise agreement subscription id.
  final String? eaSubscriptionId,

  /// Gets or sets a value indicating whether HADR assessments needs to be created.
  final bool? enableHadrAssessment,

  /// Gets or sets the duration for which the entity (SQL, VMs) are up in the
  /// on-premises environment.
  final EntityUptimeResponse? entityUptime,

  /// Gets or sets user configurable setting to display the environment type.
  final String? environmentType,

  /// Gets the group type for the assessment.
  final String? groupType,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Gets or sets a value indicating whether internet access is available.
  final bool? isInternetAccessAvailable,

  /// Gets or sets user preference indicating intent of multi-subnet configuration.
  final String? multiSubnetIntent,

  /// The name of the resource
  final String? name,

  /// Gets or sets SQL optimization logic.
  final String? optimizationLogic,

  /// Gets or sets user configurable setting to display the azure hybrid use benefit.
  final String? osLicense,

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

  /// Gets or sets azure reserved instance for VM.
  final String? reservedInstanceForVm,

  /// Percentage of buffer that user wants on performance metrics when recommending
  /// Azure sizes.
  final double? scalingFactor,

  /// Schema version.
  final String? schemaVersion,

  /// Assessment sizing criterion.
  final String? sizingCriterion,

  /// SQL server license.
  final String? sqlServerLicense,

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
      'assessmentType': ?assessmentType,
      'asyncCommitModeIntent': ?asyncCommitModeIntent,
      'azureApiVersion': ?azureApiVersion,
      'azureLocation': ?azureLocation,
      'azureOfferCode': ?azureOfferCode,
      'azureOfferCodeForVm': ?azureOfferCodeForVm,
      'azureSecurityOfferingType': ?azureSecurityOfferingType,
      'azureSqlDatabaseSettings': ?azureSqlDatabaseSettings?.toMap(),
      'azureSqlManagedInstanceSettings': ?azureSqlManagedInstanceSettings
          ?.toMap(),
      'azureSqlVmSettings': ?azureSqlVmSettings?.toMap(),
      'confidenceRatingInPercentage': ?confidenceRatingInPercentage,
      'createdTimestamp': ?createdTimestamp,
      'currency': ?currency,
      'disasterRecoveryLocation': ?disasterRecoveryLocation,
      'discountPercentage': ?discountPercentage,
      'eaSubscriptionId': ?eaSubscriptionId,
      'enableHadrAssessment': ?enableHadrAssessment,
      'entityUptime': ?entityUptime?.toMap(),
      'environmentType': ?environmentType,
      'groupType': ?groupType,
      'id': ?id,
      'isInternetAccessAvailable': ?isInternetAccessAvailable,
      'multiSubnetIntent': ?multiSubnetIntent,
      'name': ?name,
      'optimizationLogic': ?optimizationLogic,
      'osLicense': ?osLicense,
      'percentile': ?percentile,
      'perfDataEndTime': ?perfDataEndTime,
      'perfDataStartTime': ?perfDataStartTime,
      'pricesTimestamp': ?pricesTimestamp,
      'provisioningState': ?provisioningState,
      'reservedInstance': ?reservedInstance,
      'reservedInstanceForVm': ?reservedInstanceForVm,
      'scalingFactor': ?scalingFactor,
      'schemaVersion': ?schemaVersion,
      'sizingCriterion': ?sizingCriterion,
      'sqlServerLicense': ?sqlServerLicense,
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
      assessmentType: pulumi.decodeOptional(
        map['assessmentType'],
        pulumi.decodeString,
      ),
      asyncCommitModeIntent: pulumi.decodeOptional(
        map['asyncCommitModeIntent'],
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
      azureOfferCodeForVm: pulumi.decodeOptional(
        map['azureOfferCodeForVm'],
        pulumi.decodeString,
      ),
      azureSecurityOfferingType: pulumi.decodeOptional(
        map['azureSecurityOfferingType'],
        pulumi.decodeString,
      ),
      azureSqlDatabaseSettings: pulumi.decodeNullableObject(
        map['azureSqlDatabaseSettings'],
        SqlDbSettingsResponse.fromMap,
      ),
      azureSqlManagedInstanceSettings: pulumi.decodeNullableObject(
        map['azureSqlManagedInstanceSettings'],
        SqlMiSettingsResponse.fromMap,
      ),
      azureSqlVmSettings: pulumi.decodeNullableObject(
        map['azureSqlVmSettings'],
        SqlVmSettingsResponse.fromMap,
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
      disasterRecoveryLocation: pulumi.decodeOptional(
        map['disasterRecoveryLocation'],
        pulumi.decodeString,
      ),
      discountPercentage: pulumi.decodeOptional(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      eaSubscriptionId: pulumi.decodeOptional(
        map['eaSubscriptionId'],
        pulumi.decodeString,
      ),
      enableHadrAssessment: pulumi.decodeOptional(
        map['enableHadrAssessment'],
        pulumi.decodeBool,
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
      isInternetAccessAvailable: pulumi.decodeOptional(
        map['isInternetAccessAvailable'],
        pulumi.decodeBool,
      ),
      multiSubnetIntent: pulumi.decodeOptional(
        map['multiSubnetIntent'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      optimizationLogic: pulumi.decodeOptional(
        map['optimizationLogic'],
        pulumi.decodeString,
      ),
      osLicense: pulumi.decodeOptional(map['osLicense'], pulumi.decodeString),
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
      reservedInstanceForVm: pulumi.decodeOptional(
        map['reservedInstanceForVm'],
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
      sqlServerLicense: pulumi.decodeOptional(
        map['sqlServerLicense'],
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
