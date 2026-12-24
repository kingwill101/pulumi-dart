// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_mlanalytics_settings_data_source.dart';

/// {@template pulumi_securityinsights_anomaly_security_mlanalytics_settings_args_doc}
/// The set of arguments for AnomalySecurityMLAnalyticsSettings.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_anomaly_security_mlanalytics_settings_args_doc}
class const AnomalySecurityMLAnalyticsSettingsArgs({
  /// The anomaly settings version of the Anomaly security ml analytics settings that dictates whether job version gets updated or not.
  final pulumi.Input<int?>? anomalySettingsVersion,

  /// The anomaly version of the AnomalySecurityMLAnalyticsSettings.
  required final pulumi.Input<String> anomalyVersion,

  /// The customizable observations of the AnomalySecurityMLAnalyticsSettings.
  final pulumi.Input<dynamic>? customizableObservations,

  /// The description of the SecurityMLAnalyticsSettings.
  final pulumi.Input<String?>? description,

  /// The display name for settings created by this SecurityMLAnalyticsSettings.
  required final pulumi.Input<String> displayName,

  /// Determines whether this settings is enabled or disabled.
  required final pulumi.Input<bool> enabled,

  /// The frequency that this SecurityMLAnalyticsSettings will be run.
  required final pulumi.Input<String> frequency,

  /// Determines whether this anomaly security ml analytics settings is a default settings
  required final pulumi.Input<bool> isDefaultSettings,

  /// The kind of security ML analytics settings
  /// Expected value is 'Anomaly'.
  required final pulumi.Input<String> kind,

  /// The required data sources for this SecurityMLAnalyticsSettings
  final pulumi.Input<List<SecurityMLAnalyticsSettingsDataSource>?>?
  requiredDataConnectors,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The anomaly settings definition Id
  final pulumi.Input<String?>? settingsDefinitionId,

  /// Security ML Analytics Settings resource name
  final pulumi.Input<String?>? settingsResourceName,

  /// The anomaly SecurityMLAnalyticsSettings status
  required final pulumi.Input<dynamic> settingsStatus,

  /// The tactics of the SecurityMLAnalyticsSettings
  final pulumi.Input<List<dynamic>?>? tactics,

  /// The techniques of the SecurityMLAnalyticsSettings
  final pulumi.Input<List<String>?>? techniques,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anomalySettingsVersion': ?anomalySettingsVersion,
      'anomalyVersion': anomalyVersion,
      'customizableObservations': ?customizableObservations,
      'description': ?description,
      'displayName': displayName,
      'enabled': enabled,
      'frequency': frequency,
      'isDefaultSettings': isDefaultSettings,
      'kind': kind,
      'requiredDataConnectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityMLAnalyticsSettingsDataSource>,
            List<Map<String, dynamic>>
          >(
            requiredDataConnectors,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityMLAnalyticsSettingsDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'settingsDefinitionId': ?settingsDefinitionId,
      'settingsResourceName': ?settingsResourceName,
      'settingsStatus': settingsStatus,
      'tactics': ?tactics,
      'techniques': ?techniques,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anomalySettingsVersion: pulumi.decodeOptionalInput(
        map['anomalySettingsVersion'],
        pulumi.decodeInt,
      ),
      anomalyVersion: pulumi.decodeInput(
        map['anomalyVersion'],
        pulumi.decodeString,
      ),
      customizableObservations: pulumi.decodeOptionalInput(
        map['customizableObservations'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      isDefaultSettings: pulumi.decodeInput(
        map['isDefaultSettings'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      requiredDataConnectors: pulumi.decodeOptionalInput(
        map['requiredDataConnectors'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityMLAnalyticsSettingsDataSource.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      settingsDefinitionId: pulumi.decodeOptionalInput(
        map['settingsDefinitionId'],
        pulumi.decodeString,
      ),
      settingsResourceName: pulumi.decodeOptionalInput(
        map['settingsResourceName'],
        pulumi.decodeString,
      ),
      settingsStatus: pulumi.decodeInput(
        map['settingsStatus'],
        (value) => value,
      ),
      tactics: pulumi.decodeOptionalInput(
        map['tactics'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      techniques: pulumi.decodeOptionalInput(
        map['techniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
