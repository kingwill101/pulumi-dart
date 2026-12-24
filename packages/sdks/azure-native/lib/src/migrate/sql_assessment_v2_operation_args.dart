// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_uptime.dart';
import 'sql_db_settings.dart';
import 'sql_mi_settings.dart';
import 'sql_vm_settings.dart';

/// {@template pulumi_migrate_sql_assessment_v2_operation_args_doc}
/// The set of arguments for SqlAssessmentV2Operation.
/// {@endtemplate}
/// {@macro pulumi_migrate_sql_assessment_v2_operation_args_doc}
class const SqlAssessmentV2OperationArgs({
  /// SQL Assessment arm name.
  final pulumi.Input<String?>? assessmentName,

  /// Assessment type of the assessment.
  final pulumi.Input<dynamic>? assessmentType,

  /// Gets or sets user preference indicating intent of async commit mode.
  final pulumi.Input<dynamic>? asyncCommitModeIntent,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final pulumi.Input<String?>? azureLocation,

  /// Azure Offer Code.
  final pulumi.Input<dynamic>? azureOfferCode,

  /// Gets or sets Azure Offer Code for VM.
  final pulumi.Input<dynamic>? azureOfferCodeForVm,

  /// Gets or sets a value indicating azure security offering type.
  final pulumi.Input<dynamic>? azureSecurityOfferingType,

  /// Gets or sets user configurable SQL database settings.
  final pulumi.Input<SqlDbSettings?>? azureSqlDatabaseSettings,

  /// Gets or sets user configurable SQL managed instance settings.
  final pulumi.Input<SqlMiSettings?>? azureSqlManagedInstanceSettings,

  /// Gets or sets user configurable SQL VM settings.
  final pulumi.Input<SqlVmSettings?>? azureSqlVmSettings,

  /// Confidence Rating in Percentage.
  final pulumi.Input<double?>? confidenceRatingInPercentage,

  /// Currency in which prices should be reported.
  final pulumi.Input<dynamic>? currency,

  /// Gets or sets the Azure Location or Azure region where to which the machines
  /// will be migrated.
  final pulumi.Input<dynamic>? disasterRecoveryLocation,

  /// Custom discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// Gets or sets the Enterprise agreement subscription id.
  final pulumi.Input<String?>? eaSubscriptionId,

  /// Gets or sets a value indicating whether HADR assessments needs to be created.
  final pulumi.Input<bool?>? enableHadrAssessment,

  /// Gets or sets the duration for which the entity (SQL, VMs) are up in the
  /// on-premises environment.
  final pulumi.Input<EntityUptime?>? entityUptime,

  /// Gets or sets user configurable setting to display the environment type.
  final pulumi.Input<dynamic>? environmentType,

  /// Group ARM name
  required final pulumi.Input<String> groupName,

  /// Gets the group type for the assessment.
  final pulumi.Input<dynamic>? groupType,

  /// Gets or sets a value indicating whether internet access is available.
  final pulumi.Input<bool?>? isInternetAccessAvailable,

  /// Gets or sets user preference indicating intent of multi-subnet configuration.
  final pulumi.Input<dynamic>? multiSubnetIntent,

  /// Gets or sets SQL optimization logic.
  final pulumi.Input<dynamic>? optimizationLogic,

  /// Gets or sets user configurable setting to display the azure hybrid use benefit.
  final pulumi.Input<dynamic>? osLicense,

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

  /// Gets or sets azure reserved instance for VM.
  final pulumi.Input<dynamic>? reservedInstanceForVm,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Percentage of buffer that user wants on performance metrics when recommending
  /// Azure sizes.
  final pulumi.Input<double?>? scalingFactor,

  /// Assessment sizing criterion.
  final pulumi.Input<dynamic>? sizingCriterion,

  /// SQL server license.
  final pulumi.Input<dynamic>? sqlServerLicense,

  /// Time Range for which the historic utilization data should be considered for
  /// assessment.
  final pulumi.Input<dynamic>? timeRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentName': ?assessmentName,
      'assessmentType': ?assessmentType,
      'asyncCommitModeIntent': ?asyncCommitModeIntent,
      'azureLocation': ?azureLocation,
      'azureOfferCode': ?azureOfferCode,
      'azureOfferCodeForVm': ?azureOfferCodeForVm,
      'azureSecurityOfferingType': ?azureSecurityOfferingType,
      'azureSqlDatabaseSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlDbSettings,
            Map<String, dynamic>
          >(azureSqlDatabaseSettings, (value) => value.toMap()),
      'azureSqlManagedInstanceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlMiSettings,
            Map<String, dynamic>
          >(azureSqlManagedInstanceSettings, (value) => value.toMap()),
      'azureSqlVmSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlVmSettings,
            Map<String, dynamic>
          >(azureSqlVmSettings, (value) => value.toMap()),
      'confidenceRatingInPercentage': ?confidenceRatingInPercentage,
      'currency': ?currency,
      'disasterRecoveryLocation': ?disasterRecoveryLocation,
      'discountPercentage': ?discountPercentage,
      'eaSubscriptionId': ?eaSubscriptionId,
      'enableHadrAssessment': ?enableHadrAssessment,
      'entityUptime':
          ?pulumi.Input.mapOptionalInputValue<
            EntityUptime,
            Map<String, dynamic>
          >(entityUptime, (value) => value.toMap()),
      'environmentType': ?environmentType,
      'groupName': groupName,
      'groupType': ?groupType,
      'isInternetAccessAvailable': ?isInternetAccessAvailable,
      'multiSubnetIntent': ?multiSubnetIntent,
      'optimizationLogic': ?optimizationLogic,
      'osLicense': ?osLicense,
      'percentile': ?percentile,
      'perfDataEndTime': ?perfDataEndTime,
      'perfDataStartTime': ?perfDataStartTime,
      'projectName': projectName,
      'provisioningState': ?provisioningState,
      'reservedInstance': ?reservedInstance,
      'reservedInstanceForVm': ?reservedInstanceForVm,
      'resourceGroupName': resourceGroupName,
      'scalingFactor': ?scalingFactor,
      'sizingCriterion': ?sizingCriterion,
      'sqlServerLicense': ?sqlServerLicense,
      'timeRange': ?timeRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentName: pulumi.decodeOptionalInput(
        map['assessmentName'],
        pulumi.decodeString,
      ),
      assessmentType: pulumi.decodeOptionalInput(
        map['assessmentType'],
        (value) => value,
      ),
      asyncCommitModeIntent: pulumi.decodeOptionalInput(
        map['asyncCommitModeIntent'],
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
      azureOfferCodeForVm: pulumi.decodeOptionalInput(
        map['azureOfferCodeForVm'],
        (value) => value,
      ),
      azureSecurityOfferingType: pulumi.decodeOptionalInput(
        map['azureSecurityOfferingType'],
        (value) => value,
      ),
      azureSqlDatabaseSettings: pulumi.decodeOptionalObjectInput(
        map['azureSqlDatabaseSettings'],
        SqlDbSettings.fromMap,
      ),
      azureSqlManagedInstanceSettings: pulumi.decodeOptionalObjectInput(
        map['azureSqlManagedInstanceSettings'],
        SqlMiSettings.fromMap,
      ),
      azureSqlVmSettings: pulumi.decodeOptionalObjectInput(
        map['azureSqlVmSettings'],
        SqlVmSettings.fromMap,
      ),
      confidenceRatingInPercentage: pulumi.decodeOptionalInput(
        map['confidenceRatingInPercentage'],
        pulumi.decodeNumber,
      ),
      currency: pulumi.decodeOptionalInput(map['currency'], (value) => value),
      disasterRecoveryLocation: pulumi.decodeOptionalInput(
        map['disasterRecoveryLocation'],
        (value) => value,
      ),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      eaSubscriptionId: pulumi.decodeOptionalInput(
        map['eaSubscriptionId'],
        pulumi.decodeString,
      ),
      enableHadrAssessment: pulumi.decodeOptionalInput(
        map['enableHadrAssessment'],
        pulumi.decodeBool,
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
      isInternetAccessAvailable: pulumi.decodeOptionalInput(
        map['isInternetAccessAvailable'],
        pulumi.decodeBool,
      ),
      multiSubnetIntent: pulumi.decodeOptionalInput(
        map['multiSubnetIntent'],
        (value) => value,
      ),
      optimizationLogic: pulumi.decodeOptionalInput(
        map['optimizationLogic'],
        (value) => value,
      ),
      osLicense: pulumi.decodeOptionalInput(map['osLicense'], (value) => value),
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
      reservedInstanceForVm: pulumi.decodeOptionalInput(
        map['reservedInstanceForVm'],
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
      sqlServerLicense: pulumi.decodeOptionalInput(
        map['sqlServerLicense'],
        (value) => value,
      ),
      timeRange: pulumi.decodeOptionalInput(map['timeRange'], (value) => value),
    );
  }
}
