// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_mlanalytics_settings_data_source_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAnomalySecurityMLAnalyticsSettings.
class const GetAnomalySecurityMLAnalyticsSettingsResult({
  /// The anomaly settings version of the Anomaly security ml analytics settings that dictates whether job version gets updated or not.
  final int? anomalySettingsVersion,

  /// The anomaly version of the AnomalySecurityMLAnalyticsSettings.
  final String? anomalyVersion,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The customizable observations of the AnomalySecurityMLAnalyticsSettings.
  final dynamic customizableObservations,

  /// The description of the SecurityMLAnalyticsSettings.
  final String? description,

  /// The display name for settings created by this SecurityMLAnalyticsSettings.
  final String? displayName,

  /// Determines whether this settings is enabled or disabled.
  final bool? enabled,

  /// Etag of the azure resource
  final String? etag,

  /// The frequency that this SecurityMLAnalyticsSettings will be run.
  final String? frequency,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Determines whether this anomaly security ml analytics settings is a default settings
  final bool? isDefaultSettings,

  /// The kind of security ML analytics settings
  /// Expected value is 'Anomaly'.
  final String? kind,

  /// The last time that this SecurityMLAnalyticsSettings has been modified.
  final String? lastModifiedUtc,

  /// The name of the resource
  final String? name,

  /// The required data sources for this SecurityMLAnalyticsSettings
  final List<SecurityMLAnalyticsSettingsDataSourceResponse>?
  requiredDataConnectors,

  /// The anomaly settings definition Id
  final String? settingsDefinitionId,

  /// The anomaly SecurityMLAnalyticsSettings status
  final String? settingsStatus,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The tactics of the SecurityMLAnalyticsSettings
  final List<String>? tactics,

  /// The techniques of the SecurityMLAnalyticsSettings
  final List<String>? techniques,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anomalySettingsVersion': ?anomalySettingsVersion,
      'anomalyVersion': ?anomalyVersion,
      'azureApiVersion': ?azureApiVersion,
      'customizableObservations': ?customizableObservations,
      'description': ?description,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'etag': ?etag,
      'frequency': ?frequency,
      'id': ?id,
      'isDefaultSettings': ?isDefaultSettings,
      'kind': ?kind,
      'lastModifiedUtc': ?lastModifiedUtc,
      'name': ?name,
      'requiredDataConnectors': ?switch (requiredDataConnectors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SecurityMLAnalyticsSettingsDataSourceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'settingsDefinitionId': ?settingsDefinitionId,
      'settingsStatus': ?settingsStatus,
      'systemData': ?systemData?.toMap(),
      'tactics': ?tactics,
      'techniques': ?techniques,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anomalySettingsVersion: pulumi.decodeOptional(
        map['anomalySettingsVersion'],
        pulumi.decodeInt,
      ),
      anomalyVersion: pulumi.decodeOptional(
        map['anomalyVersion'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customizableObservations: pulumi.decodeOptional(
        map['customizableObservations'],
        (value) => value,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      frequency: pulumi.decodeOptional(map['frequency'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDefaultSettings: pulumi.decodeOptional(
        map['isDefaultSettings'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastModifiedUtc: pulumi.decodeOptional(
        map['lastModifiedUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      requiredDataConnectors: pulumi.decodeOptional(
        map['requiredDataConnectors'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityMLAnalyticsSettingsDataSourceResponse.fromMap,
        ),
      ),
      settingsDefinitionId: pulumi.decodeOptional(
        map['settingsDefinitionId'],
        pulumi.decodeString,
      ),
      settingsStatus: pulumi.decodeOptional(
        map['settingsStatus'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tactics: pulumi.decodeOptional(
        map['tactics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      techniques: pulumi.decodeOptional(
        map['techniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
