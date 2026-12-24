// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config.dart';
import 'config_variable.dart';
import 'destination_config.dart';

/// Eventing Configuration of a connection
class const EventingConfig({
  /// Additional eventing related field values
  final pulumi.Input<List<ConfigVariable>?>? additionalVariables,

  /// Auth details for the webhook adapter.
  final pulumi.Input<AuthConfig?>? authConfig,

  /// Encryption key (can be either Google managed or CMEK).
  final pulumi.Input<ConfigVariable?>? encryptionKey,

  /// Enrichment Enabled.
  final pulumi.Input<bool?>? enrichmentEnabled,

  /// Optional. Ingress endpoint of the event listener. This is used only when private connectivity is enabled.
  final pulumi.Input<String?>? eventsListenerIngressEndpoint,

  /// Optional. Private Connectivity Enabled.
  final pulumi.Input<bool?>? privateConnectivityEnabled,

  /// Registration endpoint for auto registration.
  final pulumi.Input<DestinationConfig?>? registrationDestinationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigVariable>,
            List<Map<String, dynamic>>
          >(
            additionalVariables,
            (value) =>
                pulumi.Input.encodeList<ConfigVariable, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'authConfig':
          ?pulumi.Input.mapOptionalInputValue<AuthConfig, Map<String, dynamic>>(
            authConfig,
            (value) => value.toMap(),
          ),
      'encryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigVariable,
            Map<String, dynamic>
          >(encryptionKey, (value) => value.toMap()),
      'enrichmentEnabled': ?enrichmentEnabled,
      'eventsListenerIngressEndpoint': ?eventsListenerIngressEndpoint,
      'privateConnectivityEnabled': ?privateConnectivityEnabled,
      'registrationDestinationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DestinationConfig,
            Map<String, dynamic>
          >(registrationDestinationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalVariables: pulumi.decodeOptionalInput(
        map['additionalVariables'],
        (value) => pulumi.decodeObjectList(value, ConfigVariable.fromMap),
      ),
      authConfig: pulumi.decodeOptionalObjectInput(
        map['authConfig'],
        AuthConfig.fromMap,
      ),
      encryptionKey: pulumi.decodeOptionalObjectInput(
        map['encryptionKey'],
        ConfigVariable.fromMap,
      ),
      enrichmentEnabled: pulumi.decodeOptionalInput(
        map['enrichmentEnabled'],
        pulumi.decodeBool,
      ),
      eventsListenerIngressEndpoint: pulumi.decodeOptionalInput(
        map['eventsListenerIngressEndpoint'],
        pulumi.decodeString,
      ),
      privateConnectivityEnabled: pulumi.decodeOptionalInput(
        map['privateConnectivityEnabled'],
        pulumi.decodeBool,
      ),
      registrationDestinationConfig: pulumi.decodeOptionalObjectInput(
        map['registrationDestinationConfig'],
        DestinationConfig.fromMap,
      ),
    );
  }
}
