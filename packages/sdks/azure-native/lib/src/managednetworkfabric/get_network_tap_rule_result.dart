// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'common_dynamic_match_configuration_response.dart';
import 'network_tap_rule_match_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNetworkTapRule.
class GetNetworkTapRuleResult {
  /// Administrative state of the resource.
  final String? administrativeState;

  /// Switch configuration description.
  final String? annotation;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Configuration state of the resource.
  final String? configurationState;

  /// Input method to configure Network Tap Rule.
  final String? configurationType;

  /// List of dynamic match configurations.
  final List<CommonDynamicMatchConfigurationResponse>?
  dynamicMatchConfigurations;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The last sync timestamp.
  final String? lastSyncedTime;

  /// The geo-location where the resource lives
  final String? location;

  /// List of match configurations.
  final List<NetworkTapRuleMatchConfigurationResponse>? matchConfigurations;

  /// The name of the resource
  final String? name;

  /// The ARM resource Id of the NetworkTap.
  final String? networkTapId;

  /// Polling interval in seconds.
  final int? pollingIntervalInSeconds;

  /// Provisioning state of the resource.
  final String? provisioningState;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// Network Tap Rules file URL.
  final String? tapRulesUrl;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetNetworkTapRuleResult].
  /// [administrativeState] Administrative state of the resource.
  /// [annotation] Switch configuration description.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [configurationState] Configuration state of the resource.
  /// [configurationType] Input method to configure Network Tap Rule.
  /// [dynamicMatchConfigurations] List of dynamic match configurations.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [lastSyncedTime] The last sync timestamp.
  /// [location] The geo-location where the resource lives
  /// [matchConfigurations] List of match configurations.
  /// [name] The name of the resource
  /// [networkTapId] The ARM resource Id of the NetworkTap.
  /// [pollingIntervalInSeconds] Polling interval in seconds.
  /// [provisioningState] Provisioning state of the resource.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [tapRulesUrl] Network Tap Rules file URL.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.administrativeState,
    this.annotation,
    this.azureApiVersion,
    this.configurationState,
    this.configurationType,
    this.dynamicMatchConfigurations,
    this.id,
    this.lastSyncedTime,
    this.location,
    this.matchConfigurations,
    this.name,
    this.networkTapId,
    int? pollingIntervalInSeconds,
    this.provisioningState,
    this.systemData,
    this.tags,
    this.tapRulesUrl,
    this.type,
  }) : pollingIntervalInSeconds = pollingIntervalInSeconds ?? 30;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeState': ?administrativeState,
      'annotation': ?annotation,
      'azureApiVersion': ?azureApiVersion,
      'configurationState': ?configurationState,
      'configurationType': ?configurationType,
      'dynamicMatchConfigurations': ?switch (dynamicMatchConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CommonDynamicMatchConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'lastSyncedTime': ?lastSyncedTime,
      'location': ?location,
      'matchConfigurations': ?switch (matchConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkTapRuleMatchConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'networkTapId': ?networkTapId,
      'pollingIntervalInSeconds': ?pollingIntervalInSeconds,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tapRulesUrl': ?tapRulesUrl,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrativeState: pulumi.decodeOptional(
        map['administrativeState'],
        pulumi.decodeString,
      ),
      annotation: pulumi.decodeOptional(map['annotation'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configurationState: pulumi.decodeOptional(
        map['configurationState'],
        pulumi.decodeString,
      ),
      configurationType: pulumi.decodeOptional(
        map['configurationType'],
        pulumi.decodeString,
      ),
      dynamicMatchConfigurations: pulumi.decodeOptional(
        map['dynamicMatchConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          CommonDynamicMatchConfigurationResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastSyncedTime: pulumi.decodeOptional(
        map['lastSyncedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      matchConfigurations: pulumi.decodeOptional(
        map['matchConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkTapRuleMatchConfigurationResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkTapId: pulumi.decodeOptional(
        map['networkTapId'],
        pulumi.decodeString,
      ),
      pollingIntervalInSeconds: pulumi.decodeOptional(
        map['pollingIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tapRulesUrl: pulumi.decodeOptional(
        map['tapRulesUrl'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
