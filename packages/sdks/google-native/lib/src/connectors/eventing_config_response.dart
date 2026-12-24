// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_response.dart';
import 'config_variable_response.dart';
import 'destination_config_response.dart';

/// Eventing Configuration of a connection
class const EventingConfigResponse({
  /// Additional eventing related field values
  required final pulumi.Input<List<ConfigVariableResponse>> additionalVariables,

  /// Auth details for the webhook adapter.
  required final pulumi.Input<AuthConfigResponse> authConfig,

  /// Encryption key (can be either Google managed or CMEK).
  required final pulumi.Input<ConfigVariableResponse> encryptionKey,

  /// Enrichment Enabled.
  required final pulumi.Input<bool> enrichmentEnabled,

  /// Optional. Ingress endpoint of the event listener. This is used only when private connectivity is enabled.
  required final pulumi.Input<String> eventsListenerIngressEndpoint,

  /// Optional. Private Connectivity Enabled.
  required final pulumi.Input<bool> privateConnectivityEnabled,

  /// Registration endpoint for auto registration.
  required final pulumi.Input<DestinationConfigResponse>
  registrationDestinationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalVariables':
          pulumi.Input.mapInputValue<
            List<ConfigVariableResponse>,
            List<Map<String, dynamic>>
          >(
            additionalVariables,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigVariableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authConfig':
          pulumi.Input.mapInputValue<AuthConfigResponse, Map<String, dynamic>>(
            authConfig,
            (value) => value.toMap(),
          ),
      'encryptionKey':
          pulumi.Input.mapInputValue<
            ConfigVariableResponse,
            Map<String, dynamic>
          >(encryptionKey, (value) => value.toMap()),
      'enrichmentEnabled': enrichmentEnabled,
      'eventsListenerIngressEndpoint': eventsListenerIngressEndpoint,
      'privateConnectivityEnabled': privateConnectivityEnabled,
      'registrationDestinationConfig':
          pulumi.Input.mapInputValue<
            DestinationConfigResponse,
            Map<String, dynamic>
          >(registrationDestinationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalVariables: pulumi.decodeInput(
        map['additionalVariables'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigVariableResponse.fromMap),
      ),
      authConfig: pulumi.decodeObjectInput(
        map['authConfig'],
        AuthConfigResponse.fromMap,
      ),
      encryptionKey: pulumi.decodeObjectInput(
        map['encryptionKey'],
        ConfigVariableResponse.fromMap,
      ),
      enrichmentEnabled: pulumi.decodeInput(
        map['enrichmentEnabled'],
        pulumi.decodeBool,
      ),
      eventsListenerIngressEndpoint: pulumi.decodeInput(
        map['eventsListenerIngressEndpoint'],
        pulumi.decodeString,
      ),
      privateConnectivityEnabled: pulumi.decodeInput(
        map['privateConnectivityEnabled'],
        pulumi.decodeBool,
      ),
      registrationDestinationConfig: pulumi.decodeObjectInput(
        map['registrationDestinationConfig'],
        DestinationConfigResponse.fromMap,
      ),
    );
  }
}
