// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_settings.dart';
import 'entity_uptime.dart';
import 'performance_data.dart';
import 'savings_settings.dart';
import 'sql_db_settings_v3.dart';
import 'sql_mi_settings_v3.dart';
import 'sql_vm_settings.dart';

/// SQL assessment settings class.
class const SqlAssessmentSettings({
  /// Gets or sets user preference indicating intent of async commit mode.
  final pulumi.Input<dynamic>? asyncCommitModeIntent,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final pulumi.Input<String?>? azureLocation,

  /// Gets or sets a value indicating azure security offering type.
  final pulumi.Input<dynamic>? azureSecurityOfferingType,

  /// Gets or sets user configurable SQL database settings.
  final pulumi.Input<SqlDbSettingsV3?>? azureSqlDatabaseSettings,

  /// Gets or sets user configurable SQL managed instance settings.
  final pulumi.Input<SqlMiSettingsV3?>? azureSqlManagedInstanceSettings,

  /// Gets or sets user configurable SQL VM settings.
  final pulumi.Input<SqlVmSettings?>? azureSqlVmSettings,

  /// Gets or sets the billing settings.
  final pulumi.Input<BillingSettings?>? billingSettings,

  /// Currency in which prices should be reported.
  final pulumi.Input<dynamic>? currency,

  /// Gets or sets the Azure Location or Azure region where to which the machines
  /// will be migrated.
  final pulumi.Input<dynamic>? disasterRecoveryLocation,

  /// Custom discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// Gets or sets a value indicating whether HADR assessments needs to be created.
  final pulumi.Input<bool?>? enableHadrAssessment,

  /// Gets or sets the duration for which the entity (SQL, VMs) are up in the
  /// on-premises environment.
  final pulumi.Input<EntityUptime?>? entityUptime,

  /// Gets or sets user configurable setting to display the environment type.
  final pulumi.Input<dynamic>? environmentType,

  /// Gets or sets a value indicating whether internet access is available.
  final pulumi.Input<bool?>? isInternetAccessAvailable,

  /// Gets or sets user preference indicating intent of multi-subnet configuration.
  final pulumi.Input<dynamic>? multiSubnetIntent,

  /// Gets or sets user configurable setting to display the azure hybrid use benefit.
  final pulumi.Input<dynamic>? osLicense,

  /// Gets or sets the performance data.
  final pulumi.Input<PerformanceData?>? performanceData,

  /// Gets or sets SQL the preferred azure targets.
  final pulumi.Input<List<dynamic>?>? preferredTargets,

  /// Gets or sets the savings settings.
  final pulumi.Input<SavingsSettings?>? savingsSettings,

  /// Percentage of buffer that user wants on performance metrics when recommending
  /// Azure sizes.
  final pulumi.Input<double?>? scalingFactor,

  /// Assessment sizing criterion.
  final pulumi.Input<dynamic>? sizingCriterion,

  /// SQL server license.
  final pulumi.Input<dynamic>? sqlServerLicense,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncCommitModeIntent': ?asyncCommitModeIntent,
      'azureLocation': ?azureLocation,
      'azureSecurityOfferingType': ?azureSecurityOfferingType,
      'azureSqlDatabaseSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlDbSettingsV3,
            Map<String, dynamic>
          >(azureSqlDatabaseSettings, (value) => value.toMap()),
      'azureSqlManagedInstanceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlMiSettingsV3,
            Map<String, dynamic>
          >(azureSqlManagedInstanceSettings, (value) => value.toMap()),
      'azureSqlVmSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlVmSettings,
            Map<String, dynamic>
          >(azureSqlVmSettings, (value) => value.toMap()),
      'billingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BillingSettings,
            Map<String, dynamic>
          >(billingSettings, (value) => value.toMap()),
      'currency': ?currency,
      'disasterRecoveryLocation': ?disasterRecoveryLocation,
      'discountPercentage': ?discountPercentage,
      'enableHadrAssessment': ?enableHadrAssessment,
      'entityUptime':
          ?pulumi.Input.mapOptionalInputValue<
            EntityUptime,
            Map<String, dynamic>
          >(entityUptime, (value) => value.toMap()),
      'environmentType': ?environmentType,
      'isInternetAccessAvailable': ?isInternetAccessAvailable,
      'multiSubnetIntent': ?multiSubnetIntent,
      'osLicense': ?osLicense,
      'performanceData':
          ?pulumi.Input.mapOptionalInputValue<
            PerformanceData,
            Map<String, dynamic>
          >(performanceData, (value) => value.toMap()),
      'preferredTargets': ?preferredTargets,
      'savingsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SavingsSettings,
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
        (value) => value,
      ),
      azureLocation: pulumi.decodeOptionalInput(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      azureSecurityOfferingType: pulumi.decodeOptionalInput(
        map['azureSecurityOfferingType'],
        (value) => value,
      ),
      azureSqlDatabaseSettings: pulumi.decodeOptionalObjectInput(
        map['azureSqlDatabaseSettings'],
        SqlDbSettingsV3.fromMap,
      ),
      azureSqlManagedInstanceSettings: pulumi.decodeOptionalObjectInput(
        map['azureSqlManagedInstanceSettings'],
        SqlMiSettingsV3.fromMap,
      ),
      azureSqlVmSettings: pulumi.decodeOptionalObjectInput(
        map['azureSqlVmSettings'],
        SqlVmSettings.fromMap,
      ),
      billingSettings: pulumi.decodeOptionalObjectInput(
        map['billingSettings'],
        BillingSettings.fromMap,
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
      isInternetAccessAvailable: pulumi.decodeOptionalInput(
        map['isInternetAccessAvailable'],
        pulumi.decodeBool,
      ),
      multiSubnetIntent: pulumi.decodeOptionalInput(
        map['multiSubnetIntent'],
        (value) => value,
      ),
      osLicense: pulumi.decodeOptionalInput(map['osLicense'], (value) => value),
      performanceData: pulumi.decodeOptionalObjectInput(
        map['performanceData'],
        PerformanceData.fromMap,
      ),
      preferredTargets: pulumi.decodeOptionalInput(
        map['preferredTargets'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      savingsSettings: pulumi.decodeOptionalObjectInput(
        map['savingsSettings'],
        SavingsSettings.fromMap,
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
    );
  }
}
