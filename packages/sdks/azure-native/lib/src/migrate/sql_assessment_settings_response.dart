// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_settings_response.dart';
import 'entity_uptime_response.dart';
import 'performance_data_response.dart';
import 'savings_settings_response.dart';
import 'sql_db_settings_v3_response.dart';
import 'sql_mi_settings_v3_response.dart';
import 'sql_vm_settings_response.dart';

/// SQL assessment settings class.
class const SqlAssessmentSettingsResponse({
  /// Gets or sets user preference indicating intent of async commit mode.
  final pulumi.Input<String?>? asyncCommitModeIntent,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final pulumi.Input<String?>? azureLocation,

  /// Gets or sets a value indicating azure security offering type.
  final pulumi.Input<String?>? azureSecurityOfferingType,

  /// Gets or sets user configurable SQL database settings.
  final pulumi.Input<SqlDbSettingsV3Response?>? azureSqlDatabaseSettings,

  /// Gets or sets user configurable SQL managed instance settings.
  final pulumi.Input<SqlMiSettingsV3Response?>? azureSqlManagedInstanceSettings,

  /// Gets or sets user configurable SQL VM settings.
  final pulumi.Input<SqlVmSettingsResponse?>? azureSqlVmSettings,

  /// Gets or sets the billing settings.
  final pulumi.Input<BillingSettingsResponse?>? billingSettings,

  /// Currency in which prices should be reported.
  final pulumi.Input<String?>? currency,

  /// Gets or sets the Azure Location or Azure region where to which the machines
  /// will be migrated.
  final pulumi.Input<String?>? disasterRecoveryLocation,

  /// Custom discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// Gets or sets a value indicating whether HADR assessments needs to be created.
  final pulumi.Input<bool?>? enableHadrAssessment,

  /// Gets or sets the duration for which the entity (SQL, VMs) are up in the
  /// on-premises environment.
  final pulumi.Input<EntityUptimeResponse?>? entityUptime,

  /// Gets or sets user configurable setting to display the environment type.
  final pulumi.Input<String?>? environmentType,

  /// Gets or sets a value indicating whether internet access is available.
  final pulumi.Input<bool?>? isInternetAccessAvailable,

  /// Gets or sets user preference indicating intent of multi-subnet configuration.
  final pulumi.Input<String?>? multiSubnetIntent,

  /// Gets or sets user configurable setting to display the azure hybrid use benefit.
  final pulumi.Input<String?>? osLicense,

  /// Gets or sets the performance data.
  final pulumi.Input<PerformanceDataResponse?>? performanceData,

  /// Gets or sets SQL the preferred azure targets.
  final pulumi.Input<List<String>?>? preferredTargets,

  /// Gets or sets the savings settings.
  final pulumi.Input<SavingsSettingsResponse?>? savingsSettings,

  /// Percentage of buffer that user wants on performance metrics when recommending
  /// Azure sizes.
  final pulumi.Input<double?>? scalingFactor,

  /// Assessment sizing criterion.
  final pulumi.Input<String?>? sizingCriterion,

  /// SQL server license.
  final pulumi.Input<String?>? sqlServerLicense,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncCommitModeIntent': ?asyncCommitModeIntent,
      'azureLocation': ?azureLocation,
      'azureSecurityOfferingType': ?azureSecurityOfferingType,
      'azureSqlDatabaseSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlDbSettingsV3Response,
            Map<String, dynamic>
          >(azureSqlDatabaseSettings, (value) => value.toMap()),
      'azureSqlManagedInstanceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlMiSettingsV3Response,
            Map<String, dynamic>
          >(azureSqlManagedInstanceSettings, (value) => value.toMap()),
      'azureSqlVmSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlVmSettingsResponse,
            Map<String, dynamic>
          >(azureSqlVmSettings, (value) => value.toMap()),
      'billingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BillingSettingsResponse,
            Map<String, dynamic>
          >(billingSettings, (value) => value.toMap()),
      'currency': ?currency,
      'disasterRecoveryLocation': ?disasterRecoveryLocation,
      'discountPercentage': ?discountPercentage,
      'enableHadrAssessment': ?enableHadrAssessment,
      'entityUptime':
          ?pulumi.Input.mapOptionalInputValue<
            EntityUptimeResponse,
            Map<String, dynamic>
          >(entityUptime, (value) => value.toMap()),
      'environmentType': ?environmentType,
      'isInternetAccessAvailable': ?isInternetAccessAvailable,
      'multiSubnetIntent': ?multiSubnetIntent,
      'osLicense': ?osLicense,
      'performanceData':
          ?pulumi.Input.mapOptionalInputValue<
            PerformanceDataResponse,
            Map<String, dynamic>
          >(performanceData, (value) => value.toMap()),
      'preferredTargets': ?preferredTargets,
      'savingsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SavingsSettingsResponse,
            Map<String, dynamic>
          >(savingsSettings, (value) => value.toMap()),
      'scalingFactor': ?scalingFactor,
      'sizingCriterion': ?sizingCriterion,
      'sqlServerLicense': ?sqlServerLicense,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asyncCommitModeIntent: pulumi.decodeOptionalInput(
        map['asyncCommitModeIntent'],
        pulumi.decodeString,
      ),
      azureLocation: pulumi.decodeOptionalInput(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      azureSecurityOfferingType: pulumi.decodeOptionalInput(
        map['azureSecurityOfferingType'],
        pulumi.decodeString,
      ),
      azureSqlDatabaseSettings: pulumi.decodeOptionalObjectInput(
        map['azureSqlDatabaseSettings'],
        SqlDbSettingsV3Response.fromMap,
      ),
      azureSqlManagedInstanceSettings: pulumi.decodeOptionalObjectInput(
        map['azureSqlManagedInstanceSettings'],
        SqlMiSettingsV3Response.fromMap,
      ),
      azureSqlVmSettings: pulumi.decodeOptionalObjectInput(
        map['azureSqlVmSettings'],
        SqlVmSettingsResponse.fromMap,
      ),
      billingSettings: pulumi.decodeOptionalObjectInput(
        map['billingSettings'],
        BillingSettingsResponse.fromMap,
      ),
      currency: pulumi.decodeOptionalInput(
        map['currency'],
        pulumi.decodeString,
      ),
      disasterRecoveryLocation: pulumi.decodeOptionalInput(
        map['disasterRecoveryLocation'],
        pulumi.decodeString,
      ),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      enableHadrAssessment: pulumi.decodeOptionalInput(
        map['enableHadrAssessment'],
        pulumi.decodeBool,
      ),
      entityUptime: pulumi.decodeOptionalObjectInput(
        map['entityUptime'],
        EntityUptimeResponse.fromMap,
      ),
      environmentType: pulumi.decodeOptionalInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      isInternetAccessAvailable: pulumi.decodeOptionalInput(
        map['isInternetAccessAvailable'],
        pulumi.decodeBool,
      ),
      multiSubnetIntent: pulumi.decodeOptionalInput(
        map['multiSubnetIntent'],
        pulumi.decodeString,
      ),
      osLicense: pulumi.decodeOptionalInput(
        map['osLicense'],
        pulumi.decodeString,
      ),
      performanceData: pulumi.decodeOptionalObjectInput(
        map['performanceData'],
        PerformanceDataResponse.fromMap,
      ),
      preferredTargets: pulumi.decodeOptionalInput(
        map['preferredTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      savingsSettings: pulumi.decodeOptionalObjectInput(
        map['savingsSettings'],
        SavingsSettingsResponse.fromMap,
      ),
      scalingFactor: pulumi.decodeOptionalInput(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
      sizingCriterion: pulumi.decodeOptionalInput(
        map['sizingCriterion'],
        pulumi.decodeString,
      ),
      sqlServerLicense: pulumi.decodeOptionalInput(
        map['sqlServerLicense'],
        pulumi.decodeString,
      ),
    );
  }
}
