// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespace_discovered_management_action_response.dart';

/// Defines the management group properties.
class NamespaceDiscoveredManagementGroupResponse {
  /// Array of actions that are part of the management group. Each action can have an individual configuration.
  final pulumi.Input<List<NamespaceDiscoveredManagementActionResponse>?>?
  actions;

  /// Default response timeout for all actions that are part of the management group.
  final pulumi.Input<int?>? defaultTimeoutInSeconds;

  /// Default MQTT topic path on which a client will receive the request for all actions that are part of the management group.
  final pulumi.Input<String?>? defaultTopic;

  /// Timestamp (in UTC) indicating when the management group was added or modified.
  final pulumi.Input<String?>? lastUpdatedOn;

  /// Stringified JSON that contains connector-specific configuration for the management group.
  final pulumi.Input<String?>? managementGroupConfiguration;

  /// Name of the management group.
  final pulumi.Input<String> name;

  /// URI or type definition ID.
  final pulumi.Input<String?>? typeRef;

  /// Creates a new [NamespaceDiscoveredManagementGroupResponse].
  /// [actions] Array of actions that are part of the management group. Each action can have an individual configuration.
  /// [defaultTimeoutInSeconds] Default response timeout for all actions that are part of the management group.
  /// [defaultTopic] Default MQTT topic path on which a client will receive the request for all actions that are part of the management group.
  /// [lastUpdatedOn] Timestamp (in UTC) indicating when the management group was added or modified.
  /// [managementGroupConfiguration] Stringified JSON that contains connector-specific configuration for the management group.
  /// [name] Name of the management group.
  /// [typeRef] URI or type definition ID.
  new({
    this.actions,
    pulumi.Input<int?>? defaultTimeoutInSeconds,
    this.defaultTopic,
    this.lastUpdatedOn,
    this.managementGroupConfiguration,
    required this.name,
    this.typeRef,
  }) : defaultTimeoutInSeconds =
           defaultTimeoutInSeconds ?? pulumi.Input.fromValue(100);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceDiscoveredManagementActionResponse>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceDiscoveredManagementActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultTimeoutInSeconds': ?defaultTimeoutInSeconds,
      'defaultTopic': ?defaultTopic,
      'lastUpdatedOn': ?lastUpdatedOn,
      'managementGroupConfiguration': ?managementGroupConfiguration,
      'name': name,
      'typeRef': ?typeRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceDiscoveredManagementActionResponse.fromMap,
        ),
      ),
      defaultTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['defaultTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      defaultTopic: pulumi.decodeOptionalInput(
        map['defaultTopic'],
        pulumi.decodeString,
      ),
      lastUpdatedOn: pulumi.decodeOptionalInput(
        map['lastUpdatedOn'],
        pulumi.decodeString,
      ),
      managementGroupConfiguration: pulumi.decodeOptionalInput(
        map['managementGroupConfiguration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      typeRef: pulumi.decodeOptionalInput(map['typeRef'], pulumi.decodeString),
    );
  }
}
