// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_eventing_config_additional_variable.dart';
import 'connection_eventing_config_auth_config.dart';
import 'connection_eventing_config_dead_letter_config.dart';
import 'connection_eventing_config_enrichment_config.dart';
import 'connection_eventing_config_registration_destination_config.dart';

class const ConnectionEventingConfig({
  /// List containing additional auth configs.
  /// Structure is documented below.
  final pulumi.Input<List<ConnectionEventingConfigAdditionalVariable>?>?
  additionalVariables,

  /// List of allowed event types for the connection.
  final pulumi.Input<List<String>?>? allowedEventTypes,

  /// authConfig for Eventing Configuration.
  /// Structure is documented below.
  final pulumi.Input<ConnectionEventingConfigAuthConfig?>? authConfig,

  /// Dead letter configuration for eventing of a connection.
  /// Structure is documented below.
  final pulumi.Input<ConnectionEventingConfigDeadLetterConfig?>?
  deadLetterConfig,

  /// Data enrichment configuration.
  /// Structure is documented below.
  final pulumi.Input<ConnectionEventingConfigEnrichmentConfig?>?
  enrichmentConfig,

  /// Enrichment Enabled.
  final pulumi.Input<bool?>? enrichmentEnabled,

  /// Filter to be applied on the events to be received by the connection.
  final pulumi.Input<String?>? globalEventFilter,

  /// registrationDestinationConfig
  /// Structure is documented below.
  required final pulumi.Input<
    ConnectionEventingConfigRegistrationDestinationConfig
  >
  registrationDestinationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionEventingConfigAdditionalVariable>,
            List<Map<String, dynamic>>
          >(
            additionalVariables,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionEventingConfigAdditionalVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'allowedEventTypes': ?allowedEventTypes,
      'authConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionEventingConfigAuthConfig,
            Map<String, dynamic>
          >(authConfig, (value) => value.toMap()),
      'deadLetterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionEventingConfigDeadLetterConfig,
            Map<String, dynamic>
          >(deadLetterConfig, (value) => value.toMap()),
      'enrichmentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionEventingConfigEnrichmentConfig,
            Map<String, dynamic>
          >(enrichmentConfig, (value) => value.toMap()),
      'enrichmentEnabled': ?enrichmentEnabled,
      'globalEventFilter': ?globalEventFilter,
      'registrationDestinationConfig':
          pulumi.Input.mapInputValue<
            ConnectionEventingConfigRegistrationDestinationConfig,
            Map<String, dynamic>
          >(registrationDestinationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalVariables: pulumi.decodeOptionalInput(
        map['additionalVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionEventingConfigAdditionalVariable.fromMap,
        ),
      ),
      allowedEventTypes: pulumi.decodeOptionalInput(
        map['allowedEventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authConfig: pulumi.decodeOptionalObjectInput(
        map['authConfig'],
        ConnectionEventingConfigAuthConfig.fromMap,
      ),
      deadLetterConfig: pulumi.decodeOptionalObjectInput(
        map['deadLetterConfig'],
        ConnectionEventingConfigDeadLetterConfig.fromMap,
      ),
      enrichmentConfig: pulumi.decodeOptionalObjectInput(
        map['enrichmentConfig'],
        ConnectionEventingConfigEnrichmentConfig.fromMap,
      ),
      enrichmentEnabled: pulumi.decodeOptionalInput(
        map['enrichmentEnabled'],
        pulumi.decodeBool,
      ),
      globalEventFilter: pulumi.decodeOptionalInput(
        map['globalEventFilter'],
        pulumi.decodeString,
      ),
      registrationDestinationConfig: pulumi.decodeObjectInput(
        map['registrationDestinationConfig'],
        ConnectionEventingConfigRegistrationDestinationConfig.fromMap,
      ),
    );
  }
}
